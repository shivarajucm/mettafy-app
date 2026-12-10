// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class L10nEs extends L10n {
  L10nEs([String locale = 'es']) : super(locale);

  @override
  String get accountRestoreTitle => '¿Recuperar tu cuenta?';

  @override
  String get accountRestoreBody =>
      'Esta cuenta se eliminó. Todo lo que contenía se guarda de forma segura y puede volver ahora, tal como lo dejaste.';

  @override
  String get accountRestoreAction => 'Recuperar mi cuenta';

  @override
  String get accountRestoreNotNow => 'Ahora no';

  @override
  String get accountRestoreDeclined =>
      'Tu cuenta seguirá eliminada. Para borrarla para siempre, contáctanos.';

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
  String get assessScaleOftenRarely => 'Rara vez';

  @override
  String get assessScaleOftenSometimes => 'A veces';

  @override
  String get assessScaleOftenOften => 'A menudo';

  @override
  String get assessScaleOftenMostOfTheTime => 'Casi siempre';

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
      'El ánimo marca el tono de la mayoría de los días. Preguntar a la vez por los buenos momentos y por los más difíciles da una imagen más justa que cualquiera de los dos por separado.';

  @override
  String get assessWbWhySleep =>
      'El sueño afecta a la energía, el ánimo y la concentración. Tus respuestas nos ayudan a sugerirte las actividades de relajación adecuadas.';

  @override
  String get assessWbWhyStress =>
      'El estrés que no se apaga suele notarse en el sueño y el ánimo. Esto nos ayuda a ver si se está acumulando.';

  @override
  String get assessWbWhyConnection =>
      'Sentirte en conexión con otras personas es una de las mayores protecciones para el bienestar.';

  @override
  String get assessInsWellbeingTitle => 'Evaluación de bienestar';

  @override
  String get assessStemTwoWeeks => 'En las últimas dos semanas';

  @override
  String get assessInsWellbeingSummary =>
      'Una mirada general a cuatro áreas del día a día: ánimo, sueño, estrés y conexión. Muestra qué áreas van bien y cuáles podrían merecer algo de atención, con sugerencias para cada una.';

  @override
  String get assessInsWellbeingConcern => 'una o más áreas';

  @override
  String get assessInsWellbeingWhy =>
      'Esta evaluación repasa áreas del día a día para que tu plan se centre en lo que más te importa ahora mismo.';

  @override
  String get assessWbQ1 =>
      '¿Con qué frecuencia te has sentido con alegría y de buen humor?';

  @override
  String get assessWbQ2 =>
      '¿Con qué frecuencia has tenido el ánimo bajo, apagado o decaído?';

  @override
  String get assessWbQ3 =>
      '¿Con qué frecuencia has disfrutado de las cosas que sueles hacer con gusto?';

  @override
  String get assessWbQ4 =>
      '¿Con qué frecuencia has sentido esperanza en los próximos días?';

  @override
  String get assessWbQ5 =>
      '¿Con qué frecuencia te has despertado con sensación de descanso?';

  @override
  String get assessWbQ6 =>
      '¿Con qué frecuencia te ha costado dormirte o seguir durmiendo?';

  @override
  String get assessWbQ7 =>
      '¿Con qué frecuencia has sentido sueño o agotamiento durante el día?';

  @override
  String get assessWbQ8 =>
      '¿Con qué frecuencia has mantenido una hora de acostarte bastante regular?';

  @override
  String get assessWbQ9 =>
      '¿Con qué frecuencia has sentido nervios o que no podías desconectar?';

  @override
  String get assessWbQ10 =>
      '¿Con qué frecuencia has sentido que podías con lo que el día te pedía?';

  @override
  String get assessWbQ11 =>
      '¿Con qué frecuencia has sentido irritabilidad o poca paciencia?';

  @override
  String get assessWbQ12 =>
      '¿Con qué frecuencia has tenido tiempo que sentías como tuyo?';

  @override
  String get assessWbQ13 =>
      '¿Con qué frecuencia te has sentido cerca de las personas que te rodean?';

  @override
  String get assessWbQ14 =>
      '¿Con qué frecuencia has sentido soledad o que te dejaban de lado?';

  @override
  String get assessWbQ15 =>
      '¿Con qué frecuencia has tenido a alguien con quien hablar cuando lo necesitabas?';

  @override
  String get assessWbQ16 =>
      '¿Con qué frecuencia has querido estar a solas más de lo habitual?';

  @override
  String get assessInsPhq9Title => 'Evaluación del ánimo';

  @override
  String get assessInsPhq9Summary =>
      'Analiza con qué frecuencia el ánimo bajo, el cansancio y la pérdida de interés te han estado afectando. Te da un rango, con una explicación y sugerencias sobre qué hacer después.';

  @override
  String get assessInsPhq9Concern => 'el ánimo bajo';

  @override
  String get assessInsPhq9Why =>
      'Estas preguntas forman parte de un cribado del ánimo muy utilizado. Juntas muestran cuánto ha afectado el ánimo bajo a tu vida diaria.';

  @override
  String get assessInsPhq9Topic1 => 'Interés o placer al hacer cosas';

  @override
  String get assessInsPhq9Topic2 =>
      'Sentirte con el ánimo bajo o sin esperanza';

  @override
  String get assessInsPhq9Topic3 => 'Sueño: demasiado poco o demasiado';

  @override
  String get assessInsPhq9Topic4 => 'Cansancio o poca energía';

  @override
  String get assessInsPhq9Topic5 => 'Apetito: demasiado poco o demasiado';

  @override
  String get assessInsPhq9Topic6 => 'Cómo te has sentido contigo';

  @override
  String get assessInsPhq9Topic7 => 'Concentrarte en las cosas del día a día';

  @override
  String get assessInsPhq9Topic8 =>
      'Moverte o hablar más despacio, o sentir inquietud';

  @override
  String get assessInsPhq9Topic9 =>
      'Pensamientos de que sería mejor no estar aquí, o de hacerte daño';

  @override
  String get assessInsGad7Title => 'Evaluación de la ansiedad';

  @override
  String get assessInsGad7Summary =>
      'Analiza con qué frecuencia la preocupación, el nerviosismo y la tensión te han estado afectando. Te da un rango, con una explicación y sugerencias sobre qué hacer después.';

  @override
  String get assessInsGad7Concern => 'la preocupación y el nerviosismo';

  @override
  String get assessInsGad7Why =>
      'Estas preguntas forman parte de un cribado de ansiedad muy utilizado. Muestran cuánto ha afectado la preocupación a tu vida diaria.';

  @override
  String get assessInsGad7Topic1 => 'Sentir nervios o tensión';

  @override
  String get assessInsGad7Topic2 =>
      'Poder dejar de preocuparte o controlar la preocupación';

  @override
  String get assessInsGad7Topic3 => 'Preocuparte por muchas cosas distintas';

  @override
  String get assessInsGad7Topic4 => 'Dificultad para relajarte';

  @override
  String get assessInsGad7Topic5 =>
      'Sentir tanta inquietud que cuesta no moverse';

  @override
  String get assessInsGad7Topic6 => 'Molestarte o irritarte con facilidad';

  @override
  String get assessInsGad7Topic7 => 'Sentir que algo terrible podría pasar';

  @override
  String get assessInsPss10Title => 'Evaluación del estrés';

  @override
  String get assessStemLastMonth => 'En el último mes';

  @override
  String get assessInsPss10Summary =>
      'Analiza cuán impredecible, incontrolable y sobrecargada se ha sentido la vida últimamente. Mide el estrés percibido, no una enfermedad.';

  @override
  String get assessInsPss10Concern => 'el estrés';

  @override
  String get assessInsPss10Why =>
      'Estas preguntas miden cuán estresante te ha parecido la vida, que es distinto de cuántas cosas están pasando.';

  @override
  String get assessInsPss10Topic1 => 'Alterarte por algo inesperado';

  @override
  String get assessInsPss10Topic2 =>
      'Sentir que no puedes controlar cosas importantes';

  @override
  String get assessInsPss10Topic3 => 'Sentir nervios y estrés';

  @override
  String get assessInsPss10Topic4 =>
      'Sentir confianza para manejar problemas personales';

  @override
  String get assessInsPss10Topic5 => 'Sentir que las cosas iban como querías';

  @override
  String get assessInsPss10Topic6 => 'Sentir que no puedes con todo';

  @override
  String get assessInsPss10Topic7 => 'Poder controlar las irritaciones';

  @override
  String get assessInsPss10Topic8 => 'Sentir que tienes las cosas bajo control';

  @override
  String get assessInsPss10Topic9 => 'Enfadarte por cosas fuera de tu control';

  @override
  String get assessInsPss10Topic10 => 'Dificultades que se acumulan demasiado';

  @override
  String get assessInsIsiTitle => 'Evaluación del sueño';

  @override
  String get assessInsIsiSummary =>
      'Analiza cómo te duermes, si sigues durmiendo, si te despiertas temprano y cómo afecta el sueño a tus días. Te da un rango y sugerencias para dormir mejor.';

  @override
  String get assessInsIsiConcern => 'el sueño';

  @override
  String get assessInsIsiWhy =>
      'Estas preguntas forman parte de un cribado del sueño muy utilizado. Muestran cuánto ha afectado el sueño a tus días.';

  @override
  String get assessInsIsiTopic1 => 'Dificultad para dormirte';

  @override
  String get assessInsIsiTopic2 => 'Dificultad para seguir durmiendo';

  @override
  String get assessInsIsiTopic3 => 'Despertarte demasiado temprano';

  @override
  String get assessInsIsiTopic4 => 'Satisfacción con tu sueño actual';

  @override
  String get assessInsIsiTopic5 =>
      'Cuánto notan los demás tus problemas de sueño';

  @override
  String get assessInsIsiTopic6 => 'Preocupación o malestar por tu sueño';

  @override
  String get assessInsIsiTopic7 => 'Cómo afecta el sueño a tu día a día';

  @override
  String get assessInsBrsTitle => 'Evaluación de la resiliencia';

  @override
  String get assessStemInGeneral => 'Pensando en ti en general';

  @override
  String get assessInsBrsSummary =>
      'Analiza cómo sueles recuperarte después de momentos difíciles. Describe una fortaleza que puedes desarrollar, no una debilidad.';

  @override
  String get assessInsBrsConcern => 'recuperarte de los momentos difíciles';

  @override
  String get assessInsBrsWhy =>
      'Saber cómo sueles recuperarte de los contratiempos nos ayuda a sugerirte prácticas que se apoyen en lo que ya te funciona.';

  @override
  String get assessInsBrsTopic1 =>
      'Recuperarte rápido después de momentos difíciles';

  @override
  String get assessInsBrsTopic2 =>
      'Pasarlo mal para superar situaciones estresantes';

  @override
  String get assessInsBrsTopic3 => 'Recuperarte de una situación estresante';

  @override
  String get assessInsBrsTopic4 =>
      'Que te cueste reponerte cuando pasa algo malo';

  @override
  String get assessInsBrsTopic5 => 'Salir adelante en tiempos difíciles';

  @override
  String get assessInsBrsTopic6 => 'Tardar mucho en superar los contratiempos';

  @override
  String get assessInsUcla3Title => 'Evaluación de la soledad';

  @override
  String get assessStemHowOftenFeel => 'How often do you feel';

  @override
  String get assessInsUcla3Summary =>
      'Tres preguntas breves sobre sentirte en conexión con otras personas. La soledad es común y puede cambiar.';

  @override
  String get assessInsUcla3Concern => 'sentir desconexión';

  @override
  String get assessInsUcla3Why =>
      'Sentir desconexión afecta al sueño, al ánimo y al estrés. Tres preguntas bastan para ver si merece atención.';

  @override
  String get assessInsUcla3Topic1 => 'Echar en falta compañía';

  @override
  String get assessInsUcla3Topic2 => 'Sentir que te dejan de lado';

  @override
  String get assessInsUcla3Topic3 => 'Sentir aislamiento de los demás';

  @override
  String get assessInsWho5Title => 'Índice de bienestar';

  @override
  String get assessInsWho5ShortTitle => 'Índice de bienestar';

  @override
  String get assessInsWho5Summary =>
      'Cinco preguntas breves sobre el bienestar positivo: ánimo, calma, energía, descanso e interés. Las respuestas más altas indican un mayor bienestar.';

  @override
  String get assessInsWho5Concern => 'un bienestar bajo';

  @override
  String get assessInsWho5Why =>
      'Es una medida breve y muy utilizada del bienestar positivo.';

  @override
  String get assessInsWho5Topic1 => 'Sentirte con alegría y de buen humor';

  @override
  String get assessInsWho5Topic2 => 'Sentir calma y tranquilidad';

  @override
  String get assessInsWho5Topic3 => 'Sentirte con energía y vitalidad';

  @override
  String get assessInsWho5Topic4 => 'Despertarte con frescura y descanso';

  @override
  String get assessInsWho5Topic5 =>
      'Una vida diaria llena de cosas que te interesan';

  @override
  String get assessInsAsrsTitle => 'Evaluación de la atención';

  @override
  String get assessInsAsrsSummary =>
      'Analiza la atención y la inquietud en la vida diaria.';

  @override
  String get assessInsAsrsConcern => 'la atención';

  @override
  String get assessInsPcptsd5Title => 'Evaluación relacionada con el trauma';

  @override
  String get assessInsPcptsd5Summary =>
      'Analiza cómo una experiencia difícil del pasado puede seguir afectándote.';

  @override
  String get assessInsPcptsd5Concern => 'una experiencia difícil';

  @override
  String get assessInsMdqTitle => 'Evaluación de cambios de ánimo';

  @override
  String get assessInsMdqSummary =>
      'Analiza periodos de energía o ánimo inusualmente altos.';

  @override
  String get assessInsMdqConcern => 'los cambios de ánimo';

  @override
  String get assessAreaWellbeing => 'Bienestar';

  @override
  String get assessAreaMood => 'Ánimo';

  @override
  String get assessAreaAnxiety => 'Ansiedad';

  @override
  String get assessAreaStress => 'Estrés';

  @override
  String get assessAreaSleep => 'Sueño';

  @override
  String get assessAreaResilience => 'Resiliencia';

  @override
  String get assessAreaLoneliness => 'Soledad';

  @override
  String get assessAreaFocused => 'Específicas';

  @override
  String get assessDomainMood => 'Ánimo';

  @override
  String get assessDomainSleep => 'Sueño';

  @override
  String get assessDomainStress => 'Estrés';

  @override
  String get assessDomainConnection => 'Conexión';

  @override
  String get assessTimeframeTwoWeeks => 'Últimas dos semanas';

  @override
  String get assessTimeframeMonth => 'Último mes';

  @override
  String get assessTimeframeSixMonths => 'Últimos seis meses';

  @override
  String get assessTimeframeGeneral => 'En general';

  @override
  String get assessTimeframeEver => 'Alguna vez';

  @override
  String get assessBandTypical => 'Habitual';

  @override
  String get assessBandSomewhatElevated => 'Algo elevado';

  @override
  String get assessBandElevated => 'Elevado';

  @override
  String get assessBandTypicalLower => 'habitual';

  @override
  String get assessBandSomewhatElevatedLower => 'algo elevado';

  @override
  String get assessBandElevatedLower => 'elevado';

  @override
  String assessBandSentence(String band) {
    return 'Tu resultado está en el tramo $band del rango';
  }

  @override
  String get assessWhenTwoWeeks => 'las últimas dos semanas';

  @override
  String get assessWhenMonth => 'el último mes';

  @override
  String get assessWhenGeneral => 'tu situación en general';

  @override
  String assessNotDiagnosisNote(String when) {
    return 'Este es un resultado de cribado, no un diagnóstico. Refleja tus respuestas sobre $when y puede cambiar.';
  }

  @override
  String get assessStepTalkTitle => 'Habla de ello';

  @override
  String get assessStepTalkDetail => 'Con tu acompañante de IA, ahora';

  @override
  String get assessStepProTitle => 'Considera hablar con un profesional';

  @override
  String get assessStepProDetail =>
      'Mira quién tiene disponibilidad esta semana';

  @override
  String get assessStepRemindTitle => 'Vuelve a evaluarte en dos semanas';

  @override
  String get assessStepRemindDetail =>
      'Te lo recordaremos una vez, con discreción';

  @override
  String get assessStepGentlerTitle => 'Una rutina más suave esta semana';

  @override
  String get assessStepGentlerDetail =>
      'Sesiones más cortas, pensadas para días de poca energía';

  @override
  String get assessStepRoutineTitle => 'Sigue con tu rutina';

  @override
  String get assessStepRoutineReady => 'Tu plan para hoy está listo';

  @override
  String assessStepRoutineProgress(int done, int total) {
    return 'Hoy: $done de $total hechas';
  }

  @override
  String get assessIncompleteHeadline =>
      'Esta evaluación aún no está terminada';

  @override
  String assessIncompleteBody(int answered, int total) {
    return 'Has respondido $answered de $total preguntas. No mostramos un resultado con respuestas parciales, porque podría llevar a confusión.';
  }

  @override
  String get assessIncompleteNextLabel => 'Tus opciones';

  @override
  String assessResumeFromQuestion(int number) {
    return 'Continuar desde la pregunta $number';
  }

  @override
  String assessMinutesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Quedan unos $count minutos',
      one: 'Queda alrededor de un minuto',
    );
    return '$_temp0';
  }

  @override
  String get assessStartAgain => 'Empezar de nuevo';

  @override
  String get assessStartAgainFresh => 'Empezar desde la primera pregunta';

  @override
  String assessStartAgainClears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Borra tus $count respuestas guardadas',
      one: 'Borra tu única respuesta guardada',
    );
    return '$_temp0';
  }

  @override
  String get assessTypicalHeadline =>
      'Tus respuestas están en un rango habitual';

  @override
  String get assessTypicalBody =>
      'En comparación con la mayoría de las personas que hacen esta evaluación, tus respuestas no apuntan a ninguna preocupación concreta ahora mismo. Si las cosas cambian, puedes repetirla cuando quieras.';

  @override
  String get assessNextKeepGoing => 'Sigue así';

  @override
  String get assessMildHeadline =>
      'Tus respuestas están en un rango algo elevado';

  @override
  String assessMildBody(String concern, String when) {
    return 'Algunas respuestas sugieren que en $when has tenido a veces dificultades relacionadas con $concern. Vale la pena prestarle atención, y los pequeños cambios suelen ayudar. Un cribado no puede decirte por qué.';
  }

  @override
  String get assessNextWhatYouCanDo => 'Qué puedes hacer ahora';

  @override
  String get assessElevatedHeadline =>
      'Tus respuestas están en un rango elevado';

  @override
  String assessElevatedBody(String concern, String when) {
    return 'Varias respuestas sugieren que en $when has tenido dificultades relacionadas con $concern. Vale la pena prestarle atención, y es algo común. Un cribado no puede decirte por qué.';
  }

  @override
  String get assessReviewHeadline => 'Se recomienda una revisión profesional';

  @override
  String get assessReviewBody =>
      'Algunas de tus respuestas sugieren que te ayudaría hablar pronto con un profesional cualificado. Esto no es un diagnóstico. Es una invitación a tener una conversación de verdad con alguien preparado para ayudar.';

  @override
  String get assessNextMeantime => 'Mientras tanto';

  @override
  String get assessStepBreathingResetTitle =>
      'Una pausa de respiración de tres minutos';

  @override
  String get assessStepBreathingResetDetail => 'Para ahora mismo';

  @override
  String get assessStepSleepTitle => 'Apoyo para el sueño';

  @override
  String get assessStepSleepDetail =>
      'Audios de relajación y rutinas de sueño suaves';

  @override
  String get assessStepStressTitle => 'Respiración para el estrés';

  @override
  String get assessStepStressDetail =>
      'Prácticas breves que te ayudan a desconectar';

  @override
  String get assessStepTakeMoodCheck => 'Hacer la evaluación del ánimo';

  @override
  String get assessStepTakeSleepCheck => 'Hacer la evaluación del sueño';

  @override
  String get assessStepTakeStressCheck => 'Hacer la evaluación del estrés';

  @override
  String get assessStepTakeLonelinessCheck =>
      'Hacer la evaluación de la soledad';

  @override
  String assessStepTakeCheckWhy(String area) {
    return 'Sugerido porque destacó el área de $area';
  }

  @override
  String get assessAreasReviewBody =>
      'Varias áreas destacan a la vez. Un profesional cualificado puede ayudarte a entenderlo. Esto no es un diagnóstico. Es una invitación a tener una conversación de verdad con alguien preparado para ayudar.';

  @override
  String get assessAreasTypicalBody =>
      'En ánimo, sueño, estrés y conexión, tus respuestas no apuntan a ninguna preocupación concreta ahora mismo. Si las cosas cambian, puedes repetirla cuando quieras.';

  @override
  String get assessAreasOneHeadline =>
      'La mayoría de las áreas están en un rango habitual';

  @override
  String assessAreasOneBody(String area) {
    return 'Destaca el área de $area como la que merece algo de atención. Un cribado no puede decirte por qué, y este tipo de cosas suelen cambiar.';
  }

  @override
  String get assessAreasSomeHeadline =>
      'Algunas áreas podrían necesitar atención';

  @override
  String assessAreasSomeBody(String areas) {
    return 'Destacan estas áreas: $areas. Es algo común, y los pequeños cambios en una suelen ayudar a las demás. Un cribado no puede decirte por qué.';
  }

  @override
  String assessListTwo(String first, String last) {
    return '$first y $last';
  }

  @override
  String get assessListSeparator => ', ';

  @override
  String get assessBadgeCompleted => 'Completada';

  @override
  String get assessBadgeIncomplete => 'Incompleta';

  @override
  String get assessBadgeReview => 'Revisión sugerida';

  @override
  String get assessErrorOffline =>
      'Estás sin conexión o no se puede acceder al servidor.';

  @override
  String get assessErrorNoSession => 'Esta evaluación ya no está en curso.';

  @override
  String get assessToday => 'Hoy';

  @override
  String get assessYesterday => 'Ayer';

  @override
  String assessDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hace $count días',
      one: 'Hace 1 día',
    );
    return '$_temp0';
  }

  @override
  String assessWeeksAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hace $count semanas',
      one: 'Hace 1 semana',
    );
    return '$_temp0';
  }

  @override
  String assessMonthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hace $count meses',
      one: 'Hace 1 mes',
    );
    return '$_temp0';
  }

  @override
  String assessQuestionsMeta(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count preguntas',
      one: '1 pregunta',
    );
    return '$_temp0 · $minutes min';
  }

  @override
  String assessQuestionsAboutMeta(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count preguntas',
      one: '1 pregunta',
    );
    return '$_temp0 · unos $minutes min';
  }

  @override
  String assessQuestionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count preguntas',
      one: '1 pregunta',
    );
    return '$_temp0';
  }

  @override
  String get assessStatusInProgress => 'En curso';

  @override
  String get assessStatusNotStarted => 'Sin empezar';

  @override
  String get assessNotDiagnosisShort =>
      'Un resultado de cribado, no un diagnóstico.';

  @override
  String get assessOfflineTitle => 'Estás sin conexión';

  @override
  String get assessOfflineBody =>
      'Tus respuestas se guardan en este dispositivo y se sincronizan cuando vuelvas a tener conexión.';

  @override
  String get assessRetry => 'Reintentar';

  @override
  String assessAnsweredOf(int done, int total) {
    return '$done de $total respondidas';
  }

  @override
  String assessAnsweredOfSaved(int done, int total) {
    return '$done de $total respondidas · tus respuestas se guardan durante 7 días';
  }

  @override
  String get assessResume => 'Continuar';

  @override
  String assessResumeCheck(String check) {
    return 'Continuar $check';
  }

  @override
  String assessSuggestedSemantic(String check, String reason) {
    return 'Sugerida: $check. $reason';
  }

  @override
  String get assessSuggestedNext => 'SUGERIDA A CONTINUACIÓN';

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
      'Los cribados de atención, relacionados con el trauma y otros cribados específicos se abren después de una primera conversación con un profesional.';

  @override
  String assessDomainNotEnoughSemantic(String area) {
    return '$area: no hay suficientes respuestas para decirlo';
  }

  @override
  String assessDomainBandSemantic(String area, String band) {
    return '$area: $band';
  }

  @override
  String get assessDomainNotEnough => 'No hay suficientes respuestas';

  @override
  String get assessScreeningResultEyebrow => 'RESULTADO DEL CRIBADO';

  @override
  String get assessReviewCardTitle => 'Habla pronto con un profesional';

  @override
  String get assessReviewCardBody =>
      'Puedes compartir este resultado al reservar, para no tener que explicarlo desde el principio.';

  @override
  String get assessFindProfessional => 'Buscar profesional';

  @override
  String assessReviewCardCrisis(String crisisLine) {
    return 'Si ahora mismo no te sientes a salvo, contacta con los servicios de emergencia locales (112) o con $crisisLine.';
  }

  @override
  String get assessGetHelpNow => 'Pedir ayuda ya';

  @override
  String get assessRemindToast =>
      'Te lo recordaremos una vez, dentro de dos semanas';

  @override
  String get assessStartAgainTitle => '¿Empezar de nuevo?';

  @override
  String assessStartAgainBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Se borrarán tus $count respuestas guardadas. Esto no se puede deshacer.',
      one: 'Se borrará tu única respuesta guardada. Esto no se puede deshacer.',
    );
    return '$_temp0';
  }

  @override
  String get assessKeepMyAnswers => 'Conservar mis respuestas';

  @override
  String assessSharedWith(String name) {
    return 'Compartido con $name';
  }

  @override
  String get assessSharedBody =>
      'Ve este resultado, su fecha y su versión. No tus respuestas individuales.';

  @override
  String get assessStop => 'Detener';

  @override
  String get assessStopSharing => 'Dejar de compartir';

  @override
  String get assessSharingStopped => 'Se dejó de compartir';

  @override
  String get assessHowWorkedOut => 'Cómo se calcula';

  @override
  String get assessHowWorkedOutBody =>
      'Cada respuesta tiene un valor fijo. Los sumamos con reglas de puntuación probadas, nunca con IA, y situamos el total en uno de tres rangos. Las mismas respuestas siempre dan el mismo resultado.';

  @override
  String get assessHowCheck => 'Evaluación';

  @override
  String assessHowCheckValue(String check, String code) {
    return '$check ($code)';
  }

  @override
  String get assessHowInstrumentVersion => 'Versión del instrumento';

  @override
  String get assessHowScoringVersion => 'Versión de la puntuación';

  @override
  String get assessHowWordingVersion => 'Versión del texto';

  @override
  String get assessHowYourTotal => 'Tu total';

  @override
  String assessHowTotalValue(int score, int min, int max) {
    return '$score (posible de $min a $max)';
  }

  @override
  String get assessHowYourScore => 'Tu puntuación';

  @override
  String assessHowAverageValue(String score, String min, String max) {
    return 'Promedio $score (posible de $min a $max)';
  }

  @override
  String assessHowPercentValue(String percent, int score, int max) {
    return '$percent % (total $score de $max)';
  }

  @override
  String assessHowCountValue(int score, int max) {
    return '$score de $max preguntas de cribado cumplidas';
  }

  @override
  String get assessHowSource => 'Fuente';

  @override
  String get assessHowSkipped => 'Omitidas';

  @override
  String get assessHowCompleted => 'Completada';

  @override
  String get assessHowWorkedOutNote =>
      'Un total por sí solo nunca se usa para diagnosticar ni para decidir un tratamiento. Solo un profesional cualificado puede hacerlo, con una conversación en condiciones.';

  @override
  String get assessShareTitle => 'Compartir o descargar';

  @override
  String assessShareWith(String name) {
    return 'Compartir con $name';
  }

  @override
  String get assessYourProfessional => 'tu profesional';

  @override
  String get assessShareBeforeConsultation => 'Antes de tu próxima consulta';

  @override
  String assessShareAgreeSemantic(String name) {
    return 'Acepto compartir este resultado, su fecha y su versión con $name';
  }

  @override
  String assessShareAgree(String name) {
    return 'Acepto compartir este resultado, su fecha y su versión con $name. Puedo dejar de compartirlo en cualquier momento.';
  }

  @override
  String get assessShareResult => 'Compartir resultado';

  @override
  String assessShareAlready(String name) {
    return 'Este resultado está compartido con $name.';
  }

  @override
  String get assessDownloadSummary => 'Descargar un resumen (PDF)';

  @override
  String get assessSummarySaved => 'Resumen guardado en tus descargas';

  @override
  String get assessShareNote =>
      'Tus respuestas individuales nunca se comparten. El resumen incluye la evaluación, la fecha, la versión y el rango, con la nota de cribado.';

  @override
  String get assessWhyTitle => 'Por qué preguntamos esto';

  @override
  String assessWhyTopic(String topic) {
    return 'Esta pregunta trata sobre: $topic.';
  }

  @override
  String get assessWhyPrivacy =>
      'Tus respuestas son privadas a menos que decidas compartirlas. Puedes hacer una pausa en cualquier momento.';

  @override
  String get assessGotIt => 'Entendido';

  @override
  String get assessLockedTitle => 'Esto aún no está disponible para ti';

  @override
  String get assessLockedBody =>
      'Los cribados específicos se abren después de una primera conversación con un profesional, para que alguien pueda revisar el resultado contigo.';

  @override
  String get assessBackToAssessments => 'Volver a evaluaciones';

  @override
  String get assessNotFoundTitle => 'No encontramos esta evaluación';

  @override
  String get assessNotFoundBody =>
      'Puede que haya cambiado de nombre o se haya retirado. Tus respuestas y resultados guardados están a salvo.';

  @override
  String get assessFirstResult => 'Tu primer resultado en esta evaluación.';

  @override
  String assessLastTime(String date, String band) {
    return 'La última vez, $date: $band.';
  }

  @override
  String get assessHistoryLink => 'Historial';

  @override
  String get assessConsentScreening =>
      'Entiendo que esto es un cribado, no un diagnóstico';

  @override
  String get assessConsentRequired => 'Necesario para continuar';

  @override
  String get assessConsentProcess =>
      'Procesar mis respuestas para mostrar mi resultado';

  @override
  String assessConsentShare(String name) {
    return 'Compartir este resultado con $name';
  }

  @override
  String get assessConsentShareDetail =>
      'Opcional · antes de tu próxima consulta';

  @override
  String get assessScreeningEyebrow => 'CRIBADO';

  @override
  String assessAboutMinutes(int minutes) {
    return 'Unos $minutes min';
  }

  @override
  String get assessSkipAnyQuestion => 'Omite cualquier pregunta';

  @override
  String get assessBoundaryNote =>
      'Un resultado de cribado no es un diagnóstico. Solo un profesional cualificado puede diagnosticar o recomendar un tratamiento.';

  @override
  String get assessExpectPrivate =>
      'Solo para ti. Nadie ve tus respuestas a menos que decidas compartir un resultado.';

  @override
  String get assessExpectPause =>
      'Haz una pausa cuando quieras. Las respuestas se guardan durante 7 días, en cualquier dispositivo.';

  @override
  String get assessExpectOnScreen =>
      'Tu resultado aparece en pantalla, nunca en una notificación.';

  @override
  String get assessBeforeYouStart => 'Antes de empezar';

  @override
  String assessConsentSemantic(String title, String detail) {
    return '$title. $detail';
  }

  @override
  String assessSourceLicensed(String code) {
    return 'Las preguntas provienen del $code, se usan con licencia y las revisa nuestro equipo clínico.';
  }

  @override
  String get assessSourceOwn =>
      'Las preguntas las redactó en lenguaje sencillo el equipo clínico de Mettafy.';

  @override
  String get assessStartCheck => 'Empezar la evaluación';

  @override
  String get assessTickToContinue =>
      'Marca las dos primeras casillas para continuar.';

  @override
  String get assessHistoryNote =>
      'Los resultados solo se comparan con tus propios resultados anteriores de la misma evaluación. Puedes borrar cualquiera.';

  @override
  String assessRecordMeta(String date, String code, String version) {
    return '$date · $code · versión $version';
  }

  @override
  String get assessDeleteTitle => '¿Borrar este resultado?';

  @override
  String assessDeleteBody(String check, String date) {
    return 'Tu resultado de $check del $date se eliminará de tu historial y de todo lo que hayas compartido. Esto no se puede deshacer.';
  }

  @override
  String get assessKeepIt => 'Conservarlo';

  @override
  String get assessDelete => 'Borrar';

  @override
  String get assessResultDeleted => 'Resultado borrado';

  @override
  String get assessFilterAll => 'Todas';

  @override
  String assessHistoryRowSemantic(String check, String date, String badge) {
    return '$check, $date, $badge. Mantén pulsado para borrar.';
  }

  @override
  String assessDeleteRecordLabel(String check, String date) {
    return 'Borrar $check del $date';
  }

  @override
  String get assessNoResultsTitle => 'Aún no hay resultados';

  @override
  String get assessNoResultsBody =>
      'Después de tu primera evaluación, los resultados aparecerán aquí para que veas cómo cambian las cosas con el tiempo.';

  @override
  String get assessTakeWellbeingCheck => 'Hacer la evaluación de bienestar';

  @override
  String assessNoResultYetBody(String check) {
    return 'Cuando completes $check por primera vez, tu resultado aparecerá aquí para que veas cómo cambian las cosas con el tiempo.';
  }

  @override
  String assessTakeCheck(String check) {
    return 'Empezar: $check';
  }

  @override
  String get assessNewerInProgress =>
      'Hay una evaluación más reciente en curso';

  @override
  String assessQuestionOf(int number, int total) {
    return 'Pregunta $number de $total';
  }

  @override
  String get assessPause => 'Pausar';

  @override
  String assessQuestionAbout(String topic) {
    return 'Sobre: $topic';
  }

  @override
  String get assessAnswerGroup => 'Respuesta';

  @override
  String get assessSkipQuestion => 'Omitir esta pregunta';

  @override
  String get assessWhyAsked => '¿Por qué me preguntan esto?';

  @override
  String get assessPreviousQuestion => 'Pregunta anterior';

  @override
  String get assessPauseTitle => '¿Hacer una pausa aquí?';

  @override
  String get assessPauseNothingSaved =>
      'Aún no se ha guardado nada. Puedes empezar cuando quieras.';

  @override
  String assessPauseSaved(int count, int question) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Tus $count respuestas se guardan durante 7 días. Puedes retomar desde la pregunta $question en cualquier dispositivo.',
      one:
          'Tu única respuesta se guarda durante 7 días. Puedes retomar desde la pregunta $question en cualquier dispositivo.',
    );
    return '$_temp0';
  }

  @override
  String get assessKeepGoing => 'Seguir';

  @override
  String get assessLeave => 'Salir';

  @override
  String get assessSaveAndExit => 'Guardar y salir';

  @override
  String get assessDiscardAnswers => 'Descartar mis respuestas';

  @override
  String get assessExpiredTitle =>
      'Cerramos tu sesión para proteger tu privacidad';

  @override
  String assessExpiredBody(int count, int question) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Estuviste fuera un rato. Tus $count respuestas están guardadas y volverás directamente a la pregunta $question.',
      one:
          'Estuviste fuera un rato. Tu única respuesta está guardada y volverás directamente a la pregunta $question.',
    );
    return '$_temp0';
  }

  @override
  String get assessLogInAgain => 'Iniciar sesión de nuevo';

  @override
  String get assessNotNow => 'Ahora no';

  @override
  String get assessSafetyTitle => 'Gracias por contárnoslo';

  @override
  String get assessSafetyBody =>
      'Una de tus respuestas dice que has tenido pensamientos de no estar aquí, o de hacerte daño. Es mucho para cargar, y no tienes que cargarlo a solas. Hablar con alguien puede ayudar, ahora mismo.';

  @override
  String get assessSafetyTalkNow => 'Habla con alguien ahora';

  @override
  String assessSafetyTalkNowDetail(String crisisLine) {
    return 'Gratis y confidencial · $crisisLine';
  }

  @override
  String get assessSafetyBookPro => 'Reservar con un profesional';

  @override
  String get assessSafetyDanger =>
      'Si estás en peligro inmediato, contacta con los servicios de emergencia locales (112).';

  @override
  String get assessSafetyPrivacy =>
      'Tu respuesta se queda con esta evaluación para que tu resultado pueda sugerir el siguiente paso adecuado. No se comparte a menos que tú lo decidas.';

  @override
  String get assessSafetyGetSupport => 'Buscar apoyo ahora';

  @override
  String get assessSafetyContinue => 'Continuar la evaluación';

  @override
  String get assessProcessingLabel => 'Calculando tu resultado';

  @override
  String get assessProcessingOfflineTitle => 'Tus respuestas están guardadas';

  @override
  String get assessProcessingTitle => 'Revisando tus respuestas';

  @override
  String get assessProcessingOfflineBody =>
      'Estás sin conexión. Calcularemos tu resultado en cuanto vuelvas a tener conexión. Aparecerá aquí y nunca en una notificación.';

  @override
  String get assessProcessingBody =>
      'Unos segundos. Tu resultado aparece aquí y nunca en una notificación.';

  @override
  String get assessTryAgain => 'Intentar de nuevo';

  @override
  String get assessShowResult => 'Ver resultado';

  @override
  String get assessPreviewTitle => 'Vista previa de estados de evaluación';

  @override
  String get assessPreviewTypical => 'Resultado · rango habitual';

  @override
  String get assessPreviewMild => 'Resultado · algo elevado';

  @override
  String get assessPreviewElevated => 'Resultado · elevado';

  @override
  String get assessPreviewIncomplete => 'Resultado · incompleto';

  @override
  String get assessPreviewReview => 'Resultado · revisión profesional';

  @override
  String get assessPreviewSafety => 'Pregunta · respuesta de seguridad';

  @override
  String get assessPreviewSafetyDetail => 'Pantalla intermedia de apoyo';

  @override
  String get assessPreviewExpired => 'Pregunta · sesión caducada';

  @override
  String get assessPreviewProcessing => 'Procesando';

  @override
  String get assessPreviewLocked => 'Cribado específico · bloqueado';

  @override
  String get assessPreviewLockedDetail => 'Permiso denegado';

  @override
  String get assessCentreIntro =>
      'Cribados breves que muestran cómo estás hoy. Nunca son un diagnóstico.';

  @override
  String get assessByArea => 'POR ÁREA';

  @override
  String get assessTitle => 'Evaluar';

  @override
  String get assessHistoryTitle => 'Historial de evaluaciones';

  @override
  String assessSavedToast(int question) {
    return 'Guardado. Retoma desde la pregunta $question cuando quieras.';
  }

  @override
  String get assessLeaveTitle => '¿Salir sin guardar?';

  @override
  String get assessLeaveBody =>
      'Se borrarán tus respuestas a esta evaluación. Esto no se puede deshacer.';

  @override
  String get assessDiscardAndLeave => 'Descartar y salir';

  @override
  String assessSignedInToast(int question) {
    return 'Sesión iniciada. Has vuelto a la pregunta $question.';
  }

  @override
  String get assessSeeMyResult => 'Ver mi resultado';

  @override
  String get assessNext => 'Siguiente';

  @override
  String get assessByAreaHeader => 'Por área';

  @override
  String get assessAssessments => 'Evaluaciones';

  @override
  String get assessLatestResults => 'Resultados recientes';

  @override
  String get assessSeeAll => 'Ver todo';

  @override
  String assessLatestRowSemantic(String check, String date, String badge) {
    return '$check, $date, $badge';
  }

  @override
  String get assessBoundaryTitle => 'Cribado, no diagnóstico';

  @override
  String get assessBoundaryScoring =>
      'Los resultados se calculan con reglas de puntuación fijas y probadas, nunca con IA, y solo se comparan con tus propios resultados anteriores.';

  @override
  String get assessFocusedScreenings => 'Cribados específicos';

  @override
  String get assessAfterFirstConversation => 'Tras una primera conversación';

  @override
  String get assessTakeItAgain => 'Repetirla';

  @override
  String get assessHistoryVersionsNote =>
      'Un resultado de cribado, no un diagnóstico. Las versiones muestran qué texto y puntuación aprobados se usaron.';

  @override
  String get assessResultCrumb => 'Resultado';

  @override
  String assessResultEyebrow(String date) {
    return 'Resultado del cribado · $date';
  }

  @override
  String get assessResultFooter =>
      'Mettafy apoya tu bienestar. No hace diagnósticos.';

  @override
  String get assessMeansTitle => 'Qué significa';

  @override
  String get assessMeans1 =>
      'Dónde se sitúan tus respuestas en comparación con la mayoría de las personas que hacen esta evaluación.';

  @override
  String assessMeans2(String when) {
    return 'Cómo han ido las cosas en $when.';
  }

  @override
  String get assessMeans3 =>
      'Un punto de partida para elegir lo que podría ayudarte.';

  @override
  String get assessNotMeansTitle => 'Qué no significa';

  @override
  String get assessNotMeans1 =>
      'No es un diagnóstico. Solo un profesional cualificado puede diagnosticar.';

  @override
  String get assessNotMeans2 => 'No puede decirte por qué te sientes así.';

  @override
  String get assessNotMeans3 =>
      'No es definitivo. Los resultados suelen cambiar, y puedes repetirla.';

  @override
  String get assessShareCardBody =>
      'Para que no tengas que explicarlo desde el principio. Solo con tu consentimiento, y puedes dejar de compartirlo cuando quieras.';

  @override
  String assessChangeBetter(String date) {
    return 'Mejor que el $date: un cambio lo bastante grande como para importar.';
  }

  @override
  String assessChangeWorse(String date) {
    return 'Más difícil que el $date: un cambio lo bastante grande como para importar.';
  }

  @override
  String assessChangeSame(String date) {
    return 'Más o menos igual que el $date. Los pequeños altibajos son normales.';
  }

  @override
  String assessRecheckOn(String date) {
    return 'Un buen momento para volver a revisar: $date.';
  }

  @override
  String get assessSuggestStart =>
      'Sugerido porque es la forma más rápida de ver por dónde empezar.';

  @override
  String assessSuggestAreaStoodOut(String area, String date) {
    return 'Sugerido porque $area destacó en tu revisión de bienestar del $date.';
  }

  @override
  String assessSuggestRecheck(String date) {
    return 'Sugerido porque es momento de ver cómo han cambiado las cosas desde tu revisión del $date.';
  }

  @override
  String get assessInsDailyLifeTopic =>
      'Cuánto te han dificultado estos problemas el trabajo, la vida en casa o llevarte bien con los demás';

  @override
  String get assessHowDailyLife => 'Efecto en la vida diaria';

  @override
  String get assessTrendTitle => 'Tus resultados a lo largo del tiempo';

  @override
  String get assessTrendHigherBetter => 'Más alto es mejor.';

  @override
  String get assessTrendHigherHarder =>
      'Más alto significa que las cosas han sido más difíciles.';

  @override
  String assessTrendSemantic(int count, String from, String to, String value) {
    return '$count resultados del $from al $to. Último: $value.';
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
  String get billPayOnWeb => 'Por ahora, paga en la web.';

  @override
  String get billCheckoutLoadFailed =>
      'No se pudo cargar el pago de Razorpay. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get billCrisisAlwaysFree => 'La ayuda en crisis siempre es gratuita.';

  @override
  String get billFewerThan20 => 'menos de 20';

  @override
  String get billDemoPaymentLabel => 'Pago de prueba: no se mueve dinero';

  @override
  String billDemoBody(String amount) {
    return 'Los pagos están en modo de prueba, así que no se cobra nada. Elige cómo debe terminar este pago de $amount.';
  }

  @override
  String billDemoBodyFor(String amount, String description) {
    return 'Los pagos están en modo de prueba, así que no se cobra nada. Elige cómo debe terminar este pago de $amount por $description.';
  }

  @override
  String get billDemoSucceeds => 'El pago se completa';

  @override
  String get billDemoPending => 'El pago aún se está confirmando';

  @override
  String get billDemoFails => 'El pago falla';

  @override
  String get billWelcomePro => 'Te damos la bienvenida a Mettafy Pro. Gracias.';

  @override
  String get billPendingTitle => 'Se está confirmando el pago';

  @override
  String get billPendingBody =>
      'Esto puede tardar hasta un minuto. Tu plan empieza en cuanto se confirme el pago. Si se descontó dinero de tu cuenta y nada cambia en una hora, se te devolverá automáticamente.';

  @override
  String get billLater => 'Más tarde';

  @override
  String get billCheckAgain => 'Volver a comprobar';

  @override
  String get billPaymentFailed =>
      'El pago no se realizó. No se te ha cobrado nada.';

  @override
  String get billProBadge => 'Pro';

  @override
  String get billUpgradeTitle =>
      'Las tendencias a largo plazo vienen con Mettafy Pro';

  @override
  String get billUpgradeBody =>
      'La vista de 3 meses y el informe trimestral vienen con Mettafy Pro. La semana y el mes siguen siendo gratis.';

  @override
  String get billUpgradeBack => 'Ver el último mes';

  @override
  String get billSeeMettafyPro => 'Ver Mettafy Pro';

  @override
  String billSaveWithPro(String amount) {
    return 'Ahorra $amount con Pro';
  }

  @override
  String billPlanCardPro(int pct) {
    return '$pct% de descuento en cada consulta';
  }

  @override
  String billPlanCardProUntil(int pct, String date) {
    return '$pct% de descuento en cada consulta · Pagado hasta el $date';
  }

  @override
  String get billGetMettafyPro => 'Obtener Mettafy Pro';

  @override
  String billPlanCardFree(int pct) {
    return '$pct% de descuento en consultas y tendencias de 3 meses';
  }

  @override
  String billPlanCardFreeFrom(int pct, String price) {
    return '$pct% de descuento en consultas y tendencias de 3 meses · desde $price/mes';
  }

  @override
  String billConsultNote(int pct) {
    return 'Con Pro ahorras un $pct% en cada consulta.';
  }

  @override
  String get billSeePro => 'Ver Pro';

  @override
  String billSavingsNote(String amount) {
    return 'Con Pro habrías ahorrado $amount en tus consultas este año.';
  }

  @override
  String get billOfferOptedOut =>
      'No volveremos a mostrarte ofertas. Pro siempre está en Ajustes → Suscripción.';

  @override
  String billOfferTitle(int pct) {
    return 'Ahorra un $pct% en cada consulta';
  }

  @override
  String billOfferBody(int pct) {
    return 'Mettafy Pro descuenta un $pct% de cada reserva y desbloquea las tendencias de 3 meses. Tu profesional sigue cobrando su tarifa completa.';
  }

  @override
  String get billMonthly => 'Mensual';

  @override
  String get billAnnual => 'Anual';

  @override
  String billPriceMonth(String price) {
    return '$price al mes';
  }

  @override
  String billPriceYear(String price) {
    return '$price al año';
  }

  @override
  String billPriceYearMonthly(String price, String monthly) {
    return '$price al año · $monthly/mes';
  }

  @override
  String billSavePercent(int pct) {
    return 'Ahorra un $pct%';
  }

  @override
  String get billGetPro => 'Obtener Pro';

  @override
  String get billNotNow => 'Ahora no';

  @override
  String get billDontShowOffers => 'No mostrar ofertas';

  @override
  String get billCrisisFreeAnyPlan =>
      'La ayuda en crisis siempre es gratuita, con cualquier plan.';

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
  String get capQuestionToday => '¿Cómo ha sido tu día?';

  @override
  String get capQuestionLookingForward =>
      '¿Qué es algo que tienes ganas de que llegue?';

  @override
  String get capVoiceCheckInTitle => 'Registro por voz';

  @override
  String get capVideoConfirmTitle => '¿Grabar también video?';

  @override
  String get capVideoConfirmBody =>
      'El video se usa solo para esta sesión y nunca se analiza para detectar emociones. Se borra una vez procesado, salvo que hayas elegido conservar las grabaciones. Puedes apagar la cámara en cualquier momento.';

  @override
  String get capVideoConfirmTurnOn => 'Activar video';

  @override
  String get capNotNow => 'Ahora no';

  @override
  String get capMicrophone => 'Micrófono';

  @override
  String get capMicrophoneHint => 'Di unas palabras';

  @override
  String get capMicGood => 'Te oímos bien';

  @override
  String get capMicCheck => 'Muy bajo';

  @override
  String get capCamera => 'Cámara';

  @override
  String get capCameraHint => 'Opcional para este registro';

  @override
  String get capCameraGood => 'Funciona';

  @override
  String get capCameraCheck => 'No encontrada';

  @override
  String get capQualityChecks => 'Controles de calidad';

  @override
  String get capCheckAgain => 'Volver a comprobar';

  @override
  String get capQualityNote =>
      'Ayudan una habitación tranquila y una luz estable. No se graba nada durante esta comprobación, y nada de esto te impedirá continuar.';

  @override
  String get capStartWithVoice => 'Empezar con voz';

  @override
  String get capUseVideo => 'Usar también video';

  @override
  String get capStepDeviceCheck => 'Comprobación del dispositivo';

  @override
  String get capDeviceCheckTitle => 'Comprobemos tu micrófono y tu cámara';

  @override
  String get capDiscardTitle => '¿Detener y descartar?';

  @override
  String get capDiscardBody =>
      'No se conserva nada de este registro. Puedes volver a intentarlo cuando quieras, o usar un cuestionario.';

  @override
  String get capDiscardConfirm => 'Detener y descartar';

  @override
  String get capKeepRecording => 'Seguir grabando';

  @override
  String get capRecordingDiscarded => 'Grabación descartada';

  @override
  String get capNoiseHint =>
      'Hay un poco de ruido. Sigue, o muévete a un lugar más tranquilo.';

  @override
  String get capFramingHint =>
      'Muévete un poco hacia el centro para que tu cara quede dentro del contorno.';

  @override
  String get capCameraOff => 'Apagar la cámara y seguir con voz';

  @override
  String get capStartAgain => 'Empezar de nuevo';

  @override
  String get capFinishRecording => 'Terminar grabación';

  @override
  String get capFinishQuestion => 'Terminar esta pregunta';

  @override
  String get capResumeRecording => 'Reanudar grabación';

  @override
  String get capPauseRecording => 'Pausar grabación';

  @override
  String capQuestionOf(int index, int total) {
    return 'Pregunta $index de $total';
  }

  @override
  String get capRecordingTime => 'Tiempo de grabación';

  @override
  String get capCameraPreviewCaption =>
      'Vista previa de la cámara. Mantén tu cara dentro del contorno';

  @override
  String get capTalkHint =>
      'Habla durante un minuto más o menos. No hay respuestas correctas.';

  @override
  String get capProcessing => 'Procesando';

  @override
  String get capListeningBack => 'Escuchando tu grabación';

  @override
  String get capProcessingKeep =>
      'Unos 20 segundos. Elegiste conservar la grabación, así que se guarda durante 7 días.';

  @override
  String get capProcessingDelete =>
      'Unos 20 segundos. Tu grabación se borra en cuanto esto termine.';

  @override
  String get capSaveFailed => 'No pudimos guardar este registro';

  @override
  String get capSimulatedNote =>
      'En esta versión la grabación es simulada: todavía no sale sonido ni video de tu dispositivo.';

  @override
  String get capBackToAssessments => 'Volver a evaluaciones';

  @override
  String get capBadgeOptional => 'Opcional';

  @override
  String get capBadgeExperimental => 'Experimental';

  @override
  String get capExplainLooksAtLead => 'Qué analiza.';

  @override
  String get capExplainLooksAtBody =>
      'El ritmo, las pausas y la energía de tu voz, comparados solo con tus propias grabaciones anteriores.';

  @override
  String get capExplainNeverLead => 'Qué no hace nunca.';

  @override
  String get capExplainNeverBody =>
      'No interpreta emociones a partir de tu cara, y nunca da una probabilidad ni un diagnóstico de nada.';

  @override
  String get capExplainRecordingLead => 'Qué pasa con la grabación.';

  @override
  String get capExplainRecordingBody =>
      'Se borra en cuanto se procesa, salvo que elijas conservarla.';

  @override
  String get capConsentVoice => 'Grabar mi voz para este registro';

  @override
  String get capConsentVoiceHint => 'Necesario para continuar';

  @override
  String get capConsentVideo => 'Grabar también video';

  @override
  String get capConsentVideoHint =>
      'Opcional. Se usa solo para la sesión, nunca se analiza para detectar emociones.';

  @override
  String get capConsentKeep => 'Conservar la grabación después';

  @override
  String get capConsentKeepOn =>
      'Activado: se conserva 7 días y luego se borra. Puedes borrarla antes cuando quieras.';

  @override
  String get capConsentKeepOff => 'Desactivado: se borra en cuanto se procesa';

  @override
  String capConsentShare(String name) {
    return 'Compartir el resumen con $name';
  }

  @override
  String get capConsentShareGeneric =>
      'Compartir el resumen con tu profesional';

  @override
  String get capConsentShareOn => 'Activado: ve el resumen, nunca la grabación';

  @override
  String get capConsentShareOff => 'Desactivado: solo tú puedes verlo';

  @override
  String capNotSaved(String error) {
    return 'No se guardó: $error';
  }

  @override
  String get capPrivacyNote =>
      'Las grabaciones están cifradas, nunca se usan para publicidad y nunca se comparten con un profesional a menos que lo actives.';

  @override
  String capStepTitle(int step, int total, String label) {
    return 'Paso $step de $total · $label';
  }

  @override
  String capStepOf(int step, int total) {
    return 'Paso $step de $total';
  }

  @override
  String get capChecking => 'Comprobando…';

  @override
  String get capCameraPreview => 'Vista previa de la cámara';

  @override
  String capQualitySemantics(String title, String status) {
    return '$title: $status';
  }

  @override
  String get capLight => 'Luz';

  @override
  String get capLightGood => 'Luz estable en tu cara';

  @override
  String get capLightFix =>
      'Un poco oscuro. Ponte frente a una ventana o una lámpara si puedes.';

  @override
  String get capNoise => 'Ruido de fondo';

  @override
  String get capNoiseGood => 'Suficientemente tranquilo';

  @override
  String get capNoiseFix =>
      'Hay algo de ruido. Un lugar más tranquilo ayuda, pero puedes continuar.';

  @override
  String get capFraming => 'Encuadre';

  @override
  String get capFramingGood => 'Cara dentro del contorno';

  @override
  String get capFramingFix => 'Muévete un poco hacia el centro.';

  @override
  String capRecordingClock(String time) {
    return 'Grabando · $time';
  }

  @override
  String capPausedClock(String time) {
    return 'En pausa · $time';
  }

  @override
  String get capDismiss => 'Cerrar';

  @override
  String get capLoadFailed => 'No pudimos cargar este registro';

  @override
  String get capCheckConnection => 'Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get capEmptyTitle => 'Aún no hay registros';

  @override
  String get capEmptyBody =>
      'Los registros por voz son opcionales. Cuando hagas uno, su resumen aparecerá aquí.';

  @override
  String get capEmptyAction => 'Empezar un registro';

  @override
  String get capNoticedEyebrow => 'Lo que notamos';

  @override
  String capFeatureSemantics(String label, String value, String explain) {
    return '$label: $value. $explain';
  }

  @override
  String get capMeaningEyebrow => 'Lo que puede significar';

  @override
  String get capCertaintyEyebrow => 'Qué tan seguro es';

  @override
  String get capLimitsTitle => 'Límites de este registro';

  @override
  String get capLimitExperimental =>
      'Experimental, y no validado como herramienta clínica.';

  @override
  String get capLimitAffectedBy =>
      'Le afectan el ruido de fondo, un resfriado y el idioma en que hablas.';

  @override
  String get capLimitNoScore =>
      'Nunca se muestra como puntuación ni probabilidad, y nunca se usa por sí solo para sugerir un resultado.';

  @override
  String get capNotADiagnosis =>
      'Esto no es un diagnóstico. Solo un profesional cualificado puede diagnosticar o recomendar un tratamiento.';

  @override
  String get capTalkSemantics => 'Habla de ello con tu acompañante de IA';

  @override
  String get capAiCompanion => 'Acompañante de IA';

  @override
  String get capTalkTitle => 'Habla de ello';

  @override
  String get capTalkSubtitle => 'Con tu acompañante de IA';

  @override
  String capRetentionNote(String note) {
    return '$note Este resumen se conserva hasta que lo borres.';
  }

  @override
  String get capKeptTitle => 'Grabación conservada durante 7 días';

  @override
  String get capKeptBodyAfter7Days =>
      'Elegiste conservarla. Se borra automáticamente después de 7 días.';

  @override
  String capKeptBodyOn(String date) {
    return 'Elegiste conservarla. Se borra automáticamente el $date.';
  }

  @override
  String get capDeleteNow => 'Borrar ahora';

  @override
  String get capDeleteRecordingTitle => '¿Borrar la grabación?';

  @override
  String get capDeleteRecordingBody =>
      'El resumen se queda. El audio y cualquier video se eliminan de inmediato.';

  @override
  String get capDeleteRecordingConfirm => 'Borrar grabación';

  @override
  String get capRecordingDeleted => 'Grabación borrada';

  @override
  String get capStopSharing => 'Dejar de compartir';

  @override
  String get capShareWithPro => 'Compartir con un profesional';

  @override
  String get capSharingStopped => 'Se dejó de compartir';

  @override
  String get capSummaryShared =>
      'Resumen compartido con tu profesional. La grabación nunca se comparte.';

  @override
  String get capDeleteCheckIn => 'Borrar este registro';

  @override
  String get capDelete => 'Borrar';

  @override
  String get capDeleteCheckInTitle => '¿Borrar este registro?';

  @override
  String get capDeleteCheckInBody =>
      'El resumen se elimina de tu cuenta de inmediato y de nuestras copias de seguridad en un plazo de 30 días. Esto no se puede deshacer.';

  @override
  String get capDeletePermanently => 'Borrar para siempre';

  @override
  String get capKeepIt => 'Conservarlo';

  @override
  String get capDeletedTitle => 'Registro borrado';

  @override
  String get capDeletedBody =>
      'El resumen ya no está en tu cuenta y saldrá de nuestras copias de seguridad en un plazo de 30 días. Nada más cambia: tu rutina y tus resultados siguen como estaban.';

  @override
  String get capContinue => 'Continuar';

  @override
  String get capUseQuestionnaire => 'Usar un cuestionario';

  @override
  String get capIntroTitle => 'Registro por voz y video';

  @override
  String get capIntroBody =>
      'Habla durante un minuto en lugar de tocar respuestas. A algunas personas les resulta más fácil decir cómo están las cosas.';

  @override
  String get capStepConsent => 'Consentimiento';

  @override
  String get capVoiceNeeded =>
      'Para este registro se necesita grabar la voz. Un cuestionario funciona igual de bien.';

  @override
  String get capAgreeContinue => 'Aceptar y continuar';

  @override
  String get capConsentTitle => 'Tú decides qué se graba';

  @override
  String get capConsentBody =>
      'Solo la primera opción es necesaria. Puedes cambiar cualquiera más adelante en Ajustes.';

  @override
  String get capHowItWorks => 'Cómo funciona';

  @override
  String get capHowStep1 => 'Da tu consentimiento sobre lo que se graba';

  @override
  String get capHowStep2 => 'Comprobación rápida del micrófono y la cámara';

  @override
  String get capHowStep3 =>
      'Responde dos preguntas en voz alta, un minuto cada una más o menos';

  @override
  String get capHowStep4 => 'Lee un breve resumen y luego consérvalo o bórralo';

  @override
  String get capAssessmentsLink => 'Evaluaciones';

  @override
  String get capWhatNext => 'Qué sigue';

  @override
  String get careNoTimesSoon => 'Sin horarios próximos';

  @override
  String get careScopeCardPsychiatrist =>
      'Puede evaluar, diagnosticar y recetar medicación.';

  @override
  String get careScopeCardClinical => 'Evaluación y psicoterapia. No receta.';

  @override
  String get careScopeCardCounsellingPsych =>
      'Terapia conversacional para el estrés de la vida y las relaciones. No receta.';

  @override
  String get careScopeCardCounsellor =>
      'Orientación de apoyo. No diagnostica ni receta.';

  @override
  String get careExplainerPsychiatrist =>
      'Profesional de la medicina que puede evaluar, diagnosticar y recetar medicación, y que también puede ofrecer terapia.';

  @override
  String get careExplainerClinical =>
      'Profesional de la psicología formado para evaluar y ofrecer terapia psicológica estructurada, como la TCC. No receta medicación.';

  @override
  String get careExplainerCounsellingPsych =>
      'Profesional de la psicología que ofrece terapia conversacional para el estrés de la vida, las relaciones, el duelo y los cambios. No receta, y deriva cuando hace falta una evaluación clínica.';

  @override
  String get careExplainerCounsellor =>
      'Ofrece un espacio tranquilo y práctico para hablar. No es un perfil clínico: no diagnostica ni receta, y deriva cuando hace falta una evaluación clínica.';

  @override
  String get careCanDoPsychiatrist =>
      'Evaluar, diagnosticar y recetar medicación. También puede ofrecer terapia.';

  @override
  String get careCanDoClinical =>
      'Evaluar y ofrecer terapia psicológica estructurada.';

  @override
  String get careCanDoCounsellingPsych =>
      'Terapia conversacional para el estrés de la vida, las relaciones y el duelo.';

  @override
  String get careCanDoCounsellor =>
      'Escuchar, apoyarte y ayudarte a pensar las cosas.';

  @override
  String get careCannotDoPsychiatrist =>
      'Suele ofrecer seguimientos menos frecuentes y más cortos que un terapeuta.';

  @override
  String get careCannotDoClinical => 'No receta medicación.';

  @override
  String get careCannotDoCounsellingPsych =>
      'No receta. Deriva para una evaluación clínica.';

  @override
  String get careCannotDoCounsellor =>
      'No es un perfil clínico. No diagnostica ni receta.';

  @override
  String get careGoodWhenPsychiatrist =>
      'El sueño, el ánimo o la preocupación afectan a tu vida diaria, o quieres hablar sobre medicación.';

  @override
  String get careGoodWhenClinical =>
      'Quieres entender patrones y aprender habilidades a lo largo de varias sesiones.';

  @override
  String get careGoodWhenCounsellingPsych =>
      'Algo en tu vida se siente pesado y quieres un espacio estructurado para hablar.';

  @override
  String get careGoodWhenCounsellor =>
      'Te gustaría que alguien te escuche mientras recuperas el equilibrio.';

  @override
  String get carePluralPsychiatrists => 'Psiquiatría';

  @override
  String get carePluralClinical => 'Psicología clínica';

  @override
  String get carePluralCounsellingPsych => 'Psicología de orientación';

  @override
  String get carePluralCounsellors => 'Orientación psicológica';

  @override
  String get careQualificationMdPsychiatry => 'MD (Psiquiatría)';

  @override
  String get careVerifiedRecently => 'recientemente';

  @override
  String careTimeRange(String start, String end) {
    return '$start a $end';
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
  String get careToday => 'Hoy';

  @override
  String get careTomorrow => 'Mañana';

  @override
  String careInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'En $count días',
      one: 'En 1 día',
    );
    return '$_temp0';
  }

  @override
  String get careFreeWindowLabel => '24 horas';

  @override
  String get careRefundPeriod => '5 a 7 días hábiles';

  @override
  String get careWhenToday => 'Hoy';

  @override
  String get careWhenThisWeek => 'Esta semana';

  @override
  String get careWhenEvenings => 'Tardes';

  @override
  String get careWhenWeekends => 'Fines de semana';

  @override
  String get careFeeAny => 'Cualquier tarifa';

  @override
  String careFeeUpTo(String amount) {
    return 'Hasta $amount';
  }

  @override
  String get careGenderWoman => 'Una mujer';

  @override
  String get careGenderMan => 'Un hombre';

  @override
  String get careShareResultsLabel => 'Mis resultados de cribado más recientes';

  @override
  String get careShareResultsDescription =>
      'Puntuaciones y rangos de las evaluaciones completadas. Resultados de cribado, no un diagnóstico.';

  @override
  String get careShareTrendsLabel => 'Mis tendencias de cuatro semanas';

  @override
  String get careShareTrendsDescription =>
      'Ánimo, sueño y práctica de los últimos 28 días.';

  @override
  String get careShareAiSummaryLabel => 'Un resumen de tu acompañante de IA';

  @override
  String get careShareAiSummaryDescription =>
      'Un breve resumen que puede leer antes. Nunca la conversación en sí.';

  @override
  String get careShareNothing => 'No se comparte nada';

  @override
  String get careShareResultsShort => 'resultados de cribado más recientes';

  @override
  String get careShareTrendsShort => 'tendencias de cuatro semanas';

  @override
  String get careShareAiSummaryShort => 'resumen de tu acompañante de IA';

  @override
  String get careListSeparator => ', ';

  @override
  String get careTabUpcoming => 'Próximas';

  @override
  String get careTabPast => 'Pasadas';

  @override
  String get careTabCancelled => 'Canceladas';

  @override
  String get careRatingHelpful => 'Me ayudó';

  @override
  String get careRatingMixed => 'Regular';

  @override
  String get careRatingNotHelpful => 'No me ayudó';

  @override
  String careReviewWeekOf(String date) {
    return 'Revisión · semana del $date';
  }

  @override
  String get careYourProfessional => 'Tu profesional';

  @override
  String get careProNotFoundTitle => 'No encontramos a este profesional';

  @override
  String get careProNotFoundBody =>
      'Puede que ya no acepte nuevas reservas. Todos los profesionales que aparecen en la búsqueda están verificados y disponibles.';

  @override
  String get careFindAProfessional => 'Buscar profesional';

  @override
  String get careAppointmentsTitle => 'Citas';

  @override
  String get careRemindersPrivacyNote =>
      'Los recordatorios nunca muestran el nombre de un profesional en tu pantalla de bloqueo.';

  @override
  String get careAppointmentTitle => 'Cita';

  @override
  String get careAppointmentNotFoundTitle => 'No encontramos esta cita';

  @override
  String get careAppointmentNotFoundBody =>
      'Puede que se haya cambiado o eliminado.';

  @override
  String get careAllAppointments => 'Todas las citas';

  @override
  String get careBookingTitle => 'Reserva';

  @override
  String get careBookingClosePending => 'Cerrar; la reserva queda pendiente';

  @override
  String get careBookingBackToReview => 'Volver a la revisión';

  @override
  String get careViewAppointment => 'Ver cita';

  @override
  String get careBackToHome => 'Volver al inicio';

  @override
  String get careYourAppointments => 'Tus citas';

  @override
  String get careFilters => 'Filtros';

  @override
  String careFiltersOn(int count) {
    return 'Filtros, $count activos';
  }

  @override
  String get careNoMatches => 'Sin resultados';

  @override
  String careVerifiedProCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count profesionales verificados',
      one: '1 profesional verificado',
    );
    return '$_temp0';
  }

  @override
  String get careRegistrationCheckedNote =>
      'Mettafy comprueba el registro de cada profesional antes de que se pueda reservar una cita.';

  @override
  String get careRemoveFromSaved => 'Quitar de guardados';

  @override
  String get careSaveProfile => 'Guardar perfil';

  @override
  String get careSavedToList => 'Guardado en tu lista';

  @override
  String get careRemovedFromSaved => 'Quitado de guardados';

  @override
  String get careSeeAllAvailability => 'Ver toda la disponibilidad';

  @override
  String careTabWithCount(String label, int count) {
    return '$label · $count';
  }

  @override
  String careCarePlanLinkSemantics(String name, String date) {
    return 'Tu plan de cuidado, escrito por $name. Actualizado el $date';
  }

  @override
  String get careYourCarePlan => 'Tu plan de cuidado';

  @override
  String careWrittenByUpdated(String name, String date) {
    return 'Escrito por $name · actualizado el $date';
  }

  @override
  String get careOfflineTitle => 'Estás sin conexión';

  @override
  String get careLoadFailedTitle => 'No pudimos cargar esto';

  @override
  String get careCheckConnection => 'Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get careAppointmentMissingTitle => 'No encontramos esa cita';

  @override
  String get careAppointmentMissingBody =>
      'Puede que se haya cancelado o cambiado.';

  @override
  String get careSearchHint => 'Nombre, idioma o motivo';

  @override
  String get careSearchLabel => 'Buscar por nombre, idioma o motivo';

  @override
  String get careTypeOfProfessional => 'Tipo de profesional';

  @override
  String get careKindAll => 'Todos';

  @override
  String get careClearFilters => 'Borrar filtros';

  @override
  String get careClear => 'Borrar';

  @override
  String get careCredentialsVerified => 'Credenciales verificadas';

  @override
  String careProCardSemantics(
    String name,
    String kind,
    String scope,
    String next,
    String languages,
    String fee,
  ) {
    return '$name, $kind. $scope Próximo horario: $next. $languages. $fee';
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
      '¿No sabes a quién acudir? Qué puede y qué no puede hacer cada tipo de profesional';

  @override
  String get careNotSureWhoToSee => '¿No sabes a quién acudir?';

  @override
  String get careKindGuideCardBody =>
      'Qué puede y qué no puede hacer cada tipo de profesional';

  @override
  String get careKindGuideTitle => '¿Qué profesional es adecuado para mí?';

  @override
  String get careKindGuideIntro =>
      'Cualquiera de ellos es un buen primer paso. Si tienes dudas, un profesional de la orientación o de la psicología puede ayudarte a decidir y derivarte.';

  @override
  String get careClinician => 'Perfil clínico';

  @override
  String get careNotAClinician => 'Perfil no clínico';

  @override
  String careSeeKind(String kinds) {
    return 'Ver profesionales de $kinds';
  }

  @override
  String get careNeedHelpNowLead => '¿Necesitas ayuda ahora mismo? ';

  @override
  String careNeedHelpNowBody(String crisisLine) {
    return 'Usa Ayuda ya, o llama a $crisisLine. Es gratis y está siempre disponible.';
  }

  @override
  String get careFilterProfessional => 'Profesional';

  @override
  String get careFilterConsultationType => 'Tipo de consulta';

  @override
  String get careFilterLanguage => 'Idioma';

  @override
  String get careFilterWhen => 'Cuándo';

  @override
  String get careFilterFee => 'Tarifa por sesión';

  @override
  String get careFilterPreferToSee => 'Preferiría que me atendiera';

  @override
  String get careNoPreference => 'Sin preferencia';

  @override
  String get careClearAll => 'Borrar todo';

  @override
  String get careNoMatchesYet => 'Aún sin resultados';

  @override
  String careShowProfessionals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mostrar $count profesionales',
      one: 'Mostrar 1 profesional',
    );
    return '$_temp0';
  }

  @override
  String careNoResultsQuery(String query) {
    return 'Nada coincide con «$query». Prueba con un nombre, un idioma o un motivo, como el sueño.';
  }

  @override
  String careNoResultsFilters(String filters) {
    return '$filters a la vez no dieron resultados esta semana. Ampliar un filtro suele ayudar.';
  }

  @override
  String get careNoResultsTitle => 'Nadie coincide con todos estos filtros';

  @override
  String get careClearSearch => 'Borrar búsqueda';

  @override
  String careRemoveFilter(String filter) {
    return 'Quitar «$filter»';
  }

  @override
  String get careClearAllFilters => 'Borrar todos los filtros';

  @override
  String careListAnd(String items, String last) {
    return '$items y $last';
  }

  @override
  String careRatingSummary(String rating, int count, int years) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reseñas',
      one: '1 reseña',
    );
    String _temp1 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years años',
      one: '1 año',
    );
    return '$rating de $_temp0 · $_temp1 de experiencia';
  }

  @override
  String careWhatKindDoes(String kind) {
    return 'Qué hace un profesional de $kind';
  }

  @override
  String get careCompareKinds => 'Comparar tipos de profesional';

  @override
  String get careCredentials => 'Credenciales';

  @override
  String get careQualification => 'Titulación';

  @override
  String get careRegistration => 'Registro';

  @override
  String get careVerifiedByMettafy => 'Verificado por Mettafy';

  @override
  String get careExperience => 'Experiencia';

  @override
  String careYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count años',
      one: '1 año',
    );
    return '$_temp0';
  }

  @override
  String get careLanguages => 'Idiomas';

  @override
  String get careBasedIn => 'Ubicación';

  @override
  String careBasedInValue(String city) {
    return '$city · atiende en línea a personas de toda la India';
  }

  @override
  String get careConsultations => 'Consultas';

  @override
  String careModeMinutes(String mode, int minutes) {
    return '$mode · $minutes min';
  }

  @override
  String careFreeCancelBefore(String window) {
    return 'Puedes cancelar o reprogramar gratis hasta $window antes del inicio.';
  }

  @override
  String get careAbout => 'Acerca de';

  @override
  String get careNextAvailable => 'Próxima disponibilidad';

  @override
  String get careNoOpenTimesThreeWeeks =>
      'No hay horarios libres en las próximas tres semanas.';

  @override
  String get careWhatPeopleSay => 'Lo que dice la gente';

  @override
  String careRatedSemantics(String rating, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reseñas',
      one: '1 reseña',
    );
    return 'Valoración de $rating sobre 5 en $_temp0';
  }

  @override
  String careRatingShort(String rating, int count) {
    return '$rating · $count';
  }

  @override
  String get careReviewsNote =>
      'Las reseñas son de personas que completaron una sesión. Nunca se muestran los nombres.';

  @override
  String careQuoted(String text) {
    return '«$text»';
  }

  @override
  String careBookingStepOf(int step, int total) {
    return 'Reserva · paso $step de $total';
  }

  @override
  String careStepOf(int step, int total) {
    return 'Paso $step de $total';
  }

  @override
  String get careMorning => 'Mañana';

  @override
  String get careAfternoon => 'Tarde';

  @override
  String get careEvening => 'Noche';

  @override
  String get carePreviousWeek => 'Semana anterior';

  @override
  String get careNextWeek => 'Semana siguiente';

  @override
  String get careDotMeansOpen =>
      'Un punto indica que ese día hay horarios libres.';

  @override
  String careSlotJustBooked(String time) {
    return 'Otra persona acaba de reservar el horario de las $time';
  }

  @override
  String get careSlotJustBookedBody =>
      'No se te ha cobrado nada. Elige otro horario abajo.';

  @override
  String get careDismiss => 'Cerrar';

  @override
  String get careThatDidntWork => 'Eso no funcionó';

  @override
  String careNoTimesLeftOn(String weekday) {
    return 'No quedan horarios el $weekday';
  }

  @override
  String get carePickDayWithDot =>
      'Elige un día con un punto, o prueba la semana siguiente.';

  @override
  String get careTimesInIst =>
      'Horarios en tu zona horaria, hora estándar de la India.';

  @override
  String careSlotBookedSemantics(String time) {
    return '$time, reservado';
  }

  @override
  String get careShareBeforeSession => 'Compartir antes de la sesión';

  @override
  String careShareConsentNote(String name) {
    return 'Tú eliges qué puede ver $name, y puedes dejar de compartir en cualquier momento. No se comparte nada más de Mettafy.';
  }

  @override
  String careNameKind(String name, String kind) {
    return '$name · $kind';
  }

  @override
  String get careConsultationFee => 'Tarifa de la consulta';

  @override
  String get careProSaving => 'Ahorro Pro';

  @override
  String careMinusAmount(String amount) {
    return '−$amount';
  }

  @override
  String get careTaxesAndCharges => 'Impuestos y cargos';

  @override
  String get careIncluded => 'Incluidos';

  @override
  String get careYouPay => 'Pagas';

  @override
  String get careProSavingNote =>
      'Mettafy cubre el ahorro: tu profesional sigue cobrando su tarifa completa.';

  @override
  String get carePaymentPending => 'Pago pendiente';

  @override
  String get careStatusCancelled => 'Cancelada';

  @override
  String get careStatusCompleted => 'Completada';

  @override
  String careModeMinutesName(String mode, int minutes, String name) {
    return '$mode · $minutes min · $name';
  }

  @override
  String get careCheckPayment => 'Comprobar pago';

  @override
  String get careJoinNow => 'Unirse ahora';

  @override
  String careJoinOpensBefore(int minutes) {
    return 'Podrás unirte $minutes min antes';
  }

  @override
  String get careDetails => 'Detalles';

  @override
  String get careBookAgain => 'Reservar de nuevo';

  @override
  String get careGiveFeedback => 'Dar tu opinión';

  @override
  String get careBookAnotherTime => 'Reservar otro horario';

  @override
  String get careEmptyUpcomingTitle => 'Aún no hay nada reservado';

  @override
  String get careEmptyUpcomingBody =>
      'Cuando reserves una consulta aparecerá aquí, con un recordatorio antes de que empiece.';

  @override
  String get careEmptyPastTitle => 'No hay consultas pasadas';

  @override
  String get careEmptyPastBody =>
      'Aquí aparecerán las sesiones que hayas tenido.';

  @override
  String get careEmptyCancelledTitle => 'Nada cancelado';

  @override
  String get careEmptyCancelledBody =>
      'Aquí aparecen las citas canceladas y sus reembolsos.';

  @override
  String get careChooseTimeToContinue => 'Elige un horario para continuar';

  @override
  String get careConfirmNewTime => 'Confirmar nuevo horario';

  @override
  String carePayAndConfirm(String amount) {
    return 'Pagar $amount y confirmar';
  }

  @override
  String get careContinue => 'Continuar';

  @override
  String get carePayOnWeb => 'Por ahora, paga en la web.';

  @override
  String get carePaymentsUnavailable =>
      'Los pagos no están disponibles ahora mismo. No se ha cobrado nada.';

  @override
  String careMoveAppointmentWith(String name) {
    return 'Cambia tu cita con $name';
  }

  @override
  String careChooseTimeWith(String name) {
    return 'Elige un horario con $name';
  }

  @override
  String careCurrently(String when) {
    return 'Actualmente: $when';
  }

  @override
  String careMovingFreeUntil(String window) {
    return 'Cambiarla es gratis hasta $window antes del inicio.';
  }

  @override
  String careWhatShouldSee(String name) {
    return '¿Qué te gustaría que viera $name?';
  }

  @override
  String careShareStepIntro(String name) {
    return '$name solo ve lo que actives aquí, y solo para esta consulta. Compartir es opcional; la sesión funciona igual.';
  }

  @override
  String get careNeverShared => 'Nunca se comparte';

  @override
  String get careNeverSharedAi => 'Tus conversaciones con tu acompañante de IA';

  @override
  String get careNeverSharedJournal =>
      'Entradas del diario y grabaciones de voz';

  @override
  String get careNeverSharedOther => 'Nada de otras citas';

  @override
  String get careNoteLabel =>
      '¿Hay algo de lo que te gustaría hablar? (opcional)';

  @override
  String get careNoteHint =>
      'Por ejemplo: me cuesta más dormir desde que tuve una fecha de entrega';

  @override
  String get careNoteHelper =>
      'Solo para ti. Se muestra en tu cita para que lo recuerdes.';

  @override
  String get careCheckNewTime => 'Revisa el nuevo horario';

  @override
  String get careReviewAndPay => 'Revisar y pagar';

  @override
  String careSlotModeMinutes(String when, String mode, int minutes) {
    return '$when · $mode · $minutes min';
  }

  @override
  String careMovingFrom(String when) {
    return 'Cambio desde $when';
  }

  @override
  String careSharingWith(String name) {
    return 'Compartiendo con $name';
  }

  @override
  String get careChange => 'Cambiar';

  @override
  String careProEndsBeforeSession(String date) {
    return 'Tu plan Pro termina el $date, antes de esta sesión. El descuento se aplica porque pagas ahora.';
  }

  @override
  String get carePayWith => 'Pagar con';

  @override
  String get careRazorpayCheckout => 'Pago seguro con Razorpay';

  @override
  String get carePayDemoNote =>
      'Los pagos están en modo de prueba. Tú eliges cómo termina el pago; no se cobra nada.';

  @override
  String get carePayWebOnlyNote =>
      'Por ahora, paga en la web. El pago con Razorpay se abre en la versión de Mettafy para navegador.';

  @override
  String get carePayRazorpayNote =>
      'Tarjeta, UPI, banca en línea o billetera. Introduces los datos de pago en Razorpay, nunca en Mettafy.';

  @override
  String careSlotHeldWhilePay(int minutes) {
    return 'Tu horario queda reservado $minutes minutos mientras pagas.';
  }

  @override
  String get careAddedToCalendar =>
      'Añadido a tu calendario. El evento se titula solo «Cita».';

  @override
  String get careTryAnotherMethod => 'Probar otro método';

  @override
  String get careTryAgain => 'Intentar de nuevo';

  @override
  String get carePaymentFailedTitle => 'El pago no se realizó';

  @override
  String carePaymentFailedBody(String name, int minutes) {
    return 'No se te ha cobrado nada. Tu horario con $name queda reservado $minutes minutos más.';
  }

  @override
  String get carePaymentConfirmingTitle => 'Se está confirmando el pago';

  @override
  String get carePaymentConfirmingBody =>
      'Esto puede tardar hasta un minuto. Mantén esta pantalla abierta; estamos reservando tu horario.';

  @override
  String get careCheckStatus => 'Comprobar estado';

  @override
  String get careNeedHelpWithPayment => '¿Necesitas ayuda con el pago?';

  @override
  String get careHelpWithPayment => 'Ayuda con el pago';

  @override
  String get careHelpWithPaymentBody =>
      'Si se descontó dinero de tu cuenta pero la reserva no se confirma en una hora, se reembolsa automáticamente. También puedes escribir a soporte desde Ajustes, indicando la hora en que pagaste.';

  @override
  String careMovedTo(String weekday, String time) {
    return 'Cambiada al $weekday, $time';
  }

  @override
  String careMovedBody(String when, String name) {
    return '$when. Ya avisamos a $name. Todo lo que elegiste compartir sigue igual.';
  }

  @override
  String get careAddToCalendar => 'Añadir al calendario';

  @override
  String get careYouAreBooked => 'Tu reserva está hecha';

  @override
  String get careBookedBody =>
      'Te enviamos los detalles a tu correo. No aparecerá nada sobre la cita en tu pantalla de bloqueo.';

  @override
  String careKindModeMinutes(String kind, String mode, int minutes) {
    return '$kind · $mode · $minutes min';
  }

  @override
  String careSharingSummary(String items) {
    return 'Compartiendo: $items';
  }

  @override
  String get careStatusConfirmed => 'Confirmada';

  @override
  String get carePaymentHeldBody =>
      'Estamos reservando tu horario. Esto puede tardar hasta un minuto; te avisaremos cuando se confirme.';

  @override
  String get carePaymentReceived => 'Pago recibido. Tu reserva está hecha.';

  @override
  String get carePaymentStillConfirming =>
      'Aún se está confirmando. Te avisaremos.';

  @override
  String careRangeMode(String range, String mode) {
    return '$range · $mode';
  }

  @override
  String careKindLanguages(String kind, String languages) {
    return '$kind · $languages';
  }

  @override
  String get careJoinAfterPayment => 'Podrás unirte cuando se confirme el pago';

  @override
  String get careJoinConsultation => 'Unirse a la consulta';

  @override
  String careJoinOpensAt(String time) {
    return 'Podrás unirte a las $time';
  }

  @override
  String get careTestCameraMic => 'Probar cámara y micrófono';

  @override
  String get careBeforeYouJoin => 'Antes de unirte';

  @override
  String get careNoteWhatToTalkAbout => 'Anota de qué quieres hablar';

  @override
  String careYourNoteValue(String note) {
    return 'Tu nota: $note';
  }

  @override
  String get careHowToPrepare => 'Cómo prepararte';

  @override
  String get careReschedule => 'Reprogramar';

  @override
  String get careCancel => 'Cancelar';

  @override
  String get careCancelAppointment => 'Cancelar cita';

  @override
  String careFreeCancelUntil(String when) {
    return 'Puedes cancelar o reprogramar gratis hasta $when. Después, la tarifa no se reembolsa.';
  }

  @override
  String careWithinWindowNoRefund(String window) {
    return 'Faltan menos de $window para el inicio, así que si cancelas la tarifa no se reembolsa. Aún puedes reprogramar una vez.';
  }

  @override
  String get careLockScreenNote =>
      'No aparece nada sobre esta cita en tu pantalla de bloqueo. Los recordatorios solo dicen «Tienes una cita».';

  @override
  String careTimeModeMinutes(String time, String mode, int minutes) {
    return '$time · $mode · $minutes min';
  }

  @override
  String get careHowWasIt => '¿Qué tal fue?';

  @override
  String get careThanksForFeedback => 'Gracias por tu opinión';

  @override
  String get careBookFollowUp => 'Reservar un seguimiento';

  @override
  String get careWhatYouShared => 'Lo que compartiste';

  @override
  String get careNothingIsShared => 'No se comparte nada';

  @override
  String careStillShared(String items) {
    return 'Aún compartido: $items';
  }

  @override
  String get careStop => 'Detener';

  @override
  String careNoLongerSees(String name) {
    return '$name ya no puede ver lo que compartiste.';
  }

  @override
  String careYourCarePlanFrom(String name) {
    return 'Tu plan de cuidado de $name';
  }

  @override
  String get careCancelledTitle => 'Tu cita está cancelada';

  @override
  String careCancelledBody(
    String when,
    String name,
    String amount,
    String period,
  ) {
    return '$when con $name. Tu reembolso de $amount llegará a tu método de pago original en $period.';
  }

  @override
  String get careTipQuietPlace =>
      'Busca un lugar tranquilo y privado, y usa auriculares si puedes.';

  @override
  String get careTipWifi =>
      'Conéctate por wifi si es posible. Solo audio funciona con una conexión débil.';

  @override
  String get careTipJotDown =>
      'Anota dos o tres cosas de las que más quieras hablar.';

  @override
  String get careTipMedicines =>
      'Ten a mano una lista de los medicamentos que tomes, si aplica.';

  @override
  String careNothingPreparedOk(String name) {
    return 'No pasa nada si llegas sin nada preparado. $name guiará la conversación.';
  }

  @override
  String careActionRowSemantics(String text, String action) {
    return '$text. $action';
  }

  @override
  String careWhatCanSee(String name) {
    return 'Qué puede ver $name';
  }

  @override
  String careManageSharingBody(String name) {
    return '$name pierde el acceso en cuanto desactivas un elemento. Las notas clínicas que escribe son suyas; lo que compartes sigue siendo tuyo.';
  }

  @override
  String get careDone => 'Listo';

  @override
  String get careStopSharingEverything => 'Dejar de compartir todo';

  @override
  String get careStarterSleep => 'Últimamente me cuesta más dormir';

  @override
  String get careStarterWorry => 'Preocupación después del trabajo';

  @override
  String get careStarterMedication => 'Preguntas sobre la medicación';

  @override
  String get careStarterScreening => 'Qué significa el resultado del cribado';

  @override
  String get careWhatToTalkAbout => '¿De qué te gustaría hablar?';

  @override
  String get careNotePrivate =>
      'Esta nota es solo para ti. Menciónala en la sesión si quieres.';

  @override
  String get careYourNote => 'Tu nota';

  @override
  String get careNoteFewWords => 'Con unas palabras basta';

  @override
  String get careSaveNote => 'Guardar nota';

  @override
  String get careNoteSaved => 'Nota guardada';

  @override
  String get careCancelThisTitle => '¿Cancelar esta cita?';

  @override
  String careCancelRefundBody(String amount) {
    return 'Estás dentro del periodo de cancelación gratuita, así que se reembolsarán $amount a tu método de pago original.';
  }

  @override
  String careCancelNoRefundBody(String window) {
    return 'Faltan menos de $window para el inicio, así que la tarifa no se reembolsa. Reprogramar una vez sigue siendo gratis.';
  }

  @override
  String get careKeepAppointment => 'Mantener mi cita';

  @override
  String get careRescheduleInstead => 'Mejor reprogramar';

  @override
  String get careCancelFailed =>
      'No pudimos cancelarla. Inténtalo de nuevo en un momento.';

  @override
  String careCancelDone(String name) {
    return 'Cita cancelada. Ya avisamos a $name.';
  }

  @override
  String careAppointmentsWebSubtitle(int minutes) {
    return 'Podrás unirte $minutes minutos antes de cada consulta. Tú decides qué puede ver cada profesional.';
  }

  @override
  String get careCarePlan => 'Plan de cuidado';

  @override
  String get careAppointmentNotFoundBodyWeb =>
      'Puede que se haya cambiado o eliminado. Tus otras citas están abajo.';

  @override
  String get careBook => 'Reservar';

  @override
  String get careBackToProfile => 'Volver al perfil';

  @override
  String get careBack => 'Atrás';

  @override
  String get careYourBooking => 'Tu reserva';

  @override
  String get careSummaryWhen => 'Cuándo';

  @override
  String get careNotChosenYet => 'Aún sin elegir';

  @override
  String get careSummaryConsultation => 'Consulta';

  @override
  String get careSummarySharing => 'Compartir';

  @override
  String get careFindWebSubtitle =>
      'Psiquiatras, psicólogos y profesionales de orientación, todos verificados. Cada perfil indica lo que ese profesional puede y no puede hacer.';

  @override
  String careFiltersCount(int count) {
    return 'Filtros · $count';
  }

  @override
  String carePreviewOf(String name) {
    return 'Vista previa de $name';
  }

  @override
  String careFeeMinutes(String fee, int minutes) {
    return '$fee · $minutes min';
  }

  @override
  String get careViewFullProfile => 'Ver perfil completo';

  @override
  String get careNoPlanTitle => 'Aún no hay plan de cuidado';

  @override
  String get careNoPlanBody =>
      'Después de una consulta, un profesional de psiquiatría o psicología puede compartir aquí un plan contigo.';

  @override
  String carePlanWebSubtitle(String name) {
    return 'Escrito por $name. Solo lectura: Mettafy te ayuda a seguirlo y nunca lo cambia.';
  }

  @override
  String get careWrittenByClinician => 'Escrito por tu profesional clínico';

  @override
  String get careReadOnly => 'Solo lectura';

  @override
  String careKindUpdated(String kind, String date) {
    return '$kind · actualizado el $date';
  }

  @override
  String careOnlyAuthorCanChange(String name) {
    return 'Solo $name puede cambiar este plan. Mettafy y tu acompañante de IA pueden recordártelo, pero nunca cambiarlo.';
  }

  @override
  String get careThePlan => 'El plan';

  @override
  String careInAuthorsWords(String name) {
    return 'En palabras de $name';
  }

  @override
  String get careGoalsFourWeeks => 'Metas para las próximas cuatro semanas';

  @override
  String get careFollowUpTasks => 'Tareas de seguimiento';

  @override
  String careTasksDoneOf(int done, int total) {
    return '$done de $total tuyas hechas';
  }

  @override
  String careTaskMineSemantics(String title, String due, String done) {
    String _temp0 = intl.Intl.selectLogic(done, {
      'true': ', hecha',
      'other': '',
    });
    return '$title, para ti, $due$_temp0';
  }

  @override
  String careTaskYouDue(String due) {
    return 'Tú · $due';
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
      'Marcar una tarea registra tu progreso. No cambia el plan.';

  @override
  String get careNextReview => 'Próxima revisión';

  @override
  String careReviewNotBooked(String when) {
    return '$when · aún sin reservar';
  }

  @override
  String careBookedFor(String when) {
    return 'Reservada para $when';
  }

  @override
  String get careFindATime => 'Buscar un horario';

  @override
  String get careBetweenSessions => 'Entre sesiones';

  @override
  String get careHelpNow => 'Ayuda ya';

  @override
  String get careQuestionsAboutPlan =>
      '¿Tienes preguntas sobre el plan? Llévalas a tu próxima consulta.';

  @override
  String get careLeaveConsultationTitle => '¿Salir de la consulta?';

  @override
  String careLeaveConsultationBody(String time) {
    return 'Puedes volver a unirte desde tu cita hasta las $time.';
  }

  @override
  String get careStay => 'Quedarme';

  @override
  String get careLeave => 'Salir';

  @override
  String get careYourCameraPreview => 'Vista previa de tu cámara';

  @override
  String get careCameraNotAvailable => 'Cámara no disponible';

  @override
  String get careStartingCamera => 'Iniciando tu cámara…';

  @override
  String get careCameraIsOff => 'La cámara está apagada';

  @override
  String get careCouldntConnect => 'No pudimos conectarte';

  @override
  String get careCameraNotWorkingTitle => 'Tu cámara no funciona';

  @override
  String careCameraNotWorkingBody(String name) {
    return 'Puedes unirte solo con audio mientras lo solucionas. Le avisaremos a $name de que estás con audio.';
  }

  @override
  String get careCheckCameraMic => 'Comprueba tu cámara y tu micrófono';

  @override
  String get careReadyToJoin => '¿Todo listo para unirte?';

  @override
  String get careDeviceCheckNote =>
      'No se graba ni se envía nada. Esto solo comprueba tus dispositivos.';

  @override
  String careReadyToJoinBody(String when, String name) {
    return '$when con $name. Las sesiones nunca se graban.';
  }

  @override
  String get careMicPickingUp => 'El micrófono capta sonido';

  @override
  String get careMicIsOff => 'El micrófono está apagado';

  @override
  String get careMuteMic => 'Silenciar micrófono';

  @override
  String get careUnmuteMic => 'Activar micrófono';

  @override
  String get careTurnCameraOff => 'Apagar cámara';

  @override
  String get careTurnCameraOn => 'Encender cámara';

  @override
  String get careJoinWithAudio => 'Unirse con audio';

  @override
  String get careTestCameraAgain => 'Probar la cámara otra vez';

  @override
  String get careEverythingWorks => 'Todo funciona';

  @override
  String get careMyCameraNotWorking => 'Mi cámara no funciona';

  @override
  String get careClose => 'Cerrar';

  @override
  String get careDeviceCheck => 'Comprobación de dispositivos';

  @override
  String get careVideoConsultation => 'Videoconsulta';

  @override
  String get careNetGood => 'Buena conexión';

  @override
  String get careNetWeak => 'Conexión débil';

  @override
  String get careNetReconnecting => 'Reconectando';

  @override
  String carePrivateSessionElapsed(String clock) {
    return 'Sesión privada, $clock transcurridos';
  }

  @override
  String get carePrivateSession => 'Sesión privada';

  @override
  String carePrivateClock(String clock) {
    return 'Privada · $clock';
  }

  @override
  String get carePrivate => 'Privada';

  @override
  String careNetSemantics(String status) {
    return '$status. Detalles de la conexión';
  }

  @override
  String careVideoOf(String name) {
    return 'Video de $name';
  }

  @override
  String carePeerLeft(String name) {
    return '$name salió de la llamada';
  }

  @override
  String carePeerTold(String name) {
    return 'Avisamos a $name de que estás aquí';
  }

  @override
  String get careConnecting => 'Conectando…';

  @override
  String carePeerMutedCamOff(String name) {
    return '$name tiene el micrófono silenciado · cámara apagada';
  }

  @override
  String get careCameraOff => 'Cámara apagada';

  @override
  String careStayHereRejoin(String name, String time) {
    return 'Quédate aquí: $name puede volver a unirse hasta las $time.';
  }

  @override
  String careWaitingRoom(String name, String time) {
    return 'Estás en la sala de espera. $name te dejará entrar a las $time.';
  }

  @override
  String get careYourCameraIsOff => 'Tu cámara está apagada';

  @override
  String get careYou => 'Tú';

  @override
  String get careYouAreMuted => 'Tu micrófono está silenciado';

  @override
  String get careCloseChat => 'Cerrar chat';

  @override
  String get careOpenChat => 'Abrir chat';

  @override
  String get careLeaveConsultation => 'Salir de la consulta';

  @override
  String get careLeaveWaitingRoom => 'Salir de la sala de espera';

  @override
  String get careSlowConnectionTitle => 'La conexión es lenta';

  @override
  String get careSlowConnectionBody =>
      'Puede que el video se detenga. Solo audio funciona bien con una conexión débil.';

  @override
  String get careAudioOnly => 'Solo audio';

  @override
  String get careOnAudio => 'Con audio';

  @override
  String get careConnectionProblem => 'Problema de conexión';

  @override
  String careChatNotReady(String name) {
    return 'El chat se conecta un momento después de que $name se una. Vuelve a intentarlo en breve.';
  }

  @override
  String get careConnection => 'Conexión';

  @override
  String get careNetGoodBody =>
      'Tu conexión es buena. El video y el audio deberían oírse y verse con claridad.';

  @override
  String get careNetWeakBody =>
      'Tu conexión es lenta. Puede que el video se detenga; cambiar a solo audio suele ayudar.';

  @override
  String get careNetReconnectingBody =>
      'Perdimos la conexión un momento y estamos reconectando.';

  @override
  String get careSwitchToAudio => 'Cambiar a solo audio';

  @override
  String get careTurnVideoOn => 'Volver a activar el video';

  @override
  String get careReconnectingEllipsis => 'Reconectando…';

  @override
  String get careReconnectingBody =>
      'Sigues en la sesión. Esto suele tardar unos segundos; el tiempo que pierdas no se cuenta.';

  @override
  String get careLeaveInstead => 'Mejor salir';

  @override
  String careFeedbackTitle(String name) {
    return '¿Qué tal fue tu sesión con $name?';
  }

  @override
  String careFeedbackIntro(String name) {
    return 'Tu respuesta llega a Mettafy, no a $name con tu nombre.';
  }

  @override
  String get careFeedbackRatingGroup => 'Cómo fue la sesión';

  @override
  String get careFeedbackCommentLabel => '¿Hay algo que quieras que sepamos?';

  @override
  String get careOptional => 'Opcional';

  @override
  String careFollowUpSuggested(String name) {
    return '$name sugirió un seguimiento en dos semanas';
  }

  @override
  String get careCarePlanUnderAppointments =>
      'Tu plan de cuidado está en Citas';

  @override
  String get careConcernSemantics =>
      'Algo no me pareció bien. Pedir al equipo de cuidado que se ponga en contacto conmigo';

  @override
  String get careConcernTitle => 'Algo no me pareció bien';

  @override
  String careConcernBody(String name) {
    return 'El equipo de cuidado de Mettafy se pondrá en contacto contigo en privado. A $name no se le dice quién lo comunicó.';
  }

  @override
  String get careSendFeedback => 'Enviar opinión';

  @override
  String get careThankYou => 'Gracias';

  @override
  String get careFeedbackThanksConcern =>
      'Recibimos tu opinión. Alguien del equipo de cuidado se pondrá en contacto contigo en un día hábil.';

  @override
  String get careFeedbackThanks =>
      'Tu opinión ayuda a que la atención en Mettafy sea segura y útil.';

  @override
  String get careViewCarePlan => 'Ver plan de cuidado';

  @override
  String get careSkip => 'Omitir';

  @override
  String get careSkipFeedback => 'Omitir opinión';

  @override
  String get commonLoading => 'Cargando';

  @override
  String get commonLoadFailedTitle => 'No pudimos cargar esto';

  @override
  String get commonLoadFailedBody => 'Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get commonRetry => 'Reintentar';

  @override
  String get commonClose => 'Cerrar';

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get commonConfirm => 'Confirmar';

  @override
  String get commonCompanionTyping => 'Tu acompañante está escribiendo';

  @override
  String get commonScreenBeingBuilt => 'Esta pantalla está en construcción.';

  @override
  String commonNumberCopied(String number) {
    return '$number copiado. Llama desde tu teléfono.';
  }

  @override
  String commonNamedNumberCopied(String name, String number) {
    return '$name · $number copiado. Llama desde tu teléfono.';
  }

  @override
  String get commonMoodPrompt => '¿Cómo estás ahora mismo?';

  @override
  String get commonGetHelpNow => 'Pedir ayuda ya';

  @override
  String get shellNotFoundGoStart => 'Ir al inicio';

  @override
  String get shellNotFoundBackWorkspace => 'Volver a tu espacio de trabajo';

  @override
  String get shellNotFoundBackAdmin => 'Volver al resumen de administración';

  @override
  String get shellNotFoundBackHome => 'Volver al inicio';

  @override
  String get shellNotFoundTitle => 'No encontramos esa página';

  @override
  String get shellNotFoundBody =>
      'Puede que el enlace sea antiguo o tenga un error. Nada de lo que has guardado se ve afectado.';

  @override
  String get shellOpenCompanion => 'Abrir tu acompañante de IA';

  @override
  String get commonCategoryYoga => 'Yoga';

  @override
  String get commonCategoryYogaLong => 'Yoga y movimiento suave';

  @override
  String get commonCategoryMeditation => 'Meditación';

  @override
  String get commonCategoryBreathing => 'Respiración';

  @override
  String get commonCategorySleep => 'Sueño';

  @override
  String get commonCategorySleepLong => 'Apoyo para el sueño';

  @override
  String get commonCategoryStress => 'Estrés';

  @override
  String get commonCategoryStressLong => 'Manejo del estrés';

  @override
  String get commonCategoryActivation => 'Activación';

  @override
  String get commonCategoryActivationLong => 'Activación conductual';

  @override
  String get commonCategoryReflection => 'Reflexión';

  @override
  String get commonCategoryReflectionLong => 'Reflexión y diario';

  @override
  String get commonCategoryLearning => 'Aprendizaje';

  @override
  String get commonCategoryLearningLong => 'Educación sobre estilo de vida';

  @override
  String get commonSlotMorning => 'Mañana';

  @override
  String get commonSlotMidday => 'Mediodía';

  @override
  String get commonSlotAfternoon => 'Tarde';

  @override
  String get commonSlotEvening => 'Noche';

  @override
  String get commonSlotBeforeSleep => 'Antes de dormir';

  @override
  String get commonFormatVideo => 'Video';

  @override
  String get commonFormatAudioTranscript => 'Audio con transcripción';

  @override
  String get commonFormatGuided => 'Guiado';

  @override
  String commonActivityMeta(int minutes, String format) {
    return '$minutes min · $format';
  }

  @override
  String get commonProPsychiatrist => 'Psiquiatría';

  @override
  String get commonProPsychiatristScope =>
      'Puede evaluar, diagnosticar y recetar.';

  @override
  String get commonProClinicalPsychologist => 'Psicología clínica';

  @override
  String get commonProClinicalPsychologistScope =>
      'Puede evaluar y ofrecer terapia psicológica.';

  @override
  String get commonProCounsellingPsychologist => 'Psicología de orientación';

  @override
  String get commonProCounsellingPsychologistScope =>
      'Terapia conversacional y apoyo estructurado.';

  @override
  String get commonProCounsellor => 'Orientación psicológica';

  @override
  String get commonProCounsellorScope =>
      'Apoyo conversacional para las dificultades del día a día.';

  @override
  String commonProTitle(String kind, String credentials) {
    return '$kind · $credentials';
  }

  @override
  String get commonModeVideo => 'Video';

  @override
  String get commonModeAudio => 'Audio';

  @override
  String get commonModeInPerson => 'En persona';

  @override
  String get commonModeChat => 'Chat';

  @override
  String get commonMoodRough => 'Muy mal';

  @override
  String get commonMoodLow => 'Bajo';

  @override
  String get commonMoodOkay => 'Normal';

  @override
  String get commonMoodGood => 'Bien';

  @override
  String get commonMoodGreat => 'Genial';

  @override
  String get commonBandTypical => 'Rango habitual';

  @override
  String get commonBandMild => 'Algunas señales';

  @override
  String get commonBandElevated => 'Conviene revisarlo';

  @override
  String get shellNavHome => 'Inicio';

  @override
  String get shellNavExplore => 'Explorar';

  @override
  String get shellNavAssess => 'Evaluar';

  @override
  String get shellNavInsights => 'Tendencias';

  @override
  String get shellNavProfile => 'Perfil';

  @override
  String get shellNavMyWellness => 'Mi bienestar';

  @override
  String get shellNavAssessments => 'Evaluaciones';

  @override
  String get shellNavAiCompanion => 'Acompañante de IA';

  @override
  String get shellNavDailyRoutine => 'Rutina diaria';

  @override
  String get shellNavYogaMeditation => 'Yoga y meditación';

  @override
  String get shellNavBreathing => 'Respiración';

  @override
  String get shellNavSleepStress => 'Sueño y estrés';

  @override
  String get shellNavProgressInsights => 'Progreso y tendencias';

  @override
  String get shellNavFindProfessional => 'Buscar profesional';

  @override
  String get shellNavAppointments => 'Citas';

  @override
  String get shellNavResources => 'Recursos';

  @override
  String get shellNavSettings => 'Ajustes';

  @override
  String get shellNavOverview => 'Resumen';

  @override
  String get shellNavMyClients => 'Mis clientes';

  @override
  String get shellNavClientInsights => 'Tendencias de clientes';

  @override
  String get shellNavClinicalNotes => 'Notas clínicas';

  @override
  String get shellNavCarePlans => 'Planes de cuidado';

  @override
  String get shellNavMessages => 'Mensajes';

  @override
  String get shellNavAvailability => 'Disponibilidad';

  @override
  String get shellNavReports => 'Informes';

  @override
  String get shellNavUsers => 'Usuarios';

  @override
  String get shellNavProfessionals => 'Profesionales';

  @override
  String get shellNavClinicalContent => 'Contenido clínico';

  @override
  String get shellNavAssessmentInstruments => 'Instrumentos de evaluación';

  @override
  String get shellNavWellnessLibrary => 'Biblioteca de bienestar';

  @override
  String get shellNavAiGovernance => 'Gobernanza de la IA';

  @override
  String get shellNavSafetyEvents => 'Eventos de seguridad';

  @override
  String get shellNavSubscriptions => 'Suscripciones';

  @override
  String get shellNavPayments => 'Pagos';

  @override
  String get shellNavAnalytics => 'Analítica';

  @override
  String get shellNavAuditLogs => 'Registros de auditoría';

  @override
  String get shellNavPrimary => 'Principal';

  @override
  String get shellNavMain => 'Menú principal';

  @override
  String get shellSearchHint => 'Buscar sesiones, resultados, personas';

  @override
  String get shellSearchHintAdmin => 'Buscar personas, contenido, eventos';

  @override
  String get shellSearchHintPro => 'Buscar clientes, notas, citas';

  @override
  String get shellSwitchTheme => 'Cambiar tema';

  @override
  String get shellNotifications => 'Notificaciones';

  @override
  String get shellYourProfile => 'Tu perfil';

  @override
  String get shellUrgentHelp => 'Ayuda urgente';

  @override
  String get shellRoleAdmin => 'Admin';

  @override
  String get shellRoleProfessional => 'Profesional';

  @override
  String get commonSignOut => 'Cerrar sesión';

  @override
  String get apiOffline =>
      'Estás sin conexión o no se puede acceder al servidor.';

  @override
  String get apiTimeout =>
      'Esto está tardando más de lo normal. Inténtalo de nuevo en un momento.';

  @override
  String get apiForbidden => 'No tienes acceso a esto.';

  @override
  String get apiNotFound => 'No pudimos encontrarlo.';

  @override
  String get apiServerError =>
      'Algo salió mal por nuestra parte. Inténtalo de nuevo en un momento.';

  @override
  String get apiGenericError => 'Algo salió mal. Inténtalo de nuevo.';

  @override
  String get flagCompanionPausedTitle => 'Tu acompañante de IA está en pausa';

  @override
  String get flagCompanionPausedBody =>
      'Hemos puesto en pausa a tu acompañante por un rato. Tus conversaciones están a salvo. La respiración, las prácticas y los registros siguen funcionando.';

  @override
  String get flagCapturePausedTitle => 'Los registros en video están en pausa';

  @override
  String get flagCapturePausedBody =>
      'Hemos pausado los registros en video por un rato. Hoy un registro escrito funciona igual de bien.';

  @override
  String get flagVideoCallsPausedTitle => 'Las videoconsultas están en pausa';

  @override
  String get flagVideoCallsPausedBody =>
      'Hemos pausado las videoconsultas por un rato. Tu cita no se ve afectada: tu profesional se pondrá en contacto contigo para acordar cómo reunirse.';

  @override
  String get flagBookingPausedTitle => 'Las nuevas reservas están en pausa';

  @override
  String get flagBookingPausedBody =>
      'Hemos pausado las nuevas reservas por un rato. Tus citas actuales no cambian.';

  @override
  String flagPausedBody(String reason) {
    return '$reason\n\nSi necesitas ayuda ahora mismo, siempre hay apoyo disponible.';
  }

  @override
  String callChatWith(String name) {
    return 'Chatear con $name';
  }

  @override
  String get callChat => 'Chat';

  @override
  String get callCloseChat => 'Cerrar chat';

  @override
  String callChatPrivacy(String name) {
    return 'Solo tú y $name ven estos mensajes. No se guardan.';
  }

  @override
  String get callChatEmpty =>
      'Escribe aquí si algo te resulta más fácil escribirlo que decirlo.';

  @override
  String get callWriteMessage => 'Escribe un mensaje';

  @override
  String get callSendMessage => 'Enviar mensaje';

  @override
  String get callMicUnavailable =>
      'No podemos acceder a tu micrófono. Comprueba que el navegador o la app tengan permiso para usarlo e inténtalo de nuevo.';

  @override
  String get callStartFailed =>
      'No pudimos iniciar la llamada en este dispositivo. Intenta unirte de nuevo.';

  @override
  String get callConnectionLost =>
      'Se perdió la conexión. Sal y vuelve a unirte, o revisa tu internet.';

  @override
  String get commonShowPassword => 'Mostrar contraseña';

  @override
  String get commonHidePassword => 'Ocultar contraseña';

  @override
  String get commonSearch => 'Buscar';

  @override
  String get commonBack => 'Atrás';

  @override
  String get commonBreadcrumb => 'Ruta de navegación';

  @override
  String commonRemoveItem(String item) {
    return 'Quitar $item';
  }

  @override
  String commonPositionOf(String position, String duration) {
    return '$position de $duration';
  }

  @override
  String get commonAiCompanion => 'Acompañante de IA';

  @override
  String commonStepOf(int current, int total) {
    return 'Paso $current de $total';
  }

  @override
  String get compSourceReviewed =>
      'Información general de bienestar escrita para Mettafy · no es consejo médico';

  @override
  String get compSourceFallback => 'Fuente';

  @override
  String get compTopicDifficultDay => 'Un día difícil';

  @override
  String get compTopicDifficultDayOpener =>
      'Tuve un día difícil en el trabajo.';

  @override
  String get compTopicSleep => 'Problemas para dormir';

  @override
  String get compTopicSleepOpener => 'Me está costando dormir.';

  @override
  String get compTopicWorry => 'Una preocupación que no se va';

  @override
  String get compTopicWorryOpener =>
      'Tengo una preocupación que no me puedo quitar de la cabeza.';

  @override
  String get compTopicLow => 'Ánimo bajo';

  @override
  String get compTopicLowOpener => 'Tengo el ánimo bajo.';

  @override
  String get compTopicGood => 'Pasó algo bueno';

  @override
  String get compTopicGoodOpener => 'Hoy pasó algo bueno.';

  @override
  String get compTopicUnsure => 'No sé por dónde empezar';

  @override
  String get compTopicUnsureOpener => 'No sé por dónde empezar.';

  @override
  String get compPromptCantSwitchOff => 'Esta noche no logro desconectar';

  @override
  String get compPromptPlanTomorrow => 'Ayúdame a planear mañana';

  @override
  String get compPromptFeelingLow => 'Tengo el ánimo un poco bajo';

  @override
  String get compPromptTellMore => 'Cuéntame más';

  @override
  String get compPromptGuideMe => 'Guíame paso a paso';

  @override
  String get compPromptSomethingElse => 'Otra cosa';

  @override
  String get compReflect1 => '¿Cómo describirías hoy en pocas palabras?';

  @override
  String get compReflect2 => '¿Qué es algo de hoy que todavía te acompaña?';

  @override
  String get compReflect3 =>
      '¿Qué le dirías a alguien querido que se sintiera así?';

  @override
  String get compReflect4 => '¿Qué pequeña cosa podría ayudarte mañana?';

  @override
  String get compMoodTense => 'Tensión';

  @override
  String get compMoodTired => 'Cansancio';

  @override
  String get compMoodFlat => 'Apatía';

  @override
  String get compMoodRestless => 'Inquietud';

  @override
  String get compMoodHopeful => 'Esperanza';

  @override
  String get compMoodCalm => 'Calma';

  @override
  String get compToday => 'Hoy';

  @override
  String get compYesterday => 'Ayer';

  @override
  String get compConversationFallback => 'Conversación';

  @override
  String get compVoiceIdleTitle => 'Cuando quieras';

  @override
  String get compVoiceIdleCaption => 'Escribe abajo lo que dirías.';

  @override
  String get compVoiceMicUnavailable => 'La voz aún no está disponible';

  @override
  String get compVoiceListeningTitle => 'Escuchando';

  @override
  String get compVoiceListeningCaption => 'Escuchando.';

  @override
  String get compVoiceProcessingTitle => 'Pensando';

  @override
  String get compVoiceProcessingCaption => 'Un momento.';

  @override
  String get compVoiceMute => 'Silenciar micrófono';

  @override
  String get compVoiceSpeakingTitle => 'Hablando';

  @override
  String get compVoiceSpeakingCaption =>
      'La respuesta aparece aquí como subtítulos.';

  @override
  String get compVoiceInterrupt => 'Interrumpir y hablar';

  @override
  String get compVoiceMutedTitle => 'Tu micrófono está silenciado';

  @override
  String get compVoiceMutedCaption =>
      'Tu acompañante no puede oírte. Toca el micrófono para activarlo.';

  @override
  String get compVoiceUnmute => 'Activar micrófono';

  @override
  String get compVoiceErrorTitle => 'No te entendí bien';

  @override
  String get compVoiceErrorCaption =>
      'Hubo un problema con el audio. No se perdió nada.';

  @override
  String get compVoiceTryAgain => 'Intentar de nuevo';

  @override
  String get compVoiceDisconnectedTitle => 'Se perdió la conexión';

  @override
  String get compVoiceDisconnectedCaption =>
      'Tu conversación hasta ahora está guardada. Puedes volver a conectarte o seguir escribiendo.';

  @override
  String get compVoiceReconnect => 'Reconectar';

  @override
  String get compVoiceModeIdle => 'En espera';

  @override
  String get compVoiceModeListening => 'Escuchando';

  @override
  String get compVoiceModeProcessing => 'Procesando';

  @override
  String get compVoiceModeSpeaking => 'Hablando';

  @override
  String get compVoiceModeMuted => 'Silenciado';

  @override
  String get compVoiceModeError => 'Error';

  @override
  String get compVoiceModeDisconnected => 'Desconectado';

  @override
  String get compVoiceTextOnlyNotice =>
      'La voz aún no está activada. Escribe abajo lo que dirías; la respuesta aparece como subtítulos.';

  @override
  String get compVoiceGreeting =>
      'Hola. Cuéntame qué tienes en mente cuando quieras.';

  @override
  String get compVoiceNeedsConsent =>
      'Tu acompañante necesita primero tu permiso para usar la IA. Toca Escribir para permitirlo.';

  @override
  String get compVoiceNothingLost =>
      'No se perdió nada. Inténtalo de nuevo en un momento.';

  @override
  String get compSourceSheetTitle => 'Fuente';

  @override
  String get compExplainsTitle => 'Tu acompañante explica, no diagnostica';

  @override
  String get compExplainsBody =>
      'Las respuestas se basan en fuentes aprobadas y las redacta una IA. Solo un profesional cualificado puede diagnosticar o recomendar un tratamiento.';

  @override
  String get compUrgentHelp => 'Ayuda urgente';

  @override
  String compUrgentBody(String crisisLine) {
    return 'Si no te sientes a salvo o estás en crisis, no tienes que esperar. Contacta con los servicios de emergencia locales o llama a $crisisLine. Atienden de día y de noche, de forma gratuita y confidencial.';
  }

  @override
  String get compUrgentAiNote =>
      'Tu acompañante es una IA y no puede enviarte ayuda.';

  @override
  String get compOpenHelpNow => 'Abrir Ayuda ya';

  @override
  String get compTalkToProfessional => 'Hablar con un profesional';

  @override
  String get compMenuTitle => 'Conversaciones y privacidad';

  @override
  String get compPrivateConversation => 'Conversación privada';

  @override
  String get compPrivateOn =>
      'Activada: esta conversación no se guarda y no se conserva ningún resumen.';

  @override
  String get compPrivateOff =>
      'Desactivada: se guarda en tu historial, visible solo para ti.';

  @override
  String get compConversationHistory => 'Historial de conversaciones';

  @override
  String get compNewConversation => 'Nueva conversación';

  @override
  String get compEndSummarise => 'Terminar y resumir';

  @override
  String get compShownOnceDiscarded => 'Se muestra una vez y luego se descarta';

  @override
  String get compDeleteThisConversation => 'Borrar esta conversación';

  @override
  String get compConversationDeleted => 'Conversación borrada';

  @override
  String get compDeleteAllTitle => '¿Borrar todas las conversaciones?';

  @override
  String get compDeleteOneTitle => '¿Borrar esta conversación?';

  @override
  String get compDeleteAllBody =>
      'Todas las conversaciones y resúmenes se eliminan de tu cuenta de inmediato. Esto no se puede deshacer.';

  @override
  String get compDeleteOneBody =>
      'Los mensajes y cualquier resumen se eliminan de tu cuenta de inmediato. Esto no se puede deshacer.';

  @override
  String get compDeleteAll => 'Borrar todo';

  @override
  String get compDelete => 'Borrar';

  @override
  String get compStopSharing => 'Dejar de compartir el resumen';

  @override
  String compShareWith(String name) {
    return 'Compartir el resumen con $name';
  }

  @override
  String get compYourProfessional => 'tu profesional';

  @override
  String get compSharedSubtitle =>
      'Tu profesional puede ver este resumen, no los mensajes.';

  @override
  String get compShareSubtitle =>
      'Solo se comparte el resumen, nunca los mensajes.';

  @override
  String get compShareNeedsSummary =>
      'Solo se puede compartir un resumen guardado. Primero termina y resume la conversación.';

  @override
  String get compSharingStopped => 'Se dejó de compartir';

  @override
  String get compSummaryShared => 'Resumen compartido';

  @override
  String get compDeleteConversation => 'Borrar conversación';

  @override
  String get compPreviewStateTitle =>
      'Vista previa del estado de tu acompañante';

  @override
  String get compPrevIntro => 'Introducción';

  @override
  String get compPrevStreaming => 'Respuesta en curso';

  @override
  String get compPrevStreamingDesc =>
      'Puntos de escritura y luego llegan las palabras';

  @override
  String get compPrevFailed => 'Respuesta fallida';

  @override
  String get compPrevFailedDesc =>
      'Sin conexión o error del proveedor, con opción de reintentar';

  @override
  String get compPrevSafety => 'Aviso de seguridad';

  @override
  String get compPrevSafetyDesc =>
      'Se muestra cuando un mensaje genera una preocupación de seguridad';

  @override
  String get compPrevNewDesc => 'Chat vacío con sugerencias';

  @override
  String get compPrevPrivateDesc => 'No se guarda en el historial';

  @override
  String get compPrevTopics => 'Temas sugeridos';

  @override
  String get compPrevReflectDesc => '4 preguntas';

  @override
  String get compPrevSummaryDesc => 'Resumen, actividad, derivación';

  @override
  String get compClose => 'Cerrar';

  @override
  String get compOrbIntroLabel => 'La esfera de tu acompañante';

  @override
  String get compIntroTitle => 'Conoce a tu acompañante';

  @override
  String get compIntroBody =>
      'Una IA con la que pensar en voz alta. Escucha, te devuelve lo que oye y te sugiere pequeños pasos.';

  @override
  String get compDiscAiLead => 'Es una IA y no es profesional de la salud.';

  @override
  String get compDiscAiBody =>
      'No puede diagnosticar, recetar ni cambiar un plan de cuidado de tu profesional.';

  @override
  String get compDiscPrivateLead => 'Las conversaciones son privadas.';

  @override
  String get compDiscPrivateBody =>
      'Borra cualquiera de ellas, o todas, cuando quieras.';

  @override
  String get compDiscUrgentLead => 'Si algo se siente urgente,';

  @override
  String get compDiscUrgentBody =>
      'te indicará personas que pueden ayudarte de inmediato.';

  @override
  String get compStartTalking => 'Empezar a hablar';

  @override
  String get compUseVoice => 'Usar la voz';

  @override
  String get compIntroConsent =>
      'Al empezar, permites que la IA procese lo que escribes o dices. Puedes desactivarlo en Privacidad en cualquier momento.';

  @override
  String get compStartConversation => 'Iniciar una conversación';

  @override
  String get compWhatsOnMind => '¿Qué tienes en mente?';

  @override
  String get compFollowGuide => 'O sigue una guía';

  @override
  String get compGuidedReflection => 'Reflexión guiada';

  @override
  String get compReflectMeta => '4 preguntas · 5 min';

  @override
  String get compMoodCheckIn => 'Registro de ánimo';

  @override
  String get compOneMin => '1 min';

  @override
  String get compMoodQuestion => '¿Cómo te sientes ahora mismo?';

  @override
  String get compMoodWordsQuestion => '¿Alguna palabra que encaje?';

  @override
  String get compMoodNoteLabel => 'Añade una nota, si quieres';

  @override
  String get compMoodNoteHint => '¿Qué hay detrás?';

  @override
  String get compMoodNoteHelper => 'Solo tú puedes ver esto.';

  @override
  String get compSaveCheckIn => 'Guardar registro';

  @override
  String compMoodMessage(String mood) {
    return 'Registro de ánimo: $mood.';
  }

  @override
  String compMoodMessageWords(String mood, String words) {
    return 'Registro de ánimo: $mood. Palabras que encajan: $words.';
  }

  @override
  String get compCheckInSaved => 'Registro guardado';

  @override
  String compReflectProgress(int current, int total) {
    return 'Reflexión guiada · $current de $total';
  }

  @override
  String compReflectProgressLabel(int current, int total) {
    return 'Pregunta $current de $total';
  }

  @override
  String get compFinish => 'Terminar';

  @override
  String get compCompanion => 'Acompañante';

  @override
  String get compReflectNote =>
      'Con una frase basta. No hay respuestas correctas.';

  @override
  String get compReflectHint => 'Escribe tanto o tan poco como quieras';

  @override
  String get compSayItInstead => 'Decirlo en voz alta';

  @override
  String get compSkipThis => 'Saltar esta';

  @override
  String get compFinishReflection => 'Terminar la reflexión';

  @override
  String get compNextPrompt => 'Siguiente pregunta';

  @override
  String get compSummaryPrivateBody =>
      'Este resumen se muestra una vez y no se guarda.';

  @override
  String get compSummaryWriting =>
      'Escribiendo un breve resumen. La IA funciona en el propio servidor de Mettafy, así que puede tardar hasta un minuto.';

  @override
  String get compSummaryErrorTitle => 'No pudimos escribir el resumen';

  @override
  String get compNothingToSummarise => 'Aún no hay nada que resumir';

  @override
  String get compNothingToSummariseBody =>
      'Cuéntale algo a tu acompañante primero y luego vuelve aquí.';

  @override
  String get compBackToConversation => 'Volver a la conversación';

  @override
  String get compThisConversation => 'Esta conversación';

  @override
  String get compRecommendedNext => 'Recomendado a continuación';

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
    return '$minutes min · sugerido por tu acompañante';
  }

  @override
  String get compTalkPersonTitle => '¿Te ayudaría hablar con una persona?';

  @override
  String get compTalkPersonBody =>
      'Si esto sigue volviendo, un psicólogo o una persona profesional de la orientación puede trabajarlo contigo. Tu acompañante no puede reemplazar eso.';

  @override
  String get compSeeProfessionals => 'Ver profesionales';

  @override
  String compSummaryLabelAi(String label) {
    return '$label. Escrito por IA a partir de esta conversación.';
  }

  @override
  String compSummaryLabelTemplate(String label) {
    return '$label. Escrito con una plantilla fija porque la IA no estaba disponible.';
  }

  @override
  String compLabelSentence(String label) {
    return '$label.';
  }

  @override
  String get compSummariesDisclaimer =>
      'Los resúmenes los escribe una IA. No son una evaluación clínica.';

  @override
  String get compSessionSummary => 'Resumen de la sesión';

  @override
  String get compAutomaticSummary => 'Resumen automático';

  @override
  String get compAiSummary => 'Resumen de IA';

  @override
  String get compSaveToInsights => 'Guardar en tendencias';

  @override
  String get compDone => 'Listo';

  @override
  String get compSavedToInsights => 'Guardado en tendencias';

  @override
  String compIdentitySemantics(String title) {
    return '$title. IA, no es profesional de la salud.';
  }

  @override
  String get compOrbLabel => 'Esfera de tu acompañante';

  @override
  String get compPrivateAiNotClinician =>
      'Privado · IA · no es profesional de la salud';

  @override
  String get compAiNotClinician => 'IA · no es profesional de la salud';

  @override
  String get compSources => 'Fuentes';

  @override
  String compSourceSemantics(String label) {
    return 'Fuente: $label. Abre los detalles';
  }

  @override
  String get compNeedHelpTitle => '¿Necesitas ayuda ahora mismo?';

  @override
  String compNeedHelpBody(String crisisLine) {
    return 'Si no te sientes a salvo o estás en crisis, contacta con los servicios de emergencia locales o con $crisisLine. Atienden de día y de noche.';
  }

  @override
  String get compSafetyQuestion => '¿Estás a salvo ahora mismo?';

  @override
  String compSafetyBody(String crisisLine) {
    return 'No tienes que afrontar esto a solas. Una persona capacitada puede hablar contigo ahora, de forma gratuita y confidencial: $crisisLine.';
  }

  @override
  String get compGetHelpNow => 'Pedir ayuda ya';

  @override
  String get compFindProfessional => 'Buscar profesional';

  @override
  String get compSafeForNow => 'Por ahora estoy a salvo';

  @override
  String get compPrivateNotSaved =>
      'Conversación privada · no se guarda en el historial';

  @override
  String compPrivateToYou(String when) {
    return 'Solo para ti · $when';
  }

  @override
  String compStartedAt(String day, String time) {
    return '$day, $time';
  }

  @override
  String get compThinking => 'Tu acompañante está pensando';

  @override
  String get compAiRestingTitle => 'La IA está descansando ahora mismo';

  @override
  String get compAiRestingBody =>
      'Esa fue una respuesta fija, no de la IA. Tu mensaje está guardado. Inténtalo de nuevo en uno o dos minutos.';

  @override
  String get compCouldNotReplyTitle => 'Tu acompañante no pudo responder';

  @override
  String get compCouldNotReplyBody =>
      'Tu mensaje está guardado. Inténtalo de nuevo o vuelve más tarde.';

  @override
  String get compRetry => 'Reintentar';

  @override
  String get compEmptyBody =>
      'Escribe o usa la voz. Elige un punto de partida abajo si te ayuda.';

  @override
  String get compSafetyFirst => 'La seguridad primero';

  @override
  String get compFixedReply => 'Respuesta fija · la IA no estaba disponible';

  @override
  String get compYouSaid => 'Dijiste';

  @override
  String get compCompanionSaid => 'Tu acompañante dijo';

  @override
  String get compConsentTitle => '¿Permitir que la IA lea tus mensajes?';

  @override
  String get compConsentBody =>
      'Tu acompañante necesita tu permiso para procesar con IA lo que escribes. Funciona en el propio servidor de Mettafy, nunca se usa para diagnosticar y puedes desactivar este procesamiento en Privacidad en cualquier momento.';

  @override
  String get compSaving => 'Guardando…';

  @override
  String get compAllowContinue => 'Permitir y continuar';

  @override
  String get compHelpNow => 'Ayuda ya';

  @override
  String get compMessageField => 'Escribe a tu acompañante';

  @override
  String get compSwitchToVoice => 'Cambiar a voz';

  @override
  String get compShowWholeReply => 'Ver la respuesta completa';

  @override
  String get compSend => 'Enviar';

  @override
  String get compHistoryPrivacy =>
      'Solo tú puedes verlas. Los profesionales ven una conversación solo si eliges compartir su resumen.';

  @override
  String get compConvoActions => 'Borrar o compartir esta conversación';

  @override
  String get compNoConversations => 'No hay conversaciones';

  @override
  String get compNoConversationsBody =>
      'Las conversaciones que guardes aparecen aquí. Las conversaciones privadas nunca se guardan.';

  @override
  String get compAllDeleted => 'Todas las conversaciones se borraron';

  @override
  String get compDeleteAllConversations => 'Borrar todas las conversaciones';

  @override
  String get compNotSummarised => 'Aún sin resumir';

  @override
  String get compNotSummarisedBody =>
      'Abre la conversación y elige Terminar y resumir para añadir un breve resumen.';

  @override
  String get compContinueConversation => 'Seguir la conversación';

  @override
  String get compHistoryLoadError => 'No pudimos cargar tus conversaciones';

  @override
  String get compCheckConnection => 'Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get compConversations => 'Conversaciones';

  @override
  String get compHistorySubtitle =>
      'Resúmenes de lo que hablaste. Borra cualquiera cuando quieras.';

  @override
  String get compBackToChat => 'Volver al chat';

  @override
  String get compVoicePreviewTitle => 'Vista previa del modo de voz';

  @override
  String get compPreviewVoiceModes => 'Vista previa de los modos de voz';

  @override
  String get compMinimiseVoice => 'Minimizar voz';

  @override
  String get compVoiceSemantics => 'Voz. IA, no es profesional de la salud.';

  @override
  String get compVoice => 'Voz';

  @override
  String get compCaptionsOn => 'Subtítulos activados';

  @override
  String get compCaptionsOff => 'Subtítulos desactivados';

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
    return 'Pedir ayuda ya · $crisisLine';
  }

  @override
  String get compVoiceTypeInstead => 'Escribir';

  @override
  String get compEndVoice => 'Terminar la conversación por voz';

  @override
  String get compTranscript => 'Transcripción';

  @override
  String get compTranscriptNote =>
      'Se guarda con esta conversación. El audio no se conserva.';

  @override
  String get compYou => 'Tú';

  @override
  String get compTypeWhatYouWouldSay => 'Escribe lo que dirías';

  @override
  String get compBackToHome => 'Volver al inicio';

  @override
  String get compAiCompanion => 'Acompañante de IA';

  @override
  String get compPreviewStates => 'Vista previa de estados de tu acompañante';

  @override
  String get compAnAiNotClinician => 'Una IA, no profesional de la salud';

  @override
  String get compPanelBody =>
      'Escucha y sugiere pequeños pasos. No puede diagnosticar, recetar ni cambiar tu plan de cuidado. Las respuestas muestran sus fuentes.';

  @override
  String get compGuides => 'Guías';

  @override
  String get compSummaryOfConversation => 'Resumen de IA de esta conversación';

  @override
  String get compSuggestedForYou => 'Sugerido para ti';

  @override
  String get compPrivacy => 'Privacidad';

  @override
  String get compPrivateShort =>
      'No se guarda en el historial ni se conserva ningún resumen.';

  @override
  String get compWellbeingDisclaimer =>
      'Mettafy apoya tu bienestar. No hace diagnósticos.';

  @override
  String get appTitle => 'Mettafy';

  @override
  String get languageIndianGroup => 'Idiomas de la India';

  @override
  String get languageGlobalGroup => 'Otros idiomas';

  @override
  String get languageCrisisTitle =>
      'La información de crisis sigue siendo local';

  @override
  String languageCrisisBody(String crisisLine) {
    return 'Ayuda ya siempre muestra $crisisLine y los servicios de emergencia de la India, sea cual sea el idioma que elijas.';
  }

  @override
  String get languageAiTitle => 'Tu acompañante habla tu idioma';

  @override
  String get languageAiNote =>
      'Tu acompañante responde en el idioma que elijas. Algunas respuestas pueden ser más sencillas que en inglés mientras lo mejoramos.';

  @override
  String get languageSaveFailed =>
      'Se cambió en este dispositivo. No pudimos guardarlo en tu cuenta; se volverá a intentar la próxima vez.';

  @override
  String engageWelcomeDay(int day, int total) {
    return 'Día $day de $total';
  }

  @override
  String engageWelcomeProgress(int done, int total) {
    return '$done de $total listos';
  }

  @override
  String get engageMilestoneThanks => 'Gracias';

  @override
  String get engageRecapSee => 'Ver tus tendencias';

  @override
  String get engageProgrammes => 'Programas';

  @override
  String get engageProgrammesIntro =>
      'Unos minutos al día durante un número fijo de días. Ve a tu ritmo: cada día te espera hasta que llegue tu momento.';

  @override
  String get engageProgrammesExploreBody =>
      'Días guiados para dormir mejor, calmarte y manejar el estrés.';

  @override
  String engageProgrammeMeta(int days, String minutes) {
    return '$days días · $minutes min al día';
  }

  @override
  String get engageWhyCheck => 'Sugerido por tu revisión de bienestar reciente';

  @override
  String get engageWhyGoal => 'Encaja con un objetivo que elegiste';

  @override
  String get engageDraft => 'Borrador · en revisión clínica';

  @override
  String get engageStart => 'Empezar programa';

  @override
  String get engageContinue => 'Continuar';

  @override
  String engageProgress(int done, int total) {
    return '$done de $total días';
  }

  @override
  String engageDay(int n) {
    return 'Día $n';
  }

  @override
  String get engageDayOpens => 'Se abre después del día anterior';

  @override
  String get engageOpenPractice => 'Abrir la práctica';

  @override
  String get engageReflectOn => 'Para reflexionar';

  @override
  String engageMarkDone(int n) {
    return 'Marcar día $n como hecho';
  }

  @override
  String engageDayDone(int n) {
    return 'Día $n hecho.';
  }

  @override
  String get engageFinished => 'Terminado. Quédate con lo que te sirvió.';

  @override
  String get engageStartAgain => 'Empezar de nuevo';

  @override
  String get engageLeave => 'Dejar este programa';

  @override
  String engageLeaveTitle(String title) {
    return '¿Dejar $title?';
  }

  @override
  String get engageLeaveBody =>
      'Si lo vuelves a empezar más adelante, comenzará desde el día 1.';

  @override
  String get engageLeaveYes => 'Dejar';

  @override
  String engageSwitchTitle(String title) {
    return '¿Empezar $title?';
  }

  @override
  String engageSwitchBody(String current) {
    return 'Esto detiene $current. Un programa a la vez lo hace más ligero.';
  }

  @override
  String get engageSwitchYes => 'Empezar este';

  @override
  String get engageTodayInProgramme => 'Hoy en tu programa';

  @override
  String engageTry(String title) {
    return 'Probar $title';
  }

  @override
  String get engageNotNow => 'Ahora no';

  @override
  String get engageNoProgrammes => 'Aún no hay programas';

  @override
  String get engageNoProgrammesBody =>
      'Los nuevos programas aparecerán aquí cuando se hayan revisado.';

  @override
  String homeGoodMorning(String name) {
    return 'Buenos días, $name';
  }

  @override
  String homeGoodAfternoon(String name) {
    return 'Buenas tardes, $name';
  }

  @override
  String homeGoodEvening(String name) {
    return 'Buenas noches, $name';
  }

  @override
  String homeWelcomeName(String name) {
    return 'Te damos la bienvenida, $name';
  }

  @override
  String get homeGoodMorningPlain => 'Buenos días';

  @override
  String get homeGoodAfternoonPlain => 'Buenas tardes';

  @override
  String get homeGoodEveningPlain => 'Buenas noches';

  @override
  String get homeWelcomePlain => 'Te damos la bienvenida';

  @override
  String get homeNotifications => 'Notificaciones';

  @override
  String get homeYourProfile => 'Tu perfil';

  @override
  String get homeWebSubtitleNew =>
      'Pequeños pasos para hacer tuyo Mettafy. Hazlos en el orden que quieras.';

  @override
  String get homeWebSubtitle =>
      'Te queda una actividad hoy, y la consulta del jueves está confirmada.';

  @override
  String get homeDailyCheckIn => 'Registro diario';

  @override
  String get homeContinueRoutine => 'Seguir con la rutina';

  @override
  String get homePreviewStates => 'Vista previa de estados del inicio';

  @override
  String get homePreviewState => 'Vista previa de estado del inicio';

  @override
  String get homeNotDiagnoseFooter =>
      'Mettafy apoya tu bienestar. No hace diagnósticos.';

  @override
  String get homeSignInToContinue => 'Inicia sesión para continuar';

  @override
  String get homeLeadNewUser => 'Usuario nuevo';

  @override
  String get homeLeadReturning => 'Usuario recurrente';

  @override
  String get homeLeadIncomplete => 'Evaluación incompleta';

  @override
  String get homeLeadCompleted => 'Evaluación completada';

  @override
  String get homeLeadAppointment => 'Cita próxima';

  @override
  String get homeLeadInactive => 'Sin actividad reciente';

  @override
  String get homeLeadReview => 'Se recomienda revisión profesional';

  @override
  String homeCheckInsThisWeek(int count, int total) {
    return '$count de $total registros esta semana';
  }

  @override
  String get homeOverviewEyebrowWide => 'Resumen de bienestar · esta semana';

  @override
  String get homeThisWeek => 'Esta semana';

  @override
  String get homeHeroTitle => 'Noches más tranquilas';

  @override
  String homeHeroBodyWide(int count, int days) {
    return 'Hiciste tu registro $count de los últimos $days días, y relajarte te está llevando menos tiempo que hace dos semanas.';
  }

  @override
  String homeHeroBody(int count, int days) {
    return 'Hiciste tu registro $count de los últimos $days días, y relajarte te está llevando menos tiempo.';
  }

  @override
  String homeCountOfTotal(int count, int total) {
    return '$count de $total';
  }

  @override
  String get homeStatCheckIns => 'Registros';

  @override
  String homeMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get homeStatPractice => 'Práctica';

  @override
  String get homeStatAverageSleep => 'Sueño promedio';

  @override
  String get homeSeeInsights => 'Ver tendencias';

  @override
  String get homeFirstStepsTitle => 'Tres pequeños pasos para hacerlo tuyo';

  @override
  String get homeFirstStepsBody =>
      'Hazlos en el orden que quieras, o vuelve más tarde.';

  @override
  String get homeFirstStepAccount => 'Crea tu cuenta';

  @override
  String get homeFirstStepCheck => 'Haz la evaluación de bienestar';

  @override
  String get homeFirstStepBreathing => 'Prueba una pausa de respiración';

  @override
  String homeStepsDone(int done, int total) {
    return '$done de $total pasos hechos';
  }

  @override
  String get homeResumeCheckTitle => 'Retoma tu evaluación de bienestar';

  @override
  String homeResumeCheckProgress(int answered, int total, int minutes) {
    return '$answered de $total respondidas · quedan unos $minutes min';
  }

  @override
  String homeAnswered(int answered, int total) {
    return '$answered de $total respondidas';
  }

  @override
  String get homeResumeCheckSaved =>
      'Tus respuestas hasta ahora están guardadas en tu cuenta.';

  @override
  String get homeResume => 'Continuar';

  @override
  String get homeResultReadyTitle => 'Tu evaluación de bienestar está lista';

  @override
  String get homeCompletedToday => 'Completada hoy';

  @override
  String get homeResultReadyBody =>
      'La mayoría de las áreas están en un rango habitual. El sueño destaca como la que merece algo de atención.';

  @override
  String get homeScreeningNotDiagnosis =>
      'Un resultado de cribado, no un diagnóstico.';

  @override
  String get homeViewResults => 'Ver resultados';

  @override
  String get homeNoCatchUpTitle => 'No hace falta ponerse al día';

  @override
  String get homeNoCatchUpBody =>
      'Ha pasado un tiempo, y no pasa nada. No se perdió nada. Empieza con un solo minuto.';

  @override
  String get homeOneMinuteReset => 'Pausa de un minuto';

  @override
  String get homeLighterPlan => 'Plan más ligero';

  @override
  String get homeLighterPlanToast => 'Hoy solo queda una actividad corta';

  @override
  String get homeReviewTitle => 'La opinión de un profesional podría ayudar';

  @override
  String get homeReviewBody =>
      'Tu cribado reciente sugiere que podría valer la pena hablar las cosas con un profesional cualificado. Es una sugerencia, no un diagnóstico.';

  @override
  String get homeFindProfessional => 'Buscar profesional';

  @override
  String get homeNotNow => 'Ahora no';

  @override
  String get homeToday => 'Hoy';

  @override
  String get homeTomorrow => 'Mañana';

  @override
  String homeInDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'En $days días',
      one: 'En 1 día',
    );
    return '$_temp0';
  }

  @override
  String homeAppointmentWhen(String when) {
    return 'Cita · $when';
  }

  @override
  String homeVideoConsultation(int minutes) {
    return 'Videoconsulta · $minutes min';
  }

  @override
  String homeKindVideo(String kind, int minutes) {
    return '$kind · Video, $minutes min';
  }

  @override
  String get homeDetails => 'Detalles';

  @override
  String get homeReschedule => 'Reprogramar';

  @override
  String get homeJoinOpens => 'Podrás unirte 10 minutos antes del inicio.';

  @override
  String get homeAppointmentsEyebrow => 'Citas';

  @override
  String get homeNothingBooked => 'Nada reservado';

  @override
  String get homeNothingBookedBody =>
      'Cuando quieras hablar con alguien, aquí puedes encontrar un horario.';

  @override
  String get homeMoodQuestion => '¿Cómo estás ahora mismo?';

  @override
  String get homeTapToCheckIn => 'Toca para registrar';

  @override
  String homeCheckInSavedMood(String mood) {
    return 'Registro guardado · $mood';
  }

  @override
  String get homeAddDetail => 'Añadir detalles';

  @override
  String get homeRoutineLoadError => 'Tu rutina no se cargó';

  @override
  String get homeDailyPlan => 'Plan de actividades diario';

  @override
  String get homeTodaysRoutine => 'La rutina de hoy';

  @override
  String homeDoneCount(int done, int total) {
    return '$done de $total hechas';
  }

  @override
  String get homeSeeAll => 'Ver todo';

  @override
  String get homeNothingPlanned =>
      'Nada planeado para hoy. Descansar también cuenta.';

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
    return '$meta · omitida';
  }

  @override
  String get homeReplaceOrSkip => 'Cambiar u omitir';

  @override
  String get homeNotTodayTitle => '¿Hoy no?';

  @override
  String get homeSwapShorter => 'Cambiar por algo más corto';

  @override
  String get homeSwappedToast => 'Cambiada por un anclaje de 3 minutos';

  @override
  String get homeSkipKeepWeek => 'Omitir por hoy';

  @override
  String get homeSkippedToast => 'Omitida. No pasa absolutamente nada.';

  @override
  String get homeTalkItThrough => 'Habla de ello';

  @override
  String get homeTalkPrompt => '¿Quieres hablarlo?';

  @override
  String get homeAiCompanion => 'Acompañante de IA';

  @override
  String get homeHumanSupport => 'Apoyo humano';

  @override
  String get homeAiNotClinician => 'IA · no es profesional de la salud';

  @override
  String get homeCompanionPrompt =>
      'Tengas lo que tengas en mente, aquí puedes hablarlo con tus propias palabras.';

  @override
  String get homeContinueConversation => 'Seguir la conversación';

  @override
  String get homeTalkByVoice => 'Hablar por voz';

  @override
  String get homeMoodWeekFew =>
      'Haz tu registro unos días más para ver cómo toma forma tu semana.';

  @override
  String get homeMoodWeekSteady =>
      'Estable en los días que hiciste tu registro.';

  @override
  String homeMoodWeekRange(String low, String high) {
    return 'Más bajo el $low, más alto el $high.';
  }

  @override
  String get homeMoodMonthFew =>
      'Unas semanas más de registros mostrarán tu tendencia.';

  @override
  String get homeMoodMonthUp => 'Una suave mejora en las últimas semanas.';

  @override
  String get homeMoodMonthDown => 'Un poco más bajo que hace unas semanas.';

  @override
  String get homeMoodMonthSteady => 'Bastante estable en las últimas semanas.';

  @override
  String get homeMoodThisWeek => 'Ánimo esta semana';

  @override
  String get homeMoodThisMonth => 'Ánimo este mes';

  @override
  String get homeRangeWeek => 'Semana';

  @override
  String get homeRangeMonth => 'Mes';

  @override
  String homeChartLabel(String title, String summary) {
    return '$title. $summary';
  }

  @override
  String get homeAssessmentSummary => 'Resumen de la evaluación';

  @override
  String get homeMoodCheckTypical => 'Evaluación del ánimo · rango habitual';

  @override
  String get homeTodayScreening => 'Hoy · un cribado, no un diagnóstico';

  @override
  String get homeResultTypicalLabel =>
      'Resultado en la parte habitual del rango';

  @override
  String get homeWellbeingCheck => 'Evaluación de bienestar';

  @override
  String get homeSleepThisWeek => 'Sueño esta semana';

  @override
  String get homeSleep => 'Sueño';

  @override
  String get homeAverage => 'de promedio';

  @override
  String homeSleepChartLabel(String average) {
    return 'Sueño de cada noche esta semana, según tus registros. Promedio $average.';
  }

  @override
  String homeSleepLongest(String day) {
    return 'La noche más larga fue el $day, según tus respuestas en los registros.';
  }

  @override
  String get homeSleepEmpty =>
      'Responde la pregunta sobre el sueño en tu registro para ver tus noches aquí.';

  @override
  String get homeSupportTitle => 'Apoyo, cuando lo quieras';

  @override
  String get homeSupportBody =>
      'Psiquiatras, psicólogos y profesionales de orientación con disponibilidad esta semana.';

  @override
  String get homeNeedHelpNow => '¿Necesitas ayuda ahora mismo?';

  @override
  String homeContactEmergency(String crisisLine) {
    return 'Contacta con los servicios de emergencia locales o con $crisisLine.';
  }

  @override
  String get homeEyebrow => 'Inicio';

  @override
  String get homeCheckInSubtitle =>
      'Un minuto para notar cómo estás. Solo hace falta el ánimo; todo lo demás es opcional.';

  @override
  String get homeCancel => 'Cancelar';

  @override
  String get homeSaveCheckIn => 'Guardar registro';

  @override
  String get homeScaleEnergyQuestion => '¿Cómo está tu energía?';

  @override
  String get homeEnergyLow => 'Baja';

  @override
  String get homeEnergySteady => 'Estable';

  @override
  String get homeEnergyHigh => 'Alta';

  @override
  String get homeScaleSleepQuestion => '¿Cómo dormiste anoche?';

  @override
  String get homeSleepPoorly => 'Mal';

  @override
  String get homeSleepLightly => 'Ligero';

  @override
  String get homeSleepOkay => 'Normal';

  @override
  String get homeSleepWell => 'Bien';

  @override
  String get homeScaleStressQuestion => '¿Cuánto estrés has sentido hoy?';

  @override
  String get homeStressVeryLittle => 'Muy poco';

  @override
  String get homeStressSome => 'Algo';

  @override
  String get homeStressQuiteALot => 'Bastante';

  @override
  String get homeChooseOne => 'Elige una opción';

  @override
  String get homeOptional => 'Opcional';

  @override
  String get homeNoteLabel => '¿Algo que quieras recordar? (opcional)';

  @override
  String get homeNoteHint => 'Una palabra o unas líneas sobre hoy';

  @override
  String get homeNoteHelper => 'Solo tú puedes ver esta nota.';

  @override
  String get homeCheckInPrivacy =>
      'Los registros te ayudan a notar patrones con el tiempo. Son privados y no son un diagnóstico. Omite lo que quieras.';

  @override
  String get homeSupportSheetTitle => 'No tienes que enfrentar esto en soledad';

  @override
  String get homeSupportSheetBody =>
      'Tu registro está guardado. Lo que escribiste suena muy difícil. Si crees que podrías actuar según pensamientos de hacerte daño, o no estás a salvo ahora mismo, por favor habla con alguien ya.';

  @override
  String get homeCall => 'Llamar';

  @override
  String get homeMoreHelp => 'Más formas de pedir ayuda ya';

  @override
  String get homeBackToHome => 'Volver al inicio';

  @override
  String get homeNotEmergency =>
      'Mettafy no es un servicio de emergencias y no supervisa los registros.';

  @override
  String get homeConnectionError => 'Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get homeMarkAllRead => 'Marcar todo como leído';

  @override
  String get homeNotificationSettings => 'Ajustes de notificaciones';

  @override
  String get homeNotificationsNew => 'Nuevas';

  @override
  String get homeNotificationsEarlier => 'Anteriores';

  @override
  String get homeAllCaughtUpSentence => 'Estás al día.';

  @override
  String homeNewSinceLastLooked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nuevas desde tu última visita.',
      one: '1 nueva desde tu última visita.',
    );
    return '$_temp0';
  }

  @override
  String homeNotificationLabel(String title, String body, String when) {
    return '$title. $body. $when';
  }

  @override
  String homeNotificationUnreadLabel(String title, String body, String when) {
    return 'Sin leer. $title. $body. $when';
  }

  @override
  String get homeNotificationPrivacy =>
      'Las notificaciones nunca muestran resultados, nombres de profesionales ni texto de conversaciones en tu pantalla de bloqueo.';

  @override
  String get homeFilterAll => 'Todas';

  @override
  String get homeFilterUnread => 'Sin leer';

  @override
  String homeFilterUnreadCount(int count) {
    return 'Sin leer · $count';
  }

  @override
  String get homeAllCaughtUp => 'Estás al día';

  @override
  String get homeAllCaughtUpBody =>
      'Los nuevos recordatorios y novedades aparecerán aquí.';

  @override
  String get homeNothingHereYet => 'Aún no hay nada aquí';

  @override
  String get homeNothingHereYetBody =>
      'Aquí aparecerán los recordatorios, las novedades de tus citas y tu repaso semanal.';

  @override
  String get homeShowAll => 'Mostrar todo';

  @override
  String get homeNotificationsLoadError =>
      'No pudimos cargar tus notificaciones';

  @override
  String get homeJustNow => 'Ahora mismo';

  @override
  String homeMinutesAgo(int minutes) {
    return 'Hace $minutes min';
  }

  @override
  String homeHoursAgo(int hours) {
    return 'Hace $hours h';
  }

  @override
  String get homeYesterday => 'Ayer';

  @override
  String get homeSkyNoteWaiting =>
      'Abajo te espera una nota que te dejaste anoche.';

  @override
  String homeSkyPracticeWeek(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutos',
      one: '1 minuto',
    );
    return '$_temp0 de práctica esta semana. Todo suma.';
  }

  @override
  String homeSkyCheckInsWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días',
      one: '1 día',
    );
    return 'Esta semana hiciste tu registro $_temp0.';
  }

  @override
  String get homeSkyFresh => 'Hoy basta con un pequeño paso.';

  @override
  String get homeSkyCaredToday => 'Hoy ya te has dedicado un rato.';

  @override
  String get homeMoodReplyLow =>
      'Gracias por contármelo. Hagamos que hoy sea un día sencillo y amable.';

  @override
  String get homeMoodReplyOkay =>
      'Gracias por tu registro. Aquí tienes algo que te dé calma.';

  @override
  String get homeMoodReplyHigh => 'Qué bien. Hagamos que esa sensación dure.';

  @override
  String get homeSupportStripTitle => '¿Quieres hablar con alguien?';

  @override
  String get homeSupportStripBody =>
      'Hay apoyo gratuito y confidencial en cualquier momento.';

  @override
  String get homeSupportStripAction => 'Apoyo';

  @override
  String get homeMomentEyebrow => 'Tu momento de hoy';

  @override
  String get homeMomentWhyLow =>
      'Algo pequeño y tranquilo, para cuando todo pesa. No hay nada que hacer bien.';

  @override
  String get homeMomentWhyHigh =>
      'Los buenos momentos duran más cuando te detienes a notarlos.';

  @override
  String get homeMomentDone =>
      'Hecho por hoy. Lo que venga de más es un extra.';

  @override
  String get homeMomentBegin => 'Empezar';

  @override
  String get homeMomentOtherIdeas => 'Otras ideas';

  @override
  String get homeMomentFewerIdeas => 'Menos ideas';

  @override
  String get homeMomentOrIfYouPrefer => 'O, si lo prefieres';

  @override
  String get homeMomentAllDone =>
      'El plan de hoy está hecho. Lo que venga de más es un extra.';

  @override
  String get homeMomentExplore => 'Explorar prácticas';

  @override
  String get homeSkyTitle => 'Tu cielo';

  @override
  String get homeSkyStay => 'Las estrellas se quedan. Siempre.';

  @override
  String homeSkyMoments(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count momentos de cuidado hasta ahora',
      one: '1 momento de cuidado hasta ahora',
      zero: 'Tu primera estrella está a un momento de distancia',
    );
    return '$_temp0';
  }

  @override
  String homeSkyNext(int next) {
    return 'Cada práctica y cada registro suman una estrella. Al llegar a $next se formará una nueva constelación.';
  }

  @override
  String homeSkyLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count estrellas',
      one: '1 estrella',
    );
    return '$_temp0, una por cada momento de cuidado';
  }

  @override
  String get homeFollowEyebrow => 'Retomando lo que hablamos';

  @override
  String get homeFollowBetter => 'Mejor de lo que pensaba';

  @override
  String get homeFollowStill => 'Todavía me ronda';

  @override
  String get homeFollowTalk => 'Hablarlo';

  @override
  String get homeFollowBetterReply =>
      'Me alegra que fuera mejor de lo que temías. Vale la pena recordarlo para la próxima vez.';

  @override
  String get homeFollowStillReply =>
      'Está bien. Dejarlo a un lado unos minutos puede ayudar, o podemos hablarlo.';

  @override
  String get homePatternEyebrow => 'Tu patrón está tomando forma';

  @override
  String get homePatternBadge => 'Lo que más te ayuda · próximamente';

  @override
  String homePatternBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count registros más',
      one: 'Un registro más',
    );
    return '$_temp0 y tu primer patrón aparecerá aquí, por ejemplo qué práctica mejora tus tardes.';
  }

  @override
  String get homePatternReadyTitle => 'Tu primer patrón está listo';

  @override
  String get homePatternReadyBody =>
      'Descubre qué suele mejorar tus días, a partir de tus propios registros.';

  @override
  String get homeThoughtEyebrow => 'Pensamiento del día';

  @override
  String get homeThoughtAnother => 'Otro pensamiento';

  @override
  String get homeThought1Head => 'Nombrarlo ayuda a calmarlo.';

  @override
  String get homeThought1Body =>
      'Poner un sentimiento en palabras puede hacer que se sienta un poco más pequeño.';

  @override
  String get homeThought2Head => 'Descansar también es parte del camino.';

  @override
  String get homeThought2Body =>
      'Una pausa ahora es lo que te permite seguir después.';

  @override
  String get homeThought3Head => 'Tu respiración siempre está contigo.';

  @override
  String get homeThought3Body =>
      'Soltar el aire despacio ayuda a que tu cuerpo se calme.';

  @override
  String get homeThought4Head => 'Lo pequeño cuenta.';

  @override
  String get homeThought4Body =>
      'Dos minutos de algo amable siguen siendo algo amable.';

  @override
  String get homeThought5Head => 'Las emociones son visitas.';

  @override
  String get homeThought5Body =>
      'Llegan, se quedan un rato y siguen su camino.';

  @override
  String get homeThought6Head => 'Trátate como a alguien que quieres.';

  @override
  String get homeThought6Body =>
      '¿Qué le dirías a una persona querida que hubiera tenido tu día? Prueba a decírtelo a ti.';

  @override
  String get homeThought7Head => 'Fíjate en una cosa buena.';

  @override
  String get homeThought7Body =>
      'No tiene que ser grande. Una taza caliente, una palabra amable, un trocito de cielo.';

  @override
  String get homeNoteEyebrowWrite => 'Una nota para tu yo de mañana';

  @override
  String get homeNoteEyebrowRead => 'Una nota de anoche';

  @override
  String get homeNotePrompt => 'Deja una frase amable para la mañana';

  @override
  String get homeTomorrowNoteHint => 'Hoy saliste adelante. Ve con calma.';

  @override
  String get homeNoteSave => 'Guardarla para mañana';

  @override
  String get homeNoteSaved =>
      'Guardada. Te estará esperando cuando despiertes.';

  @override
  String get homeNoteChange => 'Escribir otra';

  @override
  String homeNoteWritten(String time) {
    return 'Escrita por ti a las $time';
  }

  @override
  String get homeNoteNotSaved => 'Tu nota no se guardó. Inténtalo de nuevo.';

  @override
  String get homeRhythmTitle => '¿Cuándo te gustaría un registro tranquilo?';

  @override
  String get homeRhythmBody =>
      'Solo a las horas que elijas, nunca más de dos veces al día. Puedes cambiarlo cuando quieras en Ajustes.';

  @override
  String get homeRhythmMornings => 'Mañanas';

  @override
  String get homeRhythmEvenings => 'Noches';

  @override
  String get homeRhythmBoth => 'Ambos';

  @override
  String get homeRhythmNotNow => 'Ahora no';

  @override
  String get homeRhythmSaved =>
      'Listo. Puedes cambiar las horas cuando quieras en Ajustes.';

  @override
  String get homeRhythmOff =>
      'Sin registros. Mettafy está aquí cada vez que lo abras.';

  @override
  String homeCompany(int count) {
    return '$count personas se tomaron un momento de calma con Mettafy en la última hora';
  }

  @override
  String get homeWeekMoodDays => 'Ánimo en los días que hiciste tu registro';

  @override
  String homeWeekDayMood(String day, String mood) {
    return '$day: $mood';
  }

  @override
  String get homeWeekNoCheckIn => 'sin registro';

  @override
  String homeTomorrowEyebrow(String day) {
    return 'Mañana · $day';
  }

  @override
  String get homeTomorrowWaits => 'Estará aquí cuando llegue tu momento.';

  @override
  String get insRangeWeek => 'Semana';

  @override
  String get insRangeMonth => 'Mes';

  @override
  String get insRangeQuarter => '3 meses';

  @override
  String get insRangeWeekPhrase => 'esta semana';

  @override
  String get insRangeMonthPhrase => 'las últimas cuatro semanas';

  @override
  String get insRangeQuarterPhrase => 'los últimos tres meses';

  @override
  String insPeriod(String start, String end) {
    return '$start – $end';
  }

  @override
  String get insMetricMood => 'Ánimo';

  @override
  String get insMetricSleep => 'Sueño';

  @override
  String get insMetricStress => 'Estrés';

  @override
  String get insMetricEnergy => 'Energía';

  @override
  String get insMetricPractice => 'Práctica';

  @override
  String get insMetricCheckins => 'Registros';

  @override
  String get insLegendMood => 'Ánimo, autoevaluado';

  @override
  String get insLegendSleep => 'Sueño, horas (estimado)';

  @override
  String get insLegendStress => 'Estrés, autoevaluado';

  @override
  String get insLegendEnergy => 'Energía, autoevaluada';

  @override
  String get insLegendPractice => 'Práctica, minutos';

  @override
  String get insLegendCheckins => 'Registros';

  @override
  String insMinutes(int count) {
    return '$count min';
  }

  @override
  String get insCheckedIn => 'Registrado';

  @override
  String get insNoCheckIn => 'Sin registro';

  @override
  String insDaysOfTotal(int count, int total) {
    return '$count de $total días';
  }

  @override
  String insCountOfTotal(int count, int total) {
    return '$count de $total';
  }

  @override
  String insHoursMinutes(int hours, String minutes) {
    return '$hours h $minutes m';
  }

  @override
  String get insYouAddedNote => 'Añadiste una nota.';

  @override
  String get insUsualForming => 'Tu rango habitual aún se está formando.';

  @override
  String insUsualClose(String value) {
    return 'Cerca de lo habitual para ti ($value).';
  }

  @override
  String insUsualLower(String value) {
    return 'Un poco por debajo de lo habitual para ti ($value).';
  }

  @override
  String insUsualHigher(String value) {
    return 'Un poco por encima de lo habitual para ti ($value).';
  }

  @override
  String insChartNoEntries(String metric, String range) {
    return '$metric: sin datos para $range.';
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
    return '$metric durante $range. Mínimo $low el $lowDay, máximo $high el $highDay. $baseline';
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
  String get insSeeTrend => 'Ver la tendencia';

  @override
  String get insFindProfessional => 'Buscar profesional';

  @override
  String get insSignInToContinue => 'Inicia sesión para continuar';

  @override
  String get insStateReady => 'Resumen con datos';

  @override
  String get insStateLoading => 'Cargando';

  @override
  String get insStateEmpty => 'Vacío · aún sin registros';

  @override
  String get insStateInsufficient =>
      'Creando la referencia · menos de 3 registros';

  @override
  String get insStateConsent => 'Falta el consentimiento para tendencias';

  @override
  String get insStateUpgrade => 'Requiere Mettafy Pro · vista de 3 meses';

  @override
  String get insStateError => 'Error';

  @override
  String get insSectionMoodStress => 'Ánimo y estrés';

  @override
  String get insSectionMoodStressDesc =>
      'Promedios y en cuántos días añadiste una nota (nunca la nota en sí)';

  @override
  String get insSectionSleep => 'Sueño';

  @override
  String get insSectionSleepDesc =>
      'Horas promedio y noches por debajo de lo habitual';

  @override
  String get insSectionPractice => 'Práctica y rutina';

  @override
  String get insSectionPracticeDesc => 'Sesiones y minutos';

  @override
  String get insSectionCheckins => 'Constancia de registros';

  @override
  String get insSectionCheckinsDesc => 'Cuántos días hiciste tu registro';

  @override
  String get insSectionNotes => 'Tus notas de registro';

  @override
  String get insSectionNotesDesc =>
      'Desactivado por defecto. Las notas son privadas salvo que las incluyas';

  @override
  String get insSectionScreenings => 'Resultados de cribado';

  @override
  String get insSectionScreeningsDesc =>
      'Solo los resultados más recientes. Un resultado de cribado, no un diagnóstico';

  @override
  String insChartCompared(String summary, String metric, String reading) {
    return '$summary Comparado con $metric: $reading';
  }

  @override
  String get insLegendUsualRange => 'Tu rango habitual';

  @override
  String get insLegendNoted => 'Algo que anotaste';

  @override
  String get insTableUsualForming => 'Habitual aún en formación';

  @override
  String get insTableNearUsual => 'Cerca de lo habitual';

  @override
  String get insTableAboveUsual => 'Por encima de lo habitual';

  @override
  String get insTableBelowUsual => 'Por debajo de lo habitual';

  @override
  String get insTableDay => 'Día';

  @override
  String get insTableDate => 'Fecha';

  @override
  String get insTableCompared => 'Comparado con lo habitual';

  @override
  String get insTableNoEntry => 'Sin datos';

  @override
  String get insTableNotEstimated => 'No estimado';

  @override
  String get insTimeRange => 'Periodo';

  @override
  String get insCaptionWeek => 'Esta semana';

  @override
  String get insCaptionMonth => 'Últimas 4 semanas';

  @override
  String get insCaptionQuarter => 'Últimos 3 meses';

  @override
  String insOpenTrend(String metric) {
    return '$metric, abrir la tendencia detallada';
  }

  @override
  String insCheckinsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count registros',
      one: '1 registro',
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
    return 'Rango habitual en formación · $progress';
  }

  @override
  String get insHeatLess => 'Menos';

  @override
  String get insHeatMoreMinutes => 'Más minutos';

  @override
  String insPracticeHeatSemantics(int days, int total) {
    return 'Práctica en $days de los últimos $total días';
  }

  @override
  String get insCheckinConsistency => 'Constancia de registros';

  @override
  String insCheckinHeatSemantics(int days, int total) {
    return 'Registro en $days de los últimos $total días';
  }

  @override
  String get insMissedDaysNote =>
      'No pasa nada por saltarte días. Las tendencias usan lo que hay y nunca rellenan huecos con estimaciones.';

  @override
  String get insPersonalGoals => 'Metas personales';

  @override
  String insGoalSemantics(String title, String caption) {
    return '$title: $caption';
  }

  @override
  String get insHowWorkedOut => 'Cómo se calculó';

  @override
  String get insHideHowWorkedOut => 'Ocultar cómo se calculó';

  @override
  String get insFactUsed => 'Qué datos usó';

  @override
  String get insFactWhen => 'Cuándo';

  @override
  String get insFactMayMean => 'Qué puede significar';

  @override
  String get insFactCannotTell => 'Qué no puede decirte';

  @override
  String get insNotNow => 'Ahora no';

  @override
  String get insReviewPromptNote =>
      'Una sugerencia, no un diagnóstico. No se comparte nada a menos que tú lo decidas.';

  @override
  String get insInsufficientTitle => 'Casi suficiente para una tendencia';

  @override
  String insCheckinsSoFar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count registros',
      two: 'Dos registros',
      one: 'Un registro',
      zero: 'Ningún registro',
    );
    return '$_temp0';
  }

  @override
  String insMoreToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count más',
      one: 'Uno más',
    );
    return '$_temp0';
  }

  @override
  String insInsufficientBody(String soFar, String more) {
    return '$soFar hasta ahora. $more y podremos trazar tu primera línea sin adivinar.';
  }

  @override
  String get insCheckInNow => 'Registrar ahora';

  @override
  String get insInsufficientNote => 'Nunca rellenamos huecos con estimaciones.';

  @override
  String get insConsentTitle => 'Activa las tendencias y el análisis';

  @override
  String get insConsentBody =>
      'Las tendencias comparan tus propios registros y tu práctica con lo habitual para ti, y señalan patrones. No se comparte nada con nadie.';

  @override
  String get insConsentCta => 'Activar tendencias';

  @override
  String get insConsentNote =>
      'Puedes desactivarlo cuando quieras en los ajustes de Privacidad.';

  @override
  String get insErrorTitle => 'No pudimos cargar tus tendencias';

  @override
  String get insErrorBody =>
      'Es un problema de nuestra parte o de la conexión. Tus datos están a salvo.';

  @override
  String get insTryAgain => 'Intentar de nuevo';

  @override
  String get insErrorNote =>
      '¿Sigue sin funcionar? Los registros que hagas ahora se añadirán cuando volvamos.';

  @override
  String get insEmptyTitle => 'Tus tendencias empiezan aquí';

  @override
  String get insEmptyBody =>
      'Haz tu registro unas cuantas veces y esta página se llenará con tus propios patrones: ánimo, sueño y práctica.';

  @override
  String get insEmptyCta => 'Haz tu primer registro';

  @override
  String get insEmptyNote => 'Lleva unos diez segundos.';

  @override
  String insCheckinsDone(int done, int total) {
    return '$done de $total registros hechos';
  }

  @override
  String get insLoading => 'Cargando tus tendencias';

  @override
  String get insStatePickerTitle => 'Vista previa del estado de tendencias';

  @override
  String insMetricAndMetric(String first, String second) {
    return '$first y $second';
  }

  @override
  String insEventLine(String day, String note) {
    return '$day: $note';
  }

  @override
  String get insCompareWith => 'Comparar con';

  @override
  String get insUsualFormingTitle => 'Tu rango habitual aún se está formando';

  @override
  String insUsualFormingBody(String metric) {
    return 'Lo calculamos a partir de 14 días de valoraciones de $metric. Hasta entonces, la línea muestra solo lo que registraste y no hacemos comparaciones.';
  }

  @override
  String insUsualRangeProgress(String progress) {
    return 'Rango habitual: $progress';
  }

  @override
  String insDaysAWeek(String count) {
    return '$count días a la semana';
  }

  @override
  String insPerWeek(String value) {
    return '$value a la semana';
  }

  @override
  String get insComparedWithUsual => 'Comparado con lo habitual';

  @override
  String get insYourUsual => 'Lo habitual para ti';

  @override
  String get insUsualExplained =>
      'Lo habitual para ti es el punto medio de tus propios datos en las cuatro semanas anteriores a esta.';

  @override
  String get insExplainShows => 'Qué muestra';

  @override
  String get insExplainNotShow => 'Qué no muestra';

  @override
  String get insExplainNext => 'Qué podrías hacer ahora';

  @override
  String get insThingsNoted => 'Cosas que anotaste';

  @override
  String get insNothingNoted =>
      'Nada anotado en este periodo. Los días en que añades una nota a un registro se marcan aquí y en el gráfico; la nota en sí sigue siendo privada.';

  @override
  String get insKeepItGoing => 'Sigue así';

  @override
  String get insRelatedActivities => 'Actividades relacionadas';

  @override
  String insActivityMeta(int minutes, String category) {
    return '$minutes min · $category';
  }

  @override
  String get insShareView => 'Compartir esta vista con un profesional';

  @override
  String get insReportWeekly => 'Informe semanal';

  @override
  String get insReportMonthly => 'Informe mensual';

  @override
  String get insReportQuarterly => 'Resumen de tres meses';

  @override
  String get insExportCopied =>
      'Resumen copiado. La exportación a PDF aún no está lista en esta versión.';

  @override
  String get insQuarterlyUpgradeTitle =>
      'El informe trimestral viene con Mettafy Pro';

  @override
  String get insUseMonthlyReport => 'Usar el informe mensual';

  @override
  String get insReportLoadFailed => 'No pudimos cargar tu informe';

  @override
  String get insCheckConnection => 'Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get insReportLoading => 'Cargando tu informe';

  @override
  String get insStatCheckins => 'Registros';

  @override
  String get insStatPractice => 'Práctica';

  @override
  String get insStatAvgSleep => 'Sueño prom.';

  @override
  String get insWentWell => 'Lo que fue bien';

  @override
  String get insWorthNoticing => 'Vale la pena notar';

  @override
  String get insSuggestionNextWeek => 'SUGERENCIA PARA LA PRÓXIMA SEMANA';

  @override
  String get insSuggestion => 'SUGERENCIA';

  @override
  String get insUpdateRoutine => 'Actualizar mi rutina';

  @override
  String get insTryIt => 'Probar';

  @override
  String get insReportFootnote =>
      'Creado a partir de tus propios registros y actividad. No es una evaluación clínica. Los informes semanales, mensuales y de tres meses siguen el mismo formato.';

  @override
  String get insShareWithPro => 'Compartir con un profesional';

  @override
  String get insShareIntro =>
      'Elige qué incluir. No se envía nada hasta que aceptes abajo, y puedes retirar el acceso más adelante.';

  @override
  String insSharedWith(String name) {
    return 'Compartido con $name';
  }

  @override
  String get insSharedWithGeneric => 'Compartido con tu profesional';

  @override
  String insSharedBody(int count, String period) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Solo ve las $count secciones que elegiste, del periodo $period.',
      one: 'Solo ve la sección que elegiste, del periodo $period.',
    );
    return '$_temp0';
  }

  @override
  String get insWithdraw => 'Retirar';

  @override
  String get insWithdrawn => 'Acceso retirado. El resumen ya no se comparte.';

  @override
  String get insWhatToInclude => 'Qué incluir';

  @override
  String get insSendTo => 'Enviar a';

  @override
  String insCareTeamMember(String kind) {
    return '$kind · tu equipo de cuidado';
  }

  @override
  String get insNobodyDownload => 'A nadie, lo descargaré';

  @override
  String get insKeepCopy => 'Guarda una copia para ti';

  @override
  String get insPreviewWhatTheySee => 'Ver lo que verá';

  @override
  String get insPreview => 'Vista previa';

  @override
  String get insChooseOneSection =>
      'Elige al menos una sección para continuar.';

  @override
  String get insShareSummary => 'Compartir resumen';

  @override
  String get insExportPdf => 'Exportar PDF';

  @override
  String insConsentAgree(String name) {
    return 'Acepto compartir este resumen con $name.';
  }

  @override
  String get insConsentDetail =>
      'Solo verá las secciones de arriba. Puedo retirar el acceso en cualquier momento en los ajustes de Privacidad.';

  @override
  String insConsentSemantics(String agree, String state) {
    return '$agree $state';
  }

  @override
  String get insChecked => 'Marcado';

  @override
  String get insNotChecked => 'Sin marcar';

  @override
  String get insPreviewNotes =>
      'Tus notas de registro de este periodo, completas.';

  @override
  String get insPreviewScreenings =>
      'Tus resultados de cribado más recientes. Un resultado de cribado, no un diagnóstico.';

  @override
  String insPreviewHeader(String name, String title) {
    return '$name · $title';
  }

  @override
  String insPreviewFootnote(String name) {
    return 'Datos autoinformados compartidos por $name con su consentimiento. No es una evaluación clínica.';
  }

  @override
  String insNotIncluded(String sections) {
    return 'No incluido: $sections.';
  }

  @override
  String get insNotIncludedNothing => 'No incluido: no se dejó nada fuera.';

  @override
  String get insTitle => 'Tendencias';

  @override
  String get insWhatWeNoticed => 'Lo que notamos';

  @override
  String get insOverviewFootnote =>
      'Creado a partir de tus propios registros y actividad. No es una evaluación clínica.';

  @override
  String get insViewAsChart => 'Ver como gráfico';

  @override
  String get insViewAsTable => 'Ver como tabla';

  @override
  String get insDownloadPdf => 'Descargar como PDF';

  @override
  String get insWebSubtitle =>
      'Tus propios patrones, comparados con lo habitual para ti. Creados a partir de tus registros y actividad.';

  @override
  String get insPreviewStates => 'Vista previa de estados de tendencias';

  @override
  String get insStatCheckinDays => 'Días con registro';

  @override
  String get insStatAverageSleep => 'Sueño promedio';

  @override
  String get insStatAverageMood => 'Ánimo promedio, sobre 5';

  @override
  String insDetailSubtitle(String source, String period) {
    return '$source. $period.';
  }

  @override
  String insReportSubtitle(String period) {
    return '$period. Guárdalo para ti o compártelo con alguien de tu equipo de cuidado.';
  }

  @override
  String get insDownloadPdfShort => 'Descargar PDF';

  @override
  String get onbTagline => 'Siéntete con más calma, día a día';

  @override
  String get onbSplashOpening => 'Abriendo Mettafy';

  @override
  String onbStepOf(int step, int total) {
    return 'Paso $step de $total';
  }

  @override
  String get onbBack => 'Atrás';

  @override
  String get onbSkip => 'Omitir';

  @override
  String get onbContinue => 'Continuar';

  @override
  String get onbOptional => 'Opcional';

  @override
  String get onbDone => 'Listo';

  @override
  String get onbWelcomeOrbLabel => 'Tu acompañante de Mettafy';

  @override
  String get onbWelcomeBody =>
      'Tu acompañante para la mente: haz tu registro, practica y contacta con un profesional cuando lo quieras.';

  @override
  String get onbCreateAccount => 'Crear tu cuenta';

  @override
  String get onbHaveAccount => 'Ya tengo una cuenta';

  @override
  String get onbWelcomeAdultsNote =>
      'Para personas adultas de 18 años o más. Mettafy apoya tu bienestar y no sustituye la atención profesional.';

  @override
  String get onbProSignInLink => 'Acceso para profesionales';

  @override
  String get onbAdminSignInLink => 'Acceso de administración';

  @override
  String get onbWelcomeStoryTitle =>
      'Tu acompañante inteligente para el bienestar mental de cada día';

  @override
  String get onbWelcomeStoryBody =>
      'Cribados, práctica diaria y atención humana, en un solo lugar tranquilo. Úsalo en tu teléfono, tableta o computadora.';

  @override
  String get onbStoryTitle => 'Unas preguntas para que esto se sienta tuyo';

  @override
  String get onbStoryBody =>
      'Unos cinco minutos. Omite lo que prefieras no responder y retómalo más tarde en tu teléfono.';

  @override
  String get onbStoryPointPrivate => 'Tus respuestas son privadas';

  @override
  String get onbStoryPointScreening => 'El cribado te apoya. Nunca diagnostica';

  @override
  String get onbStoryPointDevices =>
      'Empieza aquí y termina en cualquier dispositivo';

  @override
  String get onbStoryPointTwoStep =>
      'Verificación en dos pasos en cada inicio de sesión';

  @override
  String get onbAccountEye => 'Cuenta';

  @override
  String get onbAccountTitle => 'Crea tu cuenta';

  @override
  String get onbAccountBody =>
      'Con tu correo inicias sesión y recuperas tu cuenta. Nadie más lo ve.';

  @override
  String get onbAccountCta => 'Crear cuenta';

  @override
  String get onbAccountErrorTitle => 'No pudimos crear tu cuenta';

  @override
  String get onbFirstNameLabel => 'Nombre';

  @override
  String get onbFirstNameHint => '¿Cómo quieres que te llamemos?';

  @override
  String get onbEmailLabel => 'Correo electrónico';

  @override
  String get onbEmailHint => 'tu@ejemplo.com';

  @override
  String get onbPasswordLabel => 'Contraseña';

  @override
  String get onbPasswordHint => 'Elige una contraseña';

  @override
  String get onbPasswordHelper =>
      'Al menos 12 caracteres. Una frase corta funciona bien.';

  @override
  String get onbNameError => 'Dinos cómo llamarte';

  @override
  String get onbEmailRequired => 'Escribe tu correo electrónico';

  @override
  String get onbEmailInvalid =>
      'Revisa el correo. Debería parecerse a tu@ejemplo.com';

  @override
  String get onbPasswordError =>
      'Usa al menos 12 caracteres. Una frase corta funciona bien.';

  @override
  String get onbLoginEye => 'Iniciar sesión';

  @override
  String get onbLoginTitle => 'Qué bueno verte de nuevo';

  @override
  String get onbLoginBody => 'Sigue donde lo dejaste.';

  @override
  String get onbLoginCta => 'Iniciar sesión';

  @override
  String get onbLoginForgot => '¿Olvidaste tu contraseña?';

  @override
  String get onbSignInStoryBody =>
      'Sigue donde lo dejaste: tu rutina, tus registros y todo lo que hayas guardado.';

  @override
  String get onbSignInEmailInvalid => 'Revisa el correo electrónico';

  @override
  String get onbPasswordRequired => 'Escribe tu contraseña';

  @override
  String get onbRecoveryCodeError =>
      'Escribe el código de recuperación completo';

  @override
  String get onbCodeError => 'Escribe los 6 dígitos de tu app de autenticación';

  @override
  String get onbForgotToast =>
      'Si ese correo tiene una cuenta, te enviaremos un enlace para restablecerla.';

  @override
  String get onbProStoryTitle =>
      'Tus clientes, solo con lo que eligieron compartir';

  @override
  String get onbProStoryBody =>
      'Inicia sesión en tu espacio de trabajo de Mettafy para ver citas, cribados compartidos y planes de cuidado.';

  @override
  String get onbProStoryPointClients => 'Tus clientes deciden qué puedes ver';

  @override
  String get onbProStoryPointRecorded => 'Cada acceso queda registrado';

  @override
  String get onbAdminStoryTitle => 'Gestiona Mettafy de forma segura';

  @override
  String get onbAdminStoryBody =>
      'Contenido, instrumentos, personas y políticas. La administración nunca ve el texto de notas ni conversaciones.';

  @override
  String get onbAdminStoryPointRoles =>
      'Acceso por roles, aplicado en el servidor';

  @override
  String get onbAdminStoryPointAudit =>
      'Cada acción queda registrada en el registro de auditoría';

  @override
  String get onbProSignInEye => 'Espacio profesional';

  @override
  String get onbProSignInTitle => 'Inicia sesión en tu espacio de trabajo';

  @override
  String get onbProSignInBody =>
      'Usa tu cuenta de trabajo verificada. Después habrá un segundo paso para proteger a tus clientes.';

  @override
  String get onbAdminSignInEye => 'Administración';

  @override
  String get onbAdminSignInTitle =>
      'Inicia sesión en la consola de administración';

  @override
  String get onbAdminSignInBody =>
      'Usa tu cuenta de administración. En cada inicio de sesión habrá un segundo paso.';

  @override
  String get onbSignInErrorTitle => 'Eso no funcionó';

  @override
  String get onbWorkEmailLabel => 'Correo del trabajo';

  @override
  String get onbSignInPasswordHint => 'Tu contraseña';

  @override
  String get onbNewToMettafy => '¿Es tu primera vez en Mettafy?';

  @override
  String get onbCreateAnAccount => 'Crear una cuenta';

  @override
  String get onbWorkspaceAccountsNote =>
      'Mettafy crea las cuentas de espacio de trabajo tras una verificación. Si necesitas acceso, pídelo a la administración de tu organización.';

  @override
  String get onbTwoStepTitle => 'Verificación en dos pasos';

  @override
  String get onbVerifyAndSignIn => 'Verificar e iniciar sesión';

  @override
  String get onbUseAuthenticator => 'Usar mi app de autenticación';

  @override
  String get onbUseRecoveryCode => 'Usar un código de recuperación';

  @override
  String get onbSecondStepEye => 'Segundo paso';

  @override
  String get onbRecoveryTitle => 'Escribe un código de recuperación';

  @override
  String get onbCodeTitle => 'Escribe el código de tu app';

  @override
  String get onbRecoveryBody =>
      'Usa uno de los códigos de recuperación que guardaste al configurar la verificación. Cada código funciona una sola vez.';

  @override
  String get onbCodeBody =>
      'Abre tu app de autenticación y escribe el código de 6 dígitos que aparece para Mettafy.';

  @override
  String get onbRecoveryCodeLabel => 'Código de recuperación';

  @override
  String get onbCodeLabel => 'Código de 6 dígitos';

  @override
  String get onbAdminTwoStepNote =>
      'Las cuentas de administración siempre usan verificación en dos pasos. Iniciar sesión desde un dispositivo nuevo queda registrado en el registro de auditoría.';

  @override
  String get onbProTwoStepNote =>
      'Las cuentas profesionales siempre usan verificación en dos pasos, porque dan acceso a información que otras personas comparten.';

  @override
  String get onbAgeEye => 'Requisitos';

  @override
  String get onbAgeTitle => '¿Tienes 18 años o más?';

  @override
  String get onbAgeBody =>
      'Mettafy está pensado para personas adultas. Lo preguntamos una vez y solo guardamos tu respuesta.';

  @override
  String get onbAgeYes => 'Sí, tengo 18 años o más';

  @override
  String get onbAgeNo => 'No, tengo menos de 18';

  @override
  String get onbUnderageTitle => 'Mettafy está hecho para personas adultas';

  @override
  String get onbUnderageBody =>
      'Gracias por decírnoslo. Mettafy está pensado para personas de 18 años o más, así que no podemos crearte una cuenta. No hemos guardado los datos que escribiste.';

  @override
  String get onbUnderageSupportTitle =>
      'Alguien con quien hablar, a cualquier hora';

  @override
  String get onbUnderageSupportBody =>
      'Si las cosas se sienten pesadas, hay apoyo gratuito y confidencial disponible ahora.';

  @override
  String get onbGetHelp => 'Pedir ayuda';

  @override
  String get onbUnderageBackToStart => 'Volver al inicio';

  @override
  String get onbUnderageWrongAnswer => 'Elegí la respuesta equivocada';

  @override
  String get onbLanguageEye => 'Idioma';

  @override
  String get onbLanguageTitle => '¿Qué idioma te resulta más natural?';

  @override
  String get onbLanguageBody => 'Puedes cambiarlo cuando quieras en Ajustes.';

  @override
  String get onbAccessTitle => 'Comodidad y accesibilidad';

  @override
  String get onbAccessBody => 'Configúralo ahora o cuando quieras en Ajustes.';

  @override
  String get onbAccessLargerText => 'Texto más grande';

  @override
  String get onbAccessLargerTextBody => 'Letra más grande en toda la app';

  @override
  String get onbAccessReduceMotion => 'Reducir movimiento';

  @override
  String get onbAccessReduceMotionBody =>
      'Pantallas más tranquilas con menos animaciones';

  @override
  String get onbAccessCaptions => 'Subtítulos y transcripciones';

  @override
  String get onbAccessCaptionsBody => 'En todas las sesiones de audio y video';

  @override
  String get onbIntroEye => 'Cómo funciona';

  @override
  String get onbIntroTitle => 'Lo que Mettafy puede hacer contigo';

  @override
  String get onbIntroBody => 'Cuatro tipos de apoyo, juntos o de uno en uno.';

  @override
  String get onbIntroUnderstandTitle => 'Entiende cómo estás';

  @override
  String get onbIntroUnderstandBody =>
      'Evaluaciones breves de bienestar que te dan una idea general, nunca un diagnóstico.';

  @override
  String get onbIntroPractiseTitle => 'Practica un poco cada día';

  @override
  String get onbIntroPractiseBody =>
      'Yoga, respiración, meditación y apoyo para el sueño a la medida de tu día.';

  @override
  String get onbIntroThinkTitle => 'Piensa en voz alta';

  @override
  String get onbIntroThinkBody =>
      'Tu acompañante de IA para hablar las cosas a cualquier hora.';

  @override
  String get onbIntroPersonTitle => 'Habla con una persona';

  @override
  String get onbIntroPersonBody =>
      'Psiquiatras, psicólogos y profesionales de orientación cuando quieras atención humana.';

  @override
  String get onbGoalsEye => 'Tus metas';

  @override
  String get onbGoalsTitle => '¿De qué te gustaría tener más?';

  @override
  String get onbGoalsBody =>
      'Elige todas las que encajen. Esto da forma a tu primera rutina.';

  @override
  String get onbGoalSleep => 'Dormir mejor';

  @override
  String get onbGoalCalm => 'Sentir más calma';

  @override
  String get onbGoalStress => 'Manejar el estrés';

  @override
  String get onbGoalMood => 'Mejorar mi ánimo';

  @override
  String get onbGoalFocus => 'Concentrarme mejor';

  @override
  String get onbGoalHabit => 'Crear un hábito diario';

  @override
  String get onbConcernsEye => 'Ahora mismo';

  @override
  String get onbConcernsTitle => '¿Hay algo que te pese últimamente?';

  @override
  String get onbConcernsBody => 'Opcional. Elige lo que corresponda.';

  @override
  String get onbConcernsWhy =>
      'Por qué lo preguntamos: estas respuestas solo ajustan las sugerencias. No son un diagnóstico y nunca se comparten a menos que tú lo decidas.';

  @override
  String get onbConcernWindingDown => 'Me cuesta relajarme';

  @override
  String get onbConcernWorry => 'Preocupaciones difíciles de apagar';

  @override
  String get onbConcernLowEnergy => 'Poca energía o ánimo bajo';

  @override
  String get onbConcernLonely => 'Sentir soledad';

  @override
  String get onbConcernPressure => 'Presión del trabajo o los estudios';

  @override
  String get onbDayEye => 'Tu día';

  @override
  String get onbDayTitle => '¿Cómo es un día normal para ti?';

  @override
  String get onbDayBody =>
      'Así las sugerencias llegan en los momentos que te vienen bien.';

  @override
  String get onbDayDesk => 'Sobre todo en un escritorio';

  @override
  String get onbDayOnFeet => 'De pie gran parte del día';

  @override
  String get onbDayShifts => 'Turnos u horarios irregulares';

  @override
  String get onbDayCaring => 'Cuidando a otras personas en casa';

  @override
  String get onbDayStudying => 'Estudiando';

  @override
  String get onbSleepEye => 'Sueño';

  @override
  String get onbSleepTitle => '¿Cómo has dormido este mes?';

  @override
  String get onbSleepBody => 'Elige la opción que más se parezca a ti.';

  @override
  String get onbSleepWhy =>
      'Las respuestas sobre el sueño nos ayudan a programar tu momento de relajación. Puedes omitirlo y añadirlo más tarde.';

  @override
  String get onbSleepEasily => 'Me duermo con facilidad';

  @override
  String get onbSleepSlow => 'Me cuesta un rato dormirme';

  @override
  String get onbSleepWakeNight => 'Me despierto durante la noche';

  @override
  String get onbSleepWakeEarly => 'Me despierto demasiado temprano';

  @override
  String get onbSleepVaries => 'Cambia mucho';

  @override
  String get onbExperienceEye => 'Experiencia';

  @override
  String get onbExperienceTitle => '¿Has probado el yoga o la meditación?';

  @override
  String get onbExperienceBody =>
      'No hay un nivel correcto. Empezaremos desde donde estés.';

  @override
  String get onbExperienceNew => 'Nada de ninguno';

  @override
  String get onbExperienceYoga => 'Algo de yoga';

  @override
  String get onbExperienceMeditation => 'Algo de meditación';

  @override
  String get onbExperienceRegular => 'Practico con regularidad';

  @override
  String get onbExperienceChair =>
      'Prefiero practicar en posición sentada o en silla';

  @override
  String get onbExperienceChairNote =>
      'Te ofreceremos primero opciones en silla';

  @override
  String get onbPrefsEye => 'Preferencias';

  @override
  String get onbPrefsTitle => '¿Qué te gustaría hacer?';

  @override
  String get onbPrefsBody =>
      'Elige algunas para empezar. Tu rutina se basará en ellas.';

  @override
  String get onbPrefBreathing => 'Ejercicios de respiración';

  @override
  String get onbPrefMeditation => 'Meditación guiada';

  @override
  String get onbPrefYoga => 'Yoga suave';

  @override
  String get onbPrefSleepAudio => 'Audios para dormir';

  @override
  String get onbPrefJournalling => 'Ideas para escribir un diario';

  @override
  String get onbPrefWalks => 'Paseos cortos';

  @override
  String get onbCheckEye => 'Evaluación de bienestar';

  @override
  String get onbAssessTitle => 'Una evaluación breve para empezar';

  @override
  String get onbAssessBody =>
      'Dieciséis preguntas, unos cinco minutos. Te da una primera idea y personaliza tu plan.';

  @override
  String get onbAssessCta => 'Empezar la evaluación';

  @override
  String get onbAssessLater => 'Hacerlo más tarde';

  @override
  String get onbAssessScreeningTitle => 'Un cribado, no un diagnóstico';

  @override
  String get onbAssessScreeningBody =>
      'Solo un profesional cualificado puede diagnosticar.';

  @override
  String get onbAssessPauseTitle => 'Haz una pausa cuando lo necesites';

  @override
  String get onbAssessPauseBody => 'Tus respuestas se guardan y puedes volver.';

  @override
  String get onbAssessPrivateTitle => 'Solo para ti';

  @override
  String get onbAssessPrivateBody =>
      'Nadie ve tus respuestas a menos que las compartas.';

  @override
  String get onbConsentEye => 'Consentimiento y privacidad';

  @override
  String get onbConsentTitle => 'Tus datos, tus decisiones';

  @override
  String get onbConsentBody =>
      'Las dos primeras son necesarias para que la evaluación funcione. El resto depende de ti.';

  @override
  String get onbConsentCta => 'Aceptar y continuar';

  @override
  String get onbConsentWhy =>
      'Puedes cambiar cualquiera de estas opciones en Ajustes y borrar tus datos cuando quieras.';

  @override
  String get onbConsentProcess =>
      'Procesar mis respuestas para mostrar mis resultados';

  @override
  String get onbConsentProcessNote =>
      'Necesario para la evaluación de bienestar';

  @override
  String get onbConsentPersonalise =>
      'Usar mis respuestas para personalizar sugerencias';

  @override
  String get onbConsentPersonaliseNote => 'Necesario para la personalización';

  @override
  String get onbConsentCompanion =>
      'Permitir que mi acompañante de IA tenga en cuenta mis resultados';

  @override
  String get onbConsentResearch =>
      'Ayudar a mejorar Mettafy con datos anonimizados';

  @override
  String get onbConsentNeeded =>
      'La evaluación de bienestar necesita las dos primeras. Aun así, puedes continuar sin la evaluación.';

  @override
  String get onbContinueWithoutCheck => 'Continuar sin la evaluación';

  @override
  String get onbMediaConsentTitle => 'Registros por voz y video';

  @override
  String get onbMediaConsentNote => 'Opcional · se pregunta por separado';

  @override
  String get onbMediaConsentBody =>
      'Te permite probar más adelante breves grabaciones guiadas. No se graba nada hasta que empieces una, no grabar nunca te limita en nada y puedes retirar este permiso en cualquier momento en Ajustes.';

  @override
  String onbQuestionOf(int number, int total) {
    return 'Pregunta $number de $total';
  }

  @override
  String get onbNextQuestion => 'Siguiente pregunta';

  @override
  String get onbPauseCheck => 'Pausar y terminar más tarde';

  @override
  String get onbSkipQuestion => 'Omitir esta pregunta';

  @override
  String get onbFinishCheck => 'Terminar la evaluación';

  @override
  String get onbCheckPausedToast =>
      'Tus respuestas están guardadas. Retoma la evaluación cuando quieras desde Evaluar.';

  @override
  String get onbAnalysingTitle => 'Juntando tus respuestas';

  @override
  String get onbAnalysingBody =>
      'Esto tarda unos segundos. Nada sale de tu cuenta.';

  @override
  String get onbAnalysingCta => 'Ver mi punto de partida';

  @override
  String get onbAnalysingReadyLabel => 'Tu punto de partida está listo';

  @override
  String get onbAnalysingWorking => 'Procesando';

  @override
  String get onbAnalysingReady => 'Listo';

  @override
  String get onbProfileEye => 'Tu perfil de bienestar';

  @override
  String get onbProfileTitle => 'Tu punto de partida';

  @override
  String get onbProfileBody =>
      'Basado en lo que nos contaste hoy. Es un cribado, no un diagnóstico.';

  @override
  String get onbProfileUnavailable =>
      'Ahora mismo no pudimos puntuar tu evaluación. Puedes hacerla cuando quieras desde Evaluar.';

  @override
  String get onbRecsEye => 'Recomendado para ti';

  @override
  String get onbRecsTitle => 'Por dónde te sugerimos empezar';

  @override
  String get onbRecsBody =>
      'Tu plan diario parte de lo que nos contaste. Cada sugerencia explica por qué está ahí.';

  @override
  String get onbRecsGoalBody =>
      'Lo elegiste tú. Tu plan diario lo tiene en cuenta.';

  @override
  String get onbRecsNoGoals =>
      'No elegiste ningún objetivo, así que tu plan empieza con una combinación suave. Cada sugerencia sigue explicando por qué está ahí.';

  @override
  String get onbRoutineEye => 'Tu primera rutina';

  @override
  String onbRoutineTitle(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Un día que cabe en $minutes minutos',
      one: 'Un día que cabe en 1 minuto',
    );
    return '$_temp0';
  }

  @override
  String get onbRoutineLighter => 'Un día más ligero, por ahora';

  @override
  String get onbRoutineBody =>
      'Cambia u omite lo que quieras, cualquier día. Un plan más ligero siempre está a un toque.';

  @override
  String onbRoutineSlotBody(int minutes) {
    return 'Unos $minutes min';
  }

  @override
  String get onbRoutineCta => 'Me parece bien';

  @override
  String get onbRoutineEdit => 'Editar rutina';

  @override
  String get onbRoutineEmpty =>
      'Aún no hay nada planeado. Añade algo pequeño cuando quieras desde Mi bienestar.';

  @override
  String get onbEditRoutineTitle => 'Edita tu primera rutina';

  @override
  String get onbEditRoutineBody =>
      'Quédate con lo que te ayuda. Puedes cambiar u omitir cualquier cosa más tarde, cualquier día.';

  @override
  String get onbDoneEye => 'Todo listo';

  @override
  String get onbDoneTitleShort => 'Todo listo';

  @override
  String onbDoneTitle(String name) {
    return 'Todo listo, $name';
  }

  @override
  String get onbDoneBody =>
      'Tu rutina empieza hoy, y tu acompañante está aquí cuando quieras hablar.';

  @override
  String get onbGoHome => 'Ir al inicio';

  @override
  String get onbChapterAccount => 'Cuenta';

  @override
  String get onbChapterAboutYou => 'Sobre ti';

  @override
  String get onbChapterCheck => 'Chequeo';

  @override
  String get onbChapterPlan => 'Tu plan';

  @override
  String get setupCardTitle => 'Haz Mettafy a tu medida';

  @override
  String get setupCardBody =>
      'Tres partes breves para que las sugerencias encajen contigo. En el orden que quieras, cuando te venga bien.';

  @override
  String get setupAboutTime => 'Unos 2 minutos';

  @override
  String get setupCheckTime => 'Unos 5 minutos';

  @override
  String get setupRoutineTime => 'Aproximadamente 1 minuto';

  @override
  String setupProgress(int done, int total) {
    return '$done de $total hechas';
  }

  @override
  String get setupNotNow => 'Ahora no';

  @override
  String get setupDoneTitle => 'Todo listo';

  @override
  String get setupDoneBody =>
      'Mettafy ya se ajusta a lo que le contaste. Puedes cambiar cualquier cosa en Ajustes.';

  @override
  String get setupGotIt => 'Entendido';

  @override
  String get setupSaved => 'Guardado. Tus sugerencias ya lo tienen en cuenta.';

  @override
  String get profSlotMorning => 'Mañana';

  @override
  String get profSlotMorningDetail => 'Estiramiento suave y un registro';

  @override
  String get profSlotMidday => 'Mediodía';

  @override
  String get profSlotMiddayDetail => 'Una pausa de respiración corta';

  @override
  String get profSlotEvening => 'Noche';

  @override
  String get profSlotEveningDetail => '¿Qué tal ha ido hoy?';

  @override
  String get profSlotWindDown => 'Relajación';

  @override
  String get profSlotWindDownDetail => 'Escaneo corporal para dormir';

  @override
  String get profTopicAppointments => 'Recordatorios de citas';

  @override
  String get profTopicAppointmentsDetail => 'El día antes y 10 minutos antes';

  @override
  String get profTopicResults => 'Resultados listos';

  @override
  String get profTopicResultsDetail =>
      'Cuando una evaluación o un informe esté listo para leer';

  @override
  String get profTopicInsights => 'Repaso semanal';

  @override
  String get profTopicInsightsDetail =>
      'El domingo por la noche, un breve vistazo a tu semana';

  @override
  String get profTopicCompanion => 'Mensajes de tu acompañante';

  @override
  String get profTopicCompanionDetail =>
      'Un aviso ocasional para retomar una conversación';

  @override
  String get profConsentAccountTitle => 'Gestionar mi cuenta';

  @override
  String get profConsentAccountBody =>
      'Guardar mi perfil, registros y resultados para que Mettafy funcione para mí.';

  @override
  String get profConsentPersonalisationTitle => 'Personalizar sugerencias';

  @override
  String get profConsentPersonalisationBody =>
      'Usar mis respuestas y mi actividad para dar forma a rutinas, sugerencias y tendencias.';

  @override
  String get profConsentClinicalTitle => 'Compartir con mi profesional';

  @override
  String profConsentClinicalBody(String pro) {
    return 'Permitir que $pro vea los resultados y resúmenes que yo elija, solo para consultas reservadas.';
  }

  @override
  String get profConsentAiTitle => 'Procesamiento con IA';

  @override
  String get profConsentAiBody =>
      'Permitir que mi acompañante de IA lea mis resultados y registros para responderme. No es profesional de la salud.';

  @override
  String get profConsentAudioTitle => 'Grabación de voz';

  @override
  String get profConsentAudioBody =>
      'Grabar mi voz para los registros por voz. No se conserva salvo que yo lo elija, y entonces se borra a los 7 días.';

  @override
  String get profConsentVideoTitle => 'Grabación de video';

  @override
  String get profConsentVideoBody =>
      'Grabar video para un registro. Solo se usa para esa sesión, nunca se analiza para detectar emociones.';

  @override
  String get profConsentRemindersTitle => 'Recordatorios';

  @override
  String get profConsentRemindersBody =>
      'Enviarme recordatorios suaves para mi rutina y mis citas.';

  @override
  String get profConsentImprovementTitle => 'Ayudar a mejorar Mettafy';

  @override
  String get profConsentImprovementBody =>
      'Usar datos desidentificados y agregados para investigación y para mejorar el producto. Nunca se usan para entrenar modelos con mis datos clínicos o multimedia.';

  @override
  String get profYourProfessional => 'tu profesional';

  @override
  String get profViaOnboarding => 'Configuración inicial';

  @override
  String get profViaSettings => 'Ajustes';

  @override
  String get profViaVoiceCheckIn => 'Registro por voz';

  @override
  String get profViaBooking => 'Reserva';

  @override
  String get profViaCompanion => 'Acompañante';

  @override
  String get profRetRecordings => 'Grabaciones de voz y video';

  @override
  String get profRetRecordingsKept => 'No se conservan salvo que lo elijas';

  @override
  String get profRetRecordingsDetail =>
      'Si conservas una grabación, se borra a los 7 días.';

  @override
  String get profRetConversations => 'Conversaciones con tu acompañante';

  @override
  String get profRetConversationsKept => 'Hasta que las borres';

  @override
  String get profRetConversationsDetail =>
      'Borra una o todas en cualquier momento.';

  @override
  String get profRetCheckIns => 'Registros y ánimo';

  @override
  String get profRetWhileOpen => 'Mientras tu cuenta esté abierta';

  @override
  String get profRetDeletedWithAccount => 'Se borran junto con tu cuenta.';

  @override
  String get profRetScreening => 'Resultados de cribado';

  @override
  String get profRetClinicalNotes => 'Notas clínicas';

  @override
  String get profRetClinicalNotesKept => 'Según exija la ley';

  @override
  String get profRetClinicalNotesDetail =>
      'Las escribe y conserva tu profesional según las normas de historias clínicas.';

  @override
  String get profSeeYou => 'Tú';

  @override
  String get profSeeYouSees => 'Todo lo que hay en tu cuenta.';

  @override
  String get profSeePro => 'Tu profesional';

  @override
  String get profSeeProSees =>
      'Solo lo que compartes para una consulta reservada. El acceso termina cuando dejas de compartir.';

  @override
  String get profSeeProNever =>
      'Lo que hablas con tu acompañante, salvo que compartas un resumen.';

  @override
  String get profSeeAi => 'Acompañante de IA';

  @override
  String get profSeeAiSees =>
      'Tus resultados y registros, mientras el procesamiento con IA esté activado.';

  @override
  String get profSeeAiNever =>
      'Las notas clínicas. Puede leer un plan de cuidado compartido, pero nunca cambiarlo.';

  @override
  String get profSeeAdmins => 'Administración de Mettafy';

  @override
  String get profSeeAdminsSees =>
      'El estado de la cuenta y los eventos de seguridad, para la gobernanza.';

  @override
  String get profSeeAdminsNever =>
      'El contenido de cualquier nota, resultado o conversación.';

  @override
  String get profSeeOthers => 'Empleadores y otras personas';

  @override
  String get profSeeOthersSees => 'Nada sobre ti.';

  @override
  String get profSeeOthersNever => 'Ningún dato individual, nunca.';

  @override
  String get profGrantNothing => 'Nada por ahora';

  @override
  String get profGrantCatScreening => 'resultados de cribado';

  @override
  String get profGrantCatTrends => 'tendencias';

  @override
  String get profGrantCatAiSummaries => 'resúmenes de IA';

  @override
  String get profGrantCatCheckIns => 'registros';

  @override
  String get profGoalSleep => 'Dormir mejor';

  @override
  String get profGoalCalm => 'Sentir más calma';

  @override
  String get profGoalStress => 'Manejar el estrés';

  @override
  String get profGoalMood => 'Mejorar mi ánimo';

  @override
  String get profGoalFocus => 'Concentrarme mejor';

  @override
  String get profGoalHabit => 'Crear un hábito diario';

  @override
  String get profDeviceBrowser => 'Este navegador';

  @override
  String get profDevicePhone => 'Este teléfono';

  @override
  String get profDeviceIos => 'Este iPhone o iPad';

  @override
  String get profDeviceWindows => 'Esta computadora con Windows';

  @override
  String get profDeviceMac => 'Este Mac';

  @override
  String get profDeviceOther => 'Este dispositivo';

  @override
  String get profDeviceActiveNow => 'Activo ahora';

  @override
  String get profTopicAll => 'Todo';

  @override
  String get profTopicSleep => 'Sueño';

  @override
  String get profTopicStress => 'Estrés';

  @override
  String get profTopicMood => 'Ánimo';

  @override
  String get profTopicCare => 'Recibir atención';

  @override
  String get profTopicPrivacy => 'Privacidad';

  @override
  String get profGuideSleepTitle => 'Por qué relajarse lleva tiempo';

  @override
  String get profGuideSleepSummary =>
      'Qué ocurre en la hora antes de dormir, y tres pequeñas formas de ayudar.';

  @override
  String get profGuideSleepBody1 =>
      'Tu cuerpo empieza a prepararse para dormir mucho antes de que te acuestes. Las pantallas brillantes, los mensajes del trabajo y los pensamientos acelerados pueden retrasar ese proceso.';

  @override
  String get profGuideSleepBody2 =>
      'Prueba a fijar una hora para relajarte, baja las luces a partir de entonces y haz un breve escaneo corporal cuando estés en la cama.';

  @override
  String get profGuideSleepBody3 =>
      'Si los problemas de sueño duran varias semanas o afectan a tus días, habla con un profesional.';

  @override
  String get profGuideStressTitle => 'El estrés: qué es y qué ayuda';

  @override
  String get profGuideStressSummary =>
      'El estrés es una respuesta normal. Así puedes notarlo pronto y reducirlo.';

  @override
  String get profGuideStressBody1 =>
      'Los momentos breves de estrés nos ayudan a actuar. Cuando se queda activado, el sueño, el ánimo y la concentración pueden resentirse.';

  @override
  String get profGuideStressBody2 =>
      'Respirar despacio alargando la exhalación, dar un paseo corto o ponerle nombre a lo que sientes puede reducirlo en minutos.';

  @override
  String get profGuideLowTitle => 'Los días bajos y cómo afrontarlos';

  @override
  String get profGuideLowSummary =>
      'Pequeños pasos para los días en que todo pesa.';

  @override
  String get profGuideLowBody1 =>
      'En un día bajo, apunta a algo pequeño: un vaso de agua, un mensaje a alguien querido, cinco minutos al aire libre.';

  @override
  String get profGuideLowBody2 =>
      'Si el ánimo bajo dura la mayoría de los días durante dos semanas o más, un profesional puede ayudarte.';

  @override
  String get profGuideChooseTitle => 'Elegir a un profesional';

  @override
  String get profGuideChooseSummary =>
      '¿Psiquiatra, psicólogo o profesional de orientación? Qué hace cada uno y cómo elegir.';

  @override
  String get profGuideChooseBody1 =>
      'Los psiquiatras son profesionales de la medicina que pueden diagnosticar y recetar. Los psicólogos y los profesionales de orientación ofrecen terapias conversacionales.';

  @override
  String get profGuideChooseBody2 =>
      'Puedes filtrar por idioma, horario y modalidad, y cambiar de profesional cuando quieras.';

  @override
  String get profGuideScreeningTitle => 'Qué significa un resultado de cribado';

  @override
  String get profGuideScreeningSummary =>
      'Un resultado de cribado es un punto de partida para una conversación, no un diagnóstico.';

  @override
  String get profGuideScreeningBody1 =>
      'Los cuestionarios señalan áreas que merecen atención. Solo un profesional cualificado puede hacer un diagnóstico.';

  @override
  String get profGuideScreeningBody2 =>
      'Los resultados se muestran en rangos neutrales y tú decides quién los ve.';

  @override
  String get profGuideDataTitle => 'Tus datos, tu decisión';

  @override
  String get profGuideDataSummary =>
      'Qué guarda Mettafy, durante cuánto tiempo y cómo llevártelo.';

  @override
  String get profGuideDataBody1 =>
      'Cada uso de tus datos tiene su propio consentimiento, y puedes desactivar cualquiera de los opcionales.';

  @override
  String get profGuideDataBody2 =>
      'Exporta una copia o solicita la eliminación en Ajustes, Privacidad y datos.';

  @override
  String get profFaqTherapyQ => '¿Mettafy sustituye a la terapia?';

  @override
  String get profFaqTherapyA =>
      'No. Mettafy apoya tu bienestar en el día a día y te ayuda a contactar con profesionales cualificados. No diagnostica ni trata.';

  @override
  String get profFaqClinicianQ =>
      '¿Tu acompañante de IA es profesional de la salud?';

  @override
  String get profFaqClinicianA =>
      'No. Tu acompañante es una IA. Puede ayudarte a reflexionar y a encontrar actividades, y te indicará a personas cuando eso pueda ayudarte.';

  @override
  String get profFaqWatchQ => '¿Alguien vigila mis conversaciones?';

  @override
  String get profFaqWatchA =>
      'Nadie supervisa tus conversaciones en tiempo real. Mettafy no es un servicio de emergencias. Si necesitas ayuda urgente, usa Ayuda ya.';

  @override
  String get profFaqResultsQ => '¿Quién puede ver mis resultados?';

  @override
  String get profFaqResultsA =>
      'Solo tú, a menos que decidas compartirlos con un profesional para una consulta reservada. Puedes dejar de compartirlos en cualquier momento.';

  @override
  String get profFaqCrisisQ => '¿El apoyo en crisis forma parte de Pro?';

  @override
  String get profFaqCrisisA =>
      'No. Ayuda ya, las líneas de crisis y los ejercicios de anclaje son gratis para todas las personas, siempre.';

  @override
  String get profFaqDeleteQ => '¿Cómo borro mis datos?';

  @override
  String get profFaqDeleteA =>
      'Ve a Ajustes, Privacidad y datos. Las grabaciones, las conversaciones y los resultados se pueden borrar cada uno en un solo paso, o puedes borrar toda tu cuenta.';

  @override
  String get profProfileTitle => 'Perfil';

  @override
  String get profSettingsTitle => 'Ajustes';

  @override
  String get profDisclaimer =>
      'Mettafy apoya tu bienestar. No hace diagnósticos.';

  @override
  String get profResourcesTitle => 'Recursos';

  @override
  String get profResourcesSubtitle =>
      'Guías, respuestas y personas a las que llamar.';

  @override
  String get profGuidesHeader => 'Guías';

  @override
  String get profCommonQuestions => 'Preguntas frecuentes';

  @override
  String profAccountCardLabel(String name) {
    return 'Cuenta, $name';
  }

  @override
  String get profGroupAccount => 'Cuenta';

  @override
  String get profPlanProSubtitle => 'Mettafy Pro. Ayuda ya siempre es gratis';

  @override
  String get profPlanFreeSubtitle =>
      'Plan gratuito. Ayuda ya siempre es gratis';

  @override
  String get profGroupPrivacy => 'Privacidad';

  @override
  String get profGroupPreferences => 'Preferencias';

  @override
  String get profAppearance => 'Apariencia';

  @override
  String get profGroupSupport => 'Soporte';

  @override
  String get profHelpNow => 'Ayuda ya';

  @override
  String get profHelpNowSubtitle =>
      'Líneas de crisis y anclaje. Siempre gratis.';

  @override
  String get profSecAccount => 'Cuenta';

  @override
  String get profSecAccountSub =>
      'Nombre, correo, inicio de sesión y dispositivos';

  @override
  String get profSecAccountIntro =>
      'Los datos que te identifican y los dispositivos con sesión iniciada.';

  @override
  String get profSecNotifications => 'Notificaciones';

  @override
  String get profSecNotificationsSub =>
      'Recordatorios, horas de silencio, pausar todo';

  @override
  String get profSecNotificationsIntro =>
      'Elige cuándo puede avisarte Mettafy. Las notificaciones nunca muestran resultados, nombres de profesionales ni texto de conversaciones en la pantalla de bloqueo.';

  @override
  String get profSecPrivacy => 'Privacidad y datos';

  @override
  String get profSecPrivacySub =>
      'Acceso, exportación, eliminación y conservación';

  @override
  String get profSecPrivacyIntro =>
      'Tus datos son tuyos. Mira qué guardamos, llévate una copia o pídenos que los borremos.';

  @override
  String get profSecConsents => 'Consentimientos';

  @override
  String get profSecConsentsSub => 'Qué aceptaste, cuándo y cómo cambiarlo';

  @override
  String get profSecConsentsIntro =>
      'Cada uso de tus datos tiene su propio consentimiento. Los opcionales se pueden desactivar en cualquier momento, y cada cambio queda registrado.';

  @override
  String get profSecAccessibility => 'Accesibilidad';

  @override
  String get profSecAccessibilitySub =>
      'Tamaño del texto, movimiento, subtítulos, contraste';

  @override
  String get profSecAccessibilityIntro =>
      'Haz que Mettafy sea más fácil de leer, oír y usar. Los ajustes de tu dispositivo también se respetan siempre.';

  @override
  String get profSecSubscription => 'Suscripción';

  @override
  String get profSecSubscriptionSub => 'Tu plan. Ayuda ya siempre es gratis';

  @override
  String get profSecSubscriptionIntro =>
      'Elige el plan que te convenga. El apoyo de seguridad nunca forma parte de un plan.';

  @override
  String get profSecLanguage => 'Idioma';

  @override
  String get profSecLanguageSub => 'El idioma en que habla Mettafy';

  @override
  String get profSecLanguageIntro =>
      'El contenido que aún no está traducido se muestra en inglés.';

  @override
  String get profSecAppearance => 'Apariencia';

  @override
  String get profSecAppearanceSub => 'Claro, oscuro o igual que tu dispositivo';

  @override
  String get profSecAppearanceIntro =>
      'El modo oscuro es un tema completo, no una inversión de colores.';

  @override
  String get profSecHelp => 'Ayuda y legal';

  @override
  String get profSecHelpSub => 'Soporte, condiciones y aviso de privacidad';

  @override
  String get profSecHelpIntro =>
      'Respuestas, personas con quienes hablar y los documentos que rigen Mettafy.';

  @override
  String get profSaveIdle =>
      'Guardado en tu cuenta, en todos tus dispositivos.';

  @override
  String get profSaveSaving => 'Guardando…';

  @override
  String get profSaveSaved => 'Guardado en tu cuenta.';

  @override
  String get profSaveFailed =>
      'Aún no se guardó en tu cuenta. Se sigue aplicando en este dispositivo; vuelve a cambiarlo cuando tengas conexión.';

  @override
  String get profSearchGuides => 'Buscar guías';

  @override
  String get profA11yTextSize => 'Tamaño del texto';

  @override
  String profPercent(int percent) {
    return '$percent %';
  }

  @override
  String profPercentSpoken(int percent) {
    return '$percent por ciento';
  }

  @override
  String profA11yScaleNote(int percent) {
    return '$percent %. Se suma al tamaño de texto de tu dispositivo.';
  }

  @override
  String profA11yScaleNoteDefault(int percent) {
    return '$percent % · predeterminado. Se suma al tamaño de texto de tu dispositivo.';
  }

  @override
  String get profA11yMotion => 'Movimiento';

  @override
  String get profA11yReduceMotion => 'Reducir movimiento';

  @override
  String get profA11yReduceMotionSystem =>
      'Está activado en los ajustes de tu dispositivo, así que Mettafy ya se mantiene sin movimiento.';

  @override
  String get profA11yReduceMotionBody =>
      'Detiene las animaciones en bucle y cambia los deslizamientos por fundidos suaves.';

  @override
  String get profA11yBreathCount => 'Contar respiraciones en pantalla';

  @override
  String get profA11yBreathCountBody =>
      'Un conteo visual junto al círculo de respiración.';

  @override
  String get profA11yHearing => 'Audición';

  @override
  String get profA11yCaptions => 'Subtítulos activados por defecto';

  @override
  String get profA11yCaptionsBody =>
      'En todas las sesiones de video y grabaciones de consultas.';

  @override
  String get profA11yTranscripts => 'Mostrar transcripciones';

  @override
  String get profA11yTranscriptsBody =>
      'Una transcripción legible debajo de cada sesión de audio.';

  @override
  String get profA11ySeeing => 'Vista y tacto';

  @override
  String get profA11yContrast => 'Alto contraste';

  @override
  String get profA11yContrastBody =>
      'Bordes y texto más marcados. El color nunca transmite significado por sí solo.';

  @override
  String get profA11yHaptics => 'Vibración';

  @override
  String get profA11yHapticsBody =>
      'Vibración suave para las indicaciones de respiración y las confirmaciones.';

  @override
  String get profA11yScreenReaders =>
      'Mettafy funciona con TalkBack, VoiceOver y navegación por teclado. Cada control tiene una etiqueta y un indicador de foco visible.';

  @override
  String profA11yPreviewLabel(int percent) {
    return 'Vista previa al $percent por ciento';
  }

  @override
  String get profA11yPreview => 'VISTA PREVIA';

  @override
  String get profA11yPreviewTitle => 'Noches más tranquilas';

  @override
  String get profA11yPreviewBody =>
      'Hiciste tu registro 5 de los últimos 7 días, y relajarte te está llevando menos tiempo.';

  @override
  String get profErrorGeneric => 'Algo salió mal. Inténtalo de nuevo.';

  @override
  String get profYourDetails => 'Tus datos';

  @override
  String get profChangePassword => 'Cambiar contraseña';

  @override
  String get profTwoStepSetupTitle => 'Configurar la verificación en dos pasos';

  @override
  String get profNameRequired => 'Dinos cómo llamarte';

  @override
  String get profDetailsSaved => 'Datos guardados';

  @override
  String get profCallYouLabel => '¿Cómo quieres que te llamemos?';

  @override
  String get profFullName => 'Nombre completo';

  @override
  String get profFullNameHelper =>
      'Se muestra al profesional con quien reserves.';

  @override
  String get profChangeEmailNote =>
      'Para cambiar tu correo, contacta con soporte.';

  @override
  String get profSave => 'Guardar';

  @override
  String get profCurrentPasswordRequired => 'Escribe tu contraseña actual';

  @override
  String get profPasswordRule =>
      'Al menos 12 caracteres. Una frase corta funciona bien.';

  @override
  String get profPasswordsDiffer => 'Las dos contraseñas nuevas no coinciden';

  @override
  String get profPasswordChanged => 'Contraseña cambiada';

  @override
  String get profCurrentPassword => 'Contraseña actual';

  @override
  String get profNewPassword => 'Contraseña nueva';

  @override
  String get profNewPasswordAgain => 'Repite la contraseña nueva';

  @override
  String get profCodeRequired => 'Escribe el código de 6 dígitos';

  @override
  String get profTwoStepOn => 'La verificación en dos pasos está activada';

  @override
  String get profTwoStepLoadError => 'No pudimos iniciar la configuración';

  @override
  String get profTwoStepStep1 =>
      '1. En una app de autenticación (como Google Authenticator o Microsoft Authenticator), añade una cuenta y elige introducir una clave de configuración.';

  @override
  String get profSetupKeyCaption => 'Clave de configuración · Mettafy';

  @override
  String profSetupKeyLabel(String key) {
    return 'Clave de configuración $key';
  }

  @override
  String get profCopySetupKey => 'Copiar clave de configuración';

  @override
  String get profKeyCopied => 'Clave copiada';

  @override
  String get profTwoStepTimeBased =>
      'Si te lo pregunta, elige \"basada en el tiempo\". Mantén esta clave en privado.';

  @override
  String get profTwoStepStep2 =>
      '2. Escribe el código de 6 dígitos que muestra la app.';

  @override
  String get profCode => 'Código';

  @override
  String get profChecking => 'Comprobando…';

  @override
  String get profTurnOn => 'Activar';

  @override
  String get profConsentsLoadError => 'No pudimos cargar tus consentimientos';

  @override
  String get profCheckConnection => 'Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get profConsentsIntro =>
      'Desactivar un consentimiento detiene ese uso a partir de ahora. No borra lo que ya está guardado; puedes hacerlo en Privacidad y datos.';

  @override
  String get profAuditTrail => 'Registro de auditoría';

  @override
  String get profAuditTrailBody =>
      'Cada decisión que has tomado, de la más reciente a la más antigua.';

  @override
  String get profShowFewer => 'Mostrar menos';

  @override
  String profShowAllChanges(int count) {
    return 'Mostrar los $count cambios';
  }

  @override
  String get profConsentOffPersonalisation =>
      'Las sugerencias y rutinas dejarán de adaptarse a ti, y las tendencias dejarán de actualizarse. Tu rutina se queda como está.';

  @override
  String profConsentOffClinical(String pro) {
    return '$pro ya no verá nada de lo que compartiste. Tu cita sigue reservada.';
  }

  @override
  String get profConsentOffAi =>
      'Tu acompañante dejará de leer tus resultados y registros. Aún puede hablar contigo en términos generales.';

  @override
  String get profConsentOffAudio =>
      'Los registros por voz no estarán disponibles. Siempre puedes escribir.';

  @override
  String get profConsentOffVideo =>
      'Los registros en video no estarán disponibles. Nada más cambia.';

  @override
  String get profConsentOffReminders =>
      'Mettafy dejará de enviarte recordatorios. Las confirmaciones de reserva siguen llegando por correo.';

  @override
  String get profConsentOffImprovement =>
      'Tus datos desidentificados ya no se usarán para investigación ni para mejorar Mettafy.';

  @override
  String profConsentTurnOffTitle(String consent) {
    return '¿Desactivar «$consent»?';
  }

  @override
  String get profTurnOff => 'Desactivar';

  @override
  String get profKeepOn => 'Mantener activado';

  @override
  String profConsentTurnedOnToast(String consent) {
    return '«$consent» activado. Queda anotado en tu registro de auditoría.';
  }

  @override
  String profConsentTurnedOffToast(String consent) {
    return '«$consent» desactivado. Queda anotado en tu registro de auditoría.';
  }

  @override
  String get profRequired => 'Obligatorio';

  @override
  String get profStatusOn => 'Activado';

  @override
  String get profStatusOff => 'Desactivado';

  @override
  String profStatusOnSince(String stamp, String via) {
    return 'Activado desde $stamp · $via';
  }

  @override
  String profStatusOffSince(String stamp, String via) {
    return 'Desactivado desde $stamp · $via';
  }

  @override
  String profHideHistoryOf(String consent) {
    return 'Ocultar historial de «$consent»';
  }

  @override
  String profShowHistoryOf(String consent) {
    return 'Mostrar historial de «$consent»';
  }

  @override
  String get profHistory => 'Historial';

  @override
  String get profConsentRequiredNote =>
      'Es necesario mientras tengas una cuenta. Para retirarlo, borra tu cuenta en Privacidad y datos.';

  @override
  String get profTurnedOn => 'Activado';

  @override
  String get profTurnedOff => 'Desactivado';

  @override
  String profConsentTurnedOn(String consent) {
    return '«$consent» activado';
  }

  @override
  String profConsentTurnedOff(String consent) {
    return '«$consent» desactivado';
  }

  @override
  String profStampVia(String stamp, String via) {
    return '$stamp · $via';
  }

  @override
  String get profPauseAll => 'Pausar todos los recordatorios';

  @override
  String get profPauseAllOn =>
      'En pausa hasta que los vuelvas a activar. Las confirmaciones de reserva siguen llegando por correo.';

  @override
  String get profPauseAllOff =>
      'Tómate un descanso de todos los avisos. No se pierde nada.';

  @override
  String get profRoutineReminders => 'Recordatorios de la rutina';

  @override
  String get profRoutineRemindersBody =>
      'Un aviso suave por cada parte de tu día.';

  @override
  String profSlotReminder(String slot) {
    return 'Recordatorio: $slot';
  }

  @override
  String get profOtherNotifications => 'Otras notificaciones';

  @override
  String get profQuietHours => 'Horas de silencio';

  @override
  String get profQuietHoursBody => 'Sin recordatorios entre estas horas.';

  @override
  String get profQuietFrom => 'Desde';

  @override
  String get profQuietStart => 'Inicio de las horas de silencio';

  @override
  String get profQuietUntil => 'Hasta';

  @override
  String get profQuietEnd => 'Fin de las horas de silencio';

  @override
  String get profLockScreenNote =>
      'Las notificaciones nunca muestran resultados, nombres de profesionales ni texto de conversaciones en la pantalla de bloqueo.';

  @override
  String profSlotTimeLabel(String slot, String time) {
    return 'Hora del recordatorio de $slot, $time. Cambiar';
  }

  @override
  String get profOwnDataTitle => 'Tus datos son tuyos';

  @override
  String get profOwnDataBody =>
      'Un profesional solo ve tus resultados después de que los compartas para una consulta reservada, y pierde el acceso cuando dejas de compartirlos.';

  @override
  String get profRequestsLoadError =>
      'No pudimos cargar tus solicitudes de datos';

  @override
  String get profYourData => 'Tus datos';

  @override
  String get profSeeWhatWeHold => 'Ver qué guardamos';

  @override
  String get profSeeWhatWeHoldSub => 'Cada tipo de dato de tu cuenta';

  @override
  String get profManageConsents => 'Gestionar consentimientos';

  @override
  String get profManageConsentsSub =>
      'Activa o desactiva cada uso de tus datos';

  @override
  String get profDeleteOneStep => 'Borrar en un solo paso';

  @override
  String get profDeleteOneStepBody =>
      'Cada uno de estos se borra ahora, de este dispositivo y de nuestros servidores.';

  @override
  String get profKeptRecordings => 'Grabaciones conservadas';

  @override
  String profDeleteRecordingsSub(String summary) {
    return '$summary. Los resúmenes de los registros se conservan';
  }

  @override
  String get profEverySavedConversation => 'Todas las conversaciones guardadas';

  @override
  String get profEveryResult => 'Todos los resultados';

  @override
  String profDeleteResultsSub(String summary) {
    return '$summary. Las copias compartidas también se retiran';
  }

  @override
  String get profDeletionRequested => 'Eliminación solicitada';

  @override
  String get profDeleteAccountData => 'Borrar mi cuenta y mis datos';

  @override
  String profCancelBefore(String date) {
    return 'Puedes cancelarlo en cualquier momento antes del $date';
  }

  @override
  String get profDeleteAccountDataSub =>
      'Se completa 30 días después de pedirlo, salvo que lo canceles';

  @override
  String get profDeleteConfirmTitle => '¿Borrar tu cuenta y tus datos?';

  @override
  String get profDeleteConfirmBody =>
      'Eliminaremos tu cuenta dentro de 30 días. Hasta entonces puedes iniciar sesión y cancelarlo. Después, tus datos saldrán de Mettafy hacia un almacenamiento seguro: inicia sesión con el mismo correo y contraseña para recuperarlos, o pídenos que los borremos para siempre.';

  @override
  String get profRequestDeletion => 'Solicitar eliminación';

  @override
  String get profKeepMyAccount => 'Conservar mi cuenta';

  @override
  String get profDeletionRequestedToast =>
      'Eliminación solicitada. Inicia sesión en los próximos 30 días para cancelarla.';

  @override
  String get profWhatWeHold => 'Qué guardamos';

  @override
  String get profLoadErrorThis => 'No pudimos cargar esto';

  @override
  String get profWhatWeHoldNote =>
      'Exporta una copia para ver el contenido. Nada de esto se usa para entrenar modelos de IA.';

  @override
  String get profYourExport => 'Tu exportación';

  @override
  String profExportCopied(int kb) {
    return 'Una copia de tus datos (JSON, $kb KB) está en tu portapapeles. Pégala en un archivo para guardarla.';
  }

  @override
  String get profNotIncludedYet => 'Aún no incluido';

  @override
  String get profDone => 'Listo';

  @override
  String get profExportCopy => 'Exportar una copia';

  @override
  String get profExportCopySub => 'Un archivo con todo lo que hay en tu cuenta';

  @override
  String get profExportRequested => 'Exportación solicitada';

  @override
  String get profExportPreparing => 'Preparando tu exportación';

  @override
  String profExportPreparingSub(String date) {
    return 'Solicitada el $date. Toca para comprobar si está lista.';
  }

  @override
  String get profCancel => 'Cancelar';

  @override
  String get profCancelExport => 'Cancelar exportación';

  @override
  String get profExportCancelled => 'Exportación cancelada';

  @override
  String get profExportReady => 'Tu exportación está lista';

  @override
  String get profExportAvailable7 => 'Disponible durante 7 días';

  @override
  String profExportAvailableUntil(String date) {
    return 'Disponible hasta el $date';
  }

  @override
  String get profRemove => 'Quitar';

  @override
  String get profRemoveExport => 'Quitar esta exportación';

  @override
  String get profExportRemoved => 'Exportación quitada';

  @override
  String get profDownload => 'Descargar';

  @override
  String profDeleteWhatTitle(String what) {
    return '¿Borrar: $what?';
  }

  @override
  String get profDeleteWhatBody =>
      'Esto no se puede deshacer. Todo lo demás se queda como está.';

  @override
  String get profDelete => 'Borrar';

  @override
  String profDeletedToast(String what) {
    return 'Borrado: $what';
  }

  @override
  String get profDeleting => 'Borrando…';

  @override
  String profDeleteWhatLabel(String what) {
    return 'Borrar: $what';
  }

  @override
  String get profDeletionCancelled =>
      'Eliminación cancelada. No se borró nada.';

  @override
  String profDeletionPendingTitle(String date) {
    return 'Tu cuenta se borrará el $date';
  }

  @override
  String get profDeletionPendingBody =>
      'Hasta entonces todo funciona con normalidad. Cancélalo si cambias de opinión.';

  @override
  String get profCancelDeletion => 'Cancelar la solicitud de eliminación';

  @override
  String get profRetentionTitle => 'Cuánto tiempo guardamos las cosas';

  @override
  String get profWhoSeesTitle => 'Quién puede ver qué';

  @override
  String profSees(String what) {
    return 'Ve: $what';
  }

  @override
  String profNever(String what) {
    return 'Nunca: $what';
  }

  @override
  String get profNoGrants =>
      'Ahora mismo ningún profesional puede ver nada tuyo.';

  @override
  String get profGrantPaused =>
      'En pausa. Compartir con profesionales está desactivado en Consentimientos';

  @override
  String profGrantSees(String categories) {
    return 'Ve $categories';
  }

  @override
  String profGrantSeesUntil(String categories, String date) {
    return 'Ve $categories · hasta el $date';
  }

  @override
  String get profGrantsError =>
      'No pudimos comprobar quién tiene acceso. Reintentar';

  @override
  String get profFreePlan => 'Plan gratuito';

  @override
  String profSince(String date) {
    return 'Desde $date';
  }

  @override
  String get profEditProfile => 'Editar perfil';

  @override
  String get profPrivacyButton => 'Privacidad';

  @override
  String get profYourGoals => 'Tus metas';

  @override
  String get profEdit => 'Editar';

  @override
  String get profGoalsBody => 'Dan forma a tu rutina y a tus sugerencias.';

  @override
  String get profGoalsEmpty =>
      'No has elegido metas. Las sugerencias seguirán siendo generales hasta que elijas una.';

  @override
  String get profGoalsSheetTitle => '¿De qué te gustaría tener más?';

  @override
  String get profGoalsSheetBody =>
      'Elige todas las que encajen. Esto da forma a tu rutina.';

  @override
  String get profYourCare => 'Tu atención';

  @override
  String get profAppointments => 'Citas';

  @override
  String get profNothingBooked => 'Nada reservado';

  @override
  String profNextAppointment(String day, String time, String name) {
    return '$day, $time con $name';
  }

  @override
  String get profCarePlan => 'Plan de cuidado';

  @override
  String get profCarePlanNone =>
      'Tu profesional puede compartir uno después de una consulta';

  @override
  String profSharedBy(String name) {
    return 'Compartido por $name';
  }

  @override
  String get profFindProfessional => 'Buscar profesional';

  @override
  String get profFindProfessionalSub =>
      'Psiquiatras, psicólogos y profesionales de orientación';

  @override
  String get profMore => 'Más';

  @override
  String get profResourcesLinkSub => 'Guías, preguntas y líneas de crisis';

  @override
  String get profSettingsLinkSub =>
      'Cuenta, privacidad, notificaciones, accesibilidad';

  @override
  String get profSignOut => 'Cerrar sesión';

  @override
  String get profSignOutTitle => '¿Cerrar sesión en Mettafy?';

  @override
  String get profSignOutBody =>
      'Todo sigue guardado en tu cuenta. Ayuda ya funciona sin iniciar sesión.';

  @override
  String get profNeedHelpNow => '¿Necesitas ayuda ahora mismo?';

  @override
  String get profFreeOnEveryPlan => 'Gratis en todos los planes, siempre.';

  @override
  String profCrisisLine(String name, String number) {
    return '$name · $number';
  }

  @override
  String profCallLine(String name, String number) {
    return 'Llamar a $name, $number';
  }

  @override
  String get profOpenHelpNow => 'Abrir Ayuda ya';

  @override
  String profGuideLabel(String title, int minutes) {
    return '$title. $minutes minutos de lectura.';
  }

  @override
  String profMinRead(int minutes) {
    return '$minutes min de lectura';
  }

  @override
  String get profNotMedicalAdvice => 'Información general, no consejo médico.';

  @override
  String get profClose => 'Cerrar';

  @override
  String get profNoGuidesTitle => 'Ninguna guía coincide';

  @override
  String get profNoGuidesBody =>
      'Prueba con otra palabra o tema. Ayuda ya siempre está a un toque.';

  @override
  String get profClearSearch => 'Borrar búsqueda';

  @override
  String get profCancelProTitle => '¿Cancelar Mettafy Pro?';

  @override
  String get profCancelProNoRenew => 'Tu plan no se renovará.';

  @override
  String profCancelProBody(String date) {
    return 'Pro sigue activo hasta el $date; después tu cuenta pasa al plan gratuito. No se borra nada, y la ayuda en crisis sigue siendo gratuita.';
  }

  @override
  String get profKeepPro => 'Mantener Pro';

  @override
  String get profCancelPro => 'Cancelar Pro';

  @override
  String get profProCancelled => 'Pro cancelado';

  @override
  String profProCancelledUntil(String date) {
    return 'Pro cancelado. Sigue activo hasta el $date.';
  }

  @override
  String get profCrisisFreeTitle => 'La ayuda en crisis siempre es gratuita';

  @override
  String get profCrisisFreeBody =>
      'Ayuda ya, las líneas de crisis y los ejercicios de anclaje nunca requieren suscripción, con cualquier plan, con o sin sesión iniciada. Los registros, tus citas y exportar o borrar tus datos tampoco dependen nunca de Pro.';

  @override
  String profYearlySave(int percent) {
    return 'Anual · ahorra un $percent %';
  }

  @override
  String get profYearly => 'Anual';

  @override
  String get profMonthly => 'Mensual';

  @override
  String get profPlanFree => 'Gratis';

  @override
  String get profPerAlways => 'siempre';

  @override
  String get profPerYear => 'al año';

  @override
  String get profPerMonth => 'al mes';

  @override
  String profAboutPerMonth(String amount) {
    return 'Unos $amount al mes';
  }

  @override
  String profYouSaveVsMonthly(String amount) {
    return 'Ahorras $amount en comparación con el plan mensual';
  }

  @override
  String profYouSaveVs12(String amount, String monthly) {
    return 'Ahorras $amount en comparación con 12 × $monthly';
  }

  @override
  String get profPrepaidNote => 'Prepago: no se renueva solo.';

  @override
  String get profPaymentsUnavailable =>
      'Los pagos no están disponibles ahora mismo.';

  @override
  String profAddMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months meses',
      one: '1 mes',
    );
    return 'Añadir $_temp0';
  }

  @override
  String get profGetProYearly => 'Obtener Pro anual';

  @override
  String get profGetProMonthly => 'Obtener Pro mensual';

  @override
  String get profConsultSeparate => 'Las consultas son aparte';

  @override
  String profConsultSubPro(String percent) {
    return 'Se pagan por reserva. Pro descuenta un $percent %; el profesional sigue cobrando su tarifa completa.';
  }

  @override
  String profConsultSubFree(String percent) {
    return 'Se pagan por reserva, con cualquier plan. Pro descuenta un $percent %.';
  }

  @override
  String profEndsRenewYearly(String date) {
    return 'Termina el $date · Renovar anual';
  }

  @override
  String profEndsRenewMonthly(String date) {
    return 'Termina el $date · Renovar mensual';
  }

  @override
  String profPlanEndsAsChosen(String date) {
    return 'Tu plan termina el $date, como elegiste.';
  }

  @override
  String profRenewingAdds(int months, String date, String percent) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months meses',
      one: '1 mes',
    );
    return 'Renovar añade $_temp0 a partir del $date y mantiene el $percent % de descuento en consultas. En cualquier caso, no pierdes nada de lo que has guardado.';
  }

  @override
  String profRenewYearlyPrice(String price) {
    return 'Renovar anual · $price';
  }

  @override
  String profRenewMonthlyPrice(String price) {
    return 'Renovar mensual · $price';
  }

  @override
  String profProCancelledStatus(String date) {
    return 'Cancelado. Pro sigue activo hasta el $date; después tu cuenta pasa al plan gratuito.';
  }

  @override
  String profPaidUntilYearly(String date) {
    return 'Pagado hasta el $date (plan anual). No se renueva solo; añade tiempo cuando quieras.';
  }

  @override
  String profPaidUntilMonthly(String date) {
    return 'Pagado hasta el $date (plan mensual). No se renueva solo; añade tiempo cuando quieras.';
  }

  @override
  String get profBillingHistory => 'Historial de facturación';

  @override
  String get profNoPayments =>
      'Aún no hay pagos. Aquí aparecen los recibos de Pro y de las consultas.';

  @override
  String profReceipt(String id) {
    return 'Recibo $id';
  }

  @override
  String get profDemoNoMoney => 'prueba, no se movió dinero';

  @override
  String get profStatusPaid => 'Pagado';

  @override
  String get profStatusRefunded => 'Reembolsado';

  @override
  String get profStatusFailed => 'Fallido';

  @override
  String get profStatusPending => 'En confirmación';

  @override
  String get profYourPlan => 'Tu plan';

  @override
  String get profMoreSupport => 'Más apoyo';

  @override
  String get profProfileWebSubtitle =>
      'Tus datos, tus metas y todo lo relacionado con tu atención.';

  @override
  String get profResourcesWebSubtitle =>
      'Guías revisadas por profesionales clínicos, respuestas a preguntas frecuentes y personas a las que llamar.';

  @override
  String get profHelpNowAlwaysFree => 'Ayuda ya, siempre gratis';

  @override
  String get profSettingsWebSubtitle =>
      'Tu cuenta, tu privacidad y cómo funciona Mettafy para ti.';

  @override
  String get profDetailName => 'Nombre';

  @override
  String get profDetailEmail => 'Correo';

  @override
  String get profDetailPhone => 'Teléfono';

  @override
  String get profDetailAge => 'Edad';

  @override
  String get profNotAdded => 'Sin añadir';

  @override
  String get profAgeConfirmed => 'Persona adulta, 18 años o más (confirmado)';

  @override
  String get profAgeNotConfirmed => 'Sin confirmar';

  @override
  String get profMemberSince => 'Miembro desde';

  @override
  String get profSignInSecurity => 'Inicio de sesión y seguridad';

  @override
  String get profTwoStep => 'Verificación en dos pasos';

  @override
  String get profTwoStepOnBody =>
      'Activada. Te pedimos un código de tu app de autenticación al iniciar sesión.';

  @override
  String get profTwoStepOffBody =>
      'Pedir un código de una app de autenticación al iniciar sesión.';

  @override
  String get profTwoStepOffToast =>
      'Para desactivar la verificación en dos pasos, contacta con soporte. Mantiene tu cuenta más segura.';

  @override
  String get profAppLock => 'Bloquear tras inactividad';

  @override
  String get profAppLockBody =>
      'Pedir tu huella o PIN tras 5 minutos sin usar la app.';

  @override
  String get profBlurPreview => 'Ocultar en el selector de apps';

  @override
  String get profBlurPreviewBody => 'Difuminar Mettafy cuando cambias de app.';

  @override
  String get profSignedInDevices => 'Dispositivos con sesión iniciada';

  @override
  String get profThisDevice => 'Este dispositivo';

  @override
  String get profDeleteAccount => 'Borrar cuenta';

  @override
  String get profDeleteAccountSub =>
      'Solicitar la eliminación de tu cuenta y tus datos';

  @override
  String get profThemeLight => 'Claro';

  @override
  String get profThemeLightBody => 'Superficies luminosas, para el día';

  @override
  String get profThemeDark => 'Oscuro';

  @override
  String get profThemeDarkBody =>
      'Superficies oscuras escalonadas, más cómodas de noche';

  @override
  String get profThemeMatchDevice => 'Igual que mi dispositivo';

  @override
  String get profThemeMatchDeviceBody =>
      'Sigue el ajuste de tu teléfono o computadora';

  @override
  String get profThemeSystem => 'Sistema';

  @override
  String profOpensHere(String what) {
    return '$what se abre aquí';
  }

  @override
  String get profGuidesAndQuestions => 'Guías y preguntas';

  @override
  String get profGuidesAndQuestionsSub =>
      'Artículos, respuestas y recursos de crisis';

  @override
  String get profContactSupport => 'Contactar con soporte';

  @override
  String get profContactSupportSub => 'Solemos responder en un día hábil';

  @override
  String get profReportProblem => 'Informar de un problema';

  @override
  String get profLegal => 'Legal';

  @override
  String get profTerms => 'Condiciones de uso';

  @override
  String get profPrivacyNotice => 'Aviso de privacidad';

  @override
  String get profClinicalSafety => 'Declaración de seguridad clínica';

  @override
  String get profLicences => 'Licencias de código abierto';

  @override
  String profVersion(String version) {
    return 'Versión $version';
  }

  @override
  String get safetyEmergencyServicesName => 'Servicios de emergencia';

  @override
  String get safetyEmergencyServicesDetail =>
      'Si estás en peligro ahora, o crees que podrías actuar según pensamientos de hacerte daño.';

  @override
  String get safetyCrisisLineDetail =>
      'Apoyo gratuito y confidencial de profesionales de orientación capacitados, a cargo del Gobierno de la India. Habla en tu propio idioma.';

  @override
  String safetyCallNumber(String number) {
    return 'Llamar al $number';
  }

  @override
  String get safetyTrustedMessage =>
      'No estoy bien ahora mismo y me vendría bien compañía. ¿Puedes llamarme o venir a verme?';

  @override
  String get safetyCrisisTitle => 'No estás solo ni sola';

  @override
  String get safetyCrisisIntro =>
      'Si ahora mismo todo te parece demasiado, busca a una persona. No necesitas encontrar las palabras exactas ni tienes que explicarlo todo.';

  @override
  String get safetyCrisisHeader => 'Ayuda ya';

  @override
  String get safetyCrisisClose => 'Cerrar Ayuda ya';

  @override
  String safetyNumberSemantics(String digits) {
    return 'Número $digits';
  }

  @override
  String safetyCallSemantics(String action, String name) {
    return '$action, $name';
  }

  @override
  String get safetyTrustedTitle => 'Habla con alguien de confianza';

  @override
  String get safetyTrustedBody =>
      'Una amistad, un familiar, alguien del vecindario o del trabajo. Pídele que te llame o que se quede contigo un rato.';

  @override
  String get safetyTrustedEyebrow => 'PODRÍAS ENVIAR';

  @override
  String safetyQuoted(String text) {
    return '«$text»';
  }

  @override
  String get safetyTrustedCopy => 'Copiar este mensaje';

  @override
  String get safetyTrustedCopied =>
      'Mensaje copiado. Pégalo en cualquier chat.';

  @override
  String get safetyGroundTitle => 'Ancla tu atención un momento';

  @override
  String get safetyGroundBody =>
      'Cinco cosas que puedes ver, cuatro que puedes oír, tres que puedes tocar. 3 min, con los ojos abiertos.';

  @override
  String get safetyGroundSemantics =>
      'Ancla tu atención un momento. Cinco sentidos, 3 minutos.';

  @override
  String get safetyNoteFree =>
      'Ayuda ya es gratuita para todas las personas, con cualquier plan. Nunca requiere suscripción.';

  @override
  String get safetyNoteNotEmergency =>
      'Mettafy no es un servicio de emergencias y no supervisa las conversaciones. Fuera de la India, llama a tu número de emergencias local.';

  @override
  String get wellTagBeginner => 'Principiantes';

  @override
  String get wellTagGentle => 'Suave';

  @override
  String get wellTagChair => 'En silla';

  @override
  String get wellTagRestorative => 'Restaurativo';

  @override
  String get wellTagMobility => 'Movilidad';

  @override
  String get wellTagMorning => 'Mañana';

  @override
  String get wellTagEvening => 'Noche';

  @override
  String get wellCatYoga => 'Yoga';

  @override
  String get wellCatMeditation => 'Meditación';

  @override
  String get wellCatBreathing => 'Respiración';

  @override
  String wellStageOwnPace(String step) {
    return '$step. Ve a tu propio ritmo.';
  }

  @override
  String wellBreathPattern(int inhale, int exhale) {
    return '$inhale s inhalar · $exhale s exhalar';
  }

  @override
  String get wellNeedsYoga =>
      'Una esterilla o una silla firme, y espacio para estirar los brazos.';

  @override
  String get wellNeedsMeditation =>
      'Un lugar donde puedas sentarte o tumbarte con comodidad. Los auriculares ayudan.';

  @override
  String get wellNeedsBreathing =>
      'Nada. Siéntate o ponte de pie como te resulte cómodo.';

  @override
  String get wellNeedsReflection =>
      'Algo en lo que escribir, o solo tus pensamientos.';

  @override
  String get wellNeedsOther =>
      'Nada especial. Adáptalo a tu espacio y a tu energía.';

  @override
  String get wellSafetyYoga =>
      'Muévete dentro de un rango que te resulte cómodo. Si algo duele, suaviza o salta esa postura.';

  @override
  String get wellSafetyBreathing =>
      'Mantén la respiración suave y nunca la retengas. Si sientes mareo, aturdimiento o más ansiedad, detente y respira con normalidad.';

  @override
  String get wellSafetyMeditation =>
      'Puedes mantener los ojos abiertos, moverte o parar en cualquier momento. Si centrarte hacia dentro te resulta incómodo, prueba una opción con los ojos abiertos.';

  @override
  String get wellSafetySleep =>
      'Si las dificultades para dormir duran semanas o afectan a tus días, vale la pena hablar con un profesional.';

  @override
  String get wellSafetyOther =>
      'Adapta todo a lo que tu cuerpo y tu energía permitan hoy.';

  @override
  String wellSafetyFull(String lead, String stopIf) {
    return '$lead $stopIf Esta práctica apoya el bienestar general y no es un tratamiento.';
  }

  @override
  String get wellPracticeFallback => 'Práctica';

  @override
  String get wellOfflineNotSaved =>
      'Estás sin conexión. Ese cambio no se guardó.';

  @override
  String get wellDurationAny => 'Cualquier duración';

  @override
  String get wellDurationShort => 'Menos de 5 min';

  @override
  String get wellDurationMedium => 'De 5 a 15 min';

  @override
  String get wellDurationLong => 'Más de 15 min';

  @override
  String get wellFormatAny => 'Cualquier formato';

  @override
  String get wellFormatVideo => 'Video';

  @override
  String get wellFormatAudio => 'Audio';

  @override
  String get wellFormatGuided => 'Guiado';

  @override
  String get wellFormatRead => 'Para leer';

  @override
  String get wellFeedbackHelpful => 'Me ayudó';

  @override
  String get wellFeedbackNotHelpful => 'No me ayudó';

  @override
  String get wellFeedbackUncomfortable => 'Incómodo';

  @override
  String get wellFeedbackWorse => 'Me hizo sentir peor';

  @override
  String get wellSleepRestless => 'Inquieto';

  @override
  String get wellSleepOkay => 'Normal';

  @override
  String get wellSleepRested => 'Reparador';

  @override
  String get wellBreathingTitle => 'Respiración';

  @override
  String get wellForSleep => 'Para dormir';

  @override
  String get wellDayFeelsHeavy => 'Cuando el día pesa';

  @override
  String get wellDayFeelsHeavySub =>
      'Herramientas breves para el estrés, la mayoría con los ojos abiertos.';

  @override
  String get wellSleepStressTitle => 'Sueño y estrés';

  @override
  String get wellSleepSettings => 'Ajustes de sueño';

  @override
  String get wellBack => 'Atrás';

  @override
  String get wellOtherWays => 'Otras formas de practicar';

  @override
  String get wellPreferDifferent => '¿Prefieres algo diferente?';

  @override
  String get wellNotToday => '¿Hoy no?';

  @override
  String get wellStartSession => 'Empezar sesión';

  @override
  String get wellExploreTitle => 'Explorar';

  @override
  String get wellSavedSessions => 'Sesiones guardadas';

  @override
  String get wellSearchHint => 'Busca yoga, respiración, sueño';

  @override
  String get wellSearching => 'Buscando…';

  @override
  String get wellNoSessionsFound => 'No se encontraron sesiones';

  @override
  String wellSessionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sesiones',
      one: '1 sesión',
    );
    return '$_temp0';
  }

  @override
  String wellNothingMatches(String query) {
    return 'Nada coincide con «$query»';
  }

  @override
  String get wellNothingMatchesBody =>
      'Prueba con una palabra más corta o explora la biblioteca por categoría.';

  @override
  String get wellOpenLibrary => 'Abrir la biblioteca';

  @override
  String get wellLoadPracticesFailed => 'No pudimos cargar las prácticas';

  @override
  String wellNothingTagged(String tag) {
    return 'Ahora mismo no hay nada con la etiqueta «$tag»';
  }

  @override
  String get wellNothingTaggedBody =>
      'Prueba otra etiqueta o explora toda la biblioteca.';

  @override
  String get wellBrowseLibrary => 'Explorar toda la biblioteca';

  @override
  String wellRoutineLinkSemantic(int done, int total) {
    return 'La rutina de hoy, $done de $total hechas';
  }

  @override
  String get wellTodaysRoutine => 'La rutina de hoy';

  @override
  String wellDoneOf(int done, int total) {
    return '$done de $total hechas';
  }

  @override
  String wellDoneOfMinLeft(int done, int total, int minutes) {
    return '$done de $total hechas · quedan unos $minutes min';
  }

  @override
  String get wellLibraryTitle => 'Yoga y meditación';

  @override
  String get wellSearchLibrary => 'Buscar en la biblioteca';

  @override
  String get wellFilters => 'Filtros';

  @override
  String wellFiltersCount(int count) {
    return 'Filtros · $count';
  }

  @override
  String get wellChairFriendly => 'Apto para silla';

  @override
  String get wellEyesOpen => 'Ojos abiertos';

  @override
  String get wellLoadLibraryFailed => 'No pudimos cargar la biblioteca';

  @override
  String get wellEditRoutine => 'Editar rutina';

  @override
  String get wellDone => 'Listo';

  @override
  String get wellEditRoutineIntro =>
      'Elige lo que encaje en cada parte del día. Dejar un hueco libre está bien.';

  @override
  String get wellSaveRoutine => 'Guardar rutina';

  @override
  String get wellNothingPlanned => 'Nada planeado hoy';

  @override
  String get wellNothingPlannedBody =>
      'Un día libre está bien. Añade algo pequeño si te apetece.';

  @override
  String get wellPlanSomething => 'Planear algo';

  @override
  String get wellNotTodaySwapSkip => '¿Hoy no? Cambia u omite';

  @override
  String get wellMyWellness => 'Mi bienestar';

  @override
  String get wellBreathingSubtitle =>
      'Ritmos cortos y suaves que puedes cambiar en cualquier momento. Nada que retener, nada que hacer bien.';

  @override
  String get wellExercises => 'Ejercicios';

  @override
  String get wellSleepStressSubtitle =>
      'Una relajación constante, un vistazo a tu semana y herramientas breves para los momentos más pesados.';

  @override
  String get wellWindDownTime => 'Hora de relajarse';

  @override
  String get wellExploreWebSubtitle =>
      'Tu plan para hoy, y prácticas para explorar cuando quieras.';

  @override
  String get wellSaved => 'Guardadas';

  @override
  String get wellExploreByNeed => 'Explora según lo que necesitas';

  @override
  String get wellSessions => 'Sesiones';

  @override
  String get wellSeeAll => 'Ver todo';

  @override
  String get wellTodaysPlan => 'El plan de hoy';

  @override
  String get wellOpenRoutine => 'Abrir rutina';

  @override
  String get wellNothingPlannedShort =>
      'Nada planeado hoy. Un día libre está bien.';

  @override
  String get wellForThisEvening => 'Para esta noche';

  @override
  String get wellGentleClose => 'Una forma suave de cerrar el día.';

  @override
  String get wellStart => 'Empezar';

  @override
  String wellStartNamed(String title) {
    return 'Empezar $title';
  }

  @override
  String get wellDetails => 'Detalles';

  @override
  String wellDetailsFor(String title) {
    return 'Detalles de $title';
  }

  @override
  String get wellClear => 'Borrar';

  @override
  String get wellLibrary => 'Biblioteca';

  @override
  String get wellLibrarySubtitle =>
      'Aptas para principiantes por defecto, con versiones en silla y con los ojos abiertos en todas partes.';

  @override
  String get wellEditEachPart => 'Edita cada parte del día';

  @override
  String get wellYourDay => 'Tu día';

  @override
  String get wellDailyRoutine => 'Rutina diaria';

  @override
  String get wellDailyRoutineSubtitle =>
      'Un plan corto para hoy, pensado según tu tiempo y tu energía. Cambia u omite lo que quieras.';

  @override
  String wellEyebrow(String category, String detail) {
    return '$category · $detail';
  }

  @override
  String wellMinutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get wellYouWillNeed => 'Necesitarás';

  @override
  String get wellThePoses => 'Las posturas';

  @override
  String get wellWhatHappens => 'Qué ocurre';

  @override
  String get wellComfortSafety => 'Comodidad y seguridad';

  @override
  String get wellRemoveFromSaved => 'Quitar de guardadas';

  @override
  String get wellSaveForLater => 'Guardar para más tarde';

  @override
  String get wellSavedForLater => 'Guardada para más tarde';

  @override
  String get wellRemovedFromSaved => 'Quitada de guardadas';

  @override
  String get wellLoadPracticeFailed => 'No pudimos cargar esta práctica';

  @override
  String get wellPracticeUnavailable => 'Esta práctica no está disponible';

  @override
  String get wellPracticeUnavailableBody =>
      'Puede que se haya actualizado o retirado tras una revisión. La biblioteca tiene sesiones parecidas.';

  @override
  String get wellOneMinute => 'Un minuto';

  @override
  String get wellPauseAnywhere =>
      'Una pausa que puedes hacer en cualquier lugar';

  @override
  String get wellSixBreaths =>
      'Seis respiraciones lentas. Con los ojos abiertos o cerrados, de pie o en posición sentada.';

  @override
  String get wellStartOneMinuteReset => 'Empezar pausa de un minuto';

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
  String get wellGentleByDesign => 'Suave por diseño';

  @override
  String get wellGentleByDesignBody =>
      'Sin retener la respiración y nada forzado. Si sientes mareo, aturdimiento o más ansiedad, detente y respira con normalidad.';

  @override
  String get wellPreferNotBreath =>
      '¿Prefieres no centrarte en la respiración?';

  @override
  String get wellPreferNotBreathBody =>
      'Es algo común. Anclarte a través de los sentidos mantiene la atención fuera del cuerpo.';

  @override
  String get wellAll => 'Todo';

  @override
  String get wellLength => 'Duración';

  @override
  String get wellFormat => 'Formato';

  @override
  String get wellComfort => 'Comodidad';

  @override
  String get wellChairFriendlyDesc =>
      'Cada movimiento tiene una versión en posición sentada.';

  @override
  String get wellEyesOpenDesc =>
      'Nada te pide cerrar los ojos ni mirar hacia dentro.';

  @override
  String wellShowSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mostrar $count sesiones',
      one: 'Mostrar 1 sesión',
    );
    return '$_temp0';
  }

  @override
  String get wellNoFilterMatches => 'Nada coincide con esos filtros';

  @override
  String get wellNoFilterMatchesBody =>
      'Prueba con menos filtros o con otra palabra. La mayoría de las sesiones tienen versiones en silla y con los ojos abiertos.';

  @override
  String get wellClearFilters => 'Borrar filtros';

  @override
  String get wellLoading => 'Cargando';

  @override
  String get wellOffline => 'Estás sin conexión';

  @override
  String get wellLoadFailed => 'No pudimos cargar esto';

  @override
  String get wellCheckConnection => 'Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get wellLoadRoutineFailed => 'No pudimos cargar la rutina de hoy';

  @override
  String get wellMetaAudioTranscript => 'audio con transcripción';

  @override
  String get wellMetaChairOption => 'opción en silla';

  @override
  String get wellMetaEyesOpen => 'ojos abiertos';

  @override
  String get wellFormatReadShort => 'Lectura';

  @override
  String get wellBadgeChairOption => 'Opción en silla';

  @override
  String get wellBadgeEyesOpen => 'Ojos abiertos';

  @override
  String get wellBadgeEyesOpenOption => 'Opción con ojos abiertos';

  @override
  String get wellBadgeCaptions => 'Subtítulos';

  @override
  String get wellBadgeTranscript => 'Transcripción';

  @override
  String wellTileSemantic(String label, String caption) {
    return '$label. $caption';
  }

  @override
  String get wellTileYogaCaption => 'Movimiento suave, opciones en silla';

  @override
  String get wellTileMeditationCaption => 'Opciones con ojos abiertos en todo';

  @override
  String get wellTileBreathingCaption => 'Ritmo suave, sin retener';

  @override
  String get wellTileSleepCaption => 'Relajación y anclaje';

  @override
  String wellSuggestedBecause(String reason) {
    return 'Sugerido porque: $reason';
  }

  @override
  String get wellFootnote =>
      'Las prácticas de bienestar apoyan el bienestar general. No tratan ninguna afección ni sustituyen la atención profesional.';

  @override
  String get wellNothingSaved => 'Aún no hay nada guardado';

  @override
  String get wellNothingSavedBody =>
      'Toca el marcador de cualquier sesión para guardarla aquí.';

  @override
  String get wellPause => 'Pausar';

  @override
  String get wellPlay => 'Reproducir';

  @override
  String wellTimeOf(String position, String total) {
    return '$position de $total';
  }

  @override
  String get wellStopWhenever => 'Para cuando lo necesites';

  @override
  String get wellUnsafeHelp =>
      'Si no te sientes a salvo o todo te supera, puedes pedir ayuda ahora mismo. Siempre es gratis.';

  @override
  String get wellStopSession => 'Detener la sesión';

  @override
  String get wellGetHelpNow => 'Pedir ayuda ya';

  @override
  String get wellClose => 'Cerrar';

  @override
  String get wellOpenPracticeFailed => 'No pudimos abrir esta práctica';

  @override
  String get wellLoadingPractice => 'Cargando la práctica';

  @override
  String get wellAllDoneToday => 'Todo hecho por hoy';

  @override
  String wellMinLeftToday(int minutes) {
    return 'Quedan unos $minutes min hoy';
  }

  @override
  String get wellNothingElsePlanned => 'Nada más planeado hoy';

  @override
  String get wellMinimumDay => 'Día de mínimo esfuerzo';

  @override
  String get wellMinimumDayDesc =>
      'Mantiene una actividad corta. Tu semana sigue intacta.';

  @override
  String get wellMinimumDayOn => 'Hoy solo queda una actividad corta';

  @override
  String get wellMinimumDayOff => 'Tu plan completo ha vuelto';

  @override
  String get wellMetaAudio => 'audio';

  @override
  String wellMarkDone(String title) {
    return 'Marcar como hecha: $title';
  }

  @override
  String wellMarkNotDone(String title) {
    return 'Marcar como no hecha: $title';
  }

  @override
  String wellItemSemantic(String title, String meta) {
    return '$title, $meta';
  }

  @override
  String wellItemSemanticSkipped(String title, String meta) {
    return '$title, $meta, omitida por hoy';
  }

  @override
  String get wellSkippedTomorrowFresh =>
      'Omitida por hoy · mañana empiezas de cero';

  @override
  String get wellUndo => 'Deshacer';

  @override
  String wellUndoSkip(String title) {
    return 'Deshacer omisión: $title';
  }

  @override
  String get wellReplaceOrSkip => 'Cambiar u omitir';

  @override
  String get wellSwapAudioOnly => 'solo audio';

  @override
  String get wellSwapSimilar => 'efecto calmante similar';

  @override
  String wellSwapSheetIntro(String slot, int minutes) {
    return '$slot · $minutes min. ¿Hoy no te apetece?';
  }

  @override
  String wellSwapFor(String title) {
    return 'Cambiar por $title';
  }

  @override
  String wellSwappedFor(String title) {
    return 'Cambiada por $title';
  }

  @override
  String get wellSkipForToday => 'Omitir por hoy';

  @override
  String get wellSkipForTodayDesc =>
      'No hay racha que romper. Mañana empiezas de cero.';

  @override
  String get wellSkippedToast => 'Omitida por hoy. No se pierde nada.';

  @override
  String get wellEditWholeRoutine => 'Editar toda la rutina';

  @override
  String wellChooseFor(String slot) {
    return 'Elegir para: $slot';
  }

  @override
  String get wellLoadOptionsFailed => 'No pudimos cargar las opciones';

  @override
  String get wellNothingSuitsSlot =>
      'Ahora mismo nada encaja en este momento del día';

  @override
  String get wellLeavingFreeFine => 'Dejarlo libre está bien.';

  @override
  String wellLeaveSlotFree(String slot) {
    return 'Dejar libre: $slot';
  }

  @override
  String get wellSlotIntentMorning =>
      'Mañana · de 3 a 10 min. Un comienzo asequible con algo de movimiento.';

  @override
  String get wellSlotIntentMidday =>
      'Mediodía · de 2 a 5 min. Una pausa que encaja con el trabajo.';

  @override
  String get wellSlotIntentAfternoon =>
      'Tarde · de 5 a 15 min. Algo activo o con sentido.';

  @override
  String get wellSlotIntentEvening =>
      'Noche · de 5 a 15 min. Una transición suave para cerrar el día.';

  @override
  String get wellSlotIntentBeforeSleep =>
      'Antes de dormir · de 3 a 10 min. Ayuda a mantener una hora de dormir estable.';

  @override
  String wellAddSomethingFor(String slot) {
    return 'Añadir algo para: $slot';
  }

  @override
  String get wellFreeSlotFine => 'Opcional. Un hueco libre está bien.';

  @override
  String get wellChange => 'Cambiar';

  @override
  String wellChangeSlotActivity(String slot) {
    return 'Cambiar actividad: $slot';
  }

  @override
  String wellRemoveFromSlot(String slot) {
    return 'Quitar de: $slot';
  }

  @override
  String wellSlotNowFree(String slot) {
    return '$slot: ahora libre';
  }

  @override
  String get wellLighterDay => 'Un día más ligero';

  @override
  String get wellLighterDayBody =>
      'El resto del plan de hoy está en reposo, no perdido. Desactívalo cuando quieras.';

  @override
  String get wellTodayDone => 'Hoy ya está hecho';

  @override
  String get wellRestIsPlan => 'Descansar también forma parte del plan.';

  @override
  String get wellHowPlanned => 'Cómo se planeó hoy';

  @override
  String get wellHowPlannedGoals =>
      'A partir de tus metas: noches más tranquilas y menos estrés diario.';

  @override
  String get wellHowPlannedTime =>
      'Ajustado al tiempo que dijiste tener entre semana.';

  @override
  String get wellHowPlannedRatings =>
      'Según lo que valoraste como útil, y menos de lo que no.';

  @override
  String get wellHowPlannedNoStreak =>
      'Omitir nunca cuenta en tu contra. No hay racha que romper.';

  @override
  String get wellTonight => 'Esta noche';

  @override
  String get wellTonightWindDownOn => 'Esta noche · relajación activada';

  @override
  String get wellTakeItSlowly => 'Tómatelo con calma';

  @override
  String wellWindDownStartsAt(String time) {
    return 'La relajación empieza a las $time';
  }

  @override
  String get wellWindDownOnBody =>
      'Luces bajas, teléfono en silencio. Empieza el escaneo corporal cuando quieras, o simplemente descansa.';

  @override
  String wellWindDownPlanBody(int minutes, String time) {
    return 'Unos $minutes minutos, terminando con las luces apagadas a las $time.';
  }

  @override
  String get wellBeginBodyScan => 'Empezar escaneo corporal';

  @override
  String get wellEndWindDown => 'Terminar relajación';

  @override
  String get wellStartWindDownNow => 'Empezar la relajación ahora';

  @override
  String get wellWindDownChecklist => 'Lista para relajarte';

  @override
  String get wellHowDidYouSleep => '¿Cómo dormiste?';

  @override
  String get wellLastNight => 'Anoche';

  @override
  String wellHoursMinutes(int hours, String minutes) {
    return '$hours h $minutes m';
  }

  @override
  String get wellLoadSleepWeekFailed => 'No pudimos cargar tu semana de sueño';

  @override
  String get wellRateFewNights =>
      'Valora algunas noches y tu semana aparecerá aquí.';

  @override
  String wellSleepWeekSemantic(String low, String high) {
    return 'Sueño esta semana, entre $low y $high por noche';
  }

  @override
  String wellSleepAverage(String average) {
    return 'Promedio de esta semana $average, según tus propios registros.';
  }

  @override
  String get wellSteadyBedtimeFallback =>
      'Por qué ayuda una hora de dormir estable';

  @override
  String wellMinRead(int minutes) {
    return '$minutes min de lectura';
  }

  @override
  String get wellPoorSleepTitle => 'Si sigues durmiendo mal';

  @override
  String get wellPoorSleepBody =>
      'Cuando las dificultades para dormir duran semanas o afectan a tus días, un profesional puede ayudarte a ver por qué. Estas prácticas apoyan una rutina; no tratan el insomnio.';

  @override
  String get wellFindHelp => 'Buscar ayuda';

  @override
  String get wellWindDownReminder =>
      'Un recordatorio suave 20 minutos antes de apagar las luces. Es discreto y nunca se repite.';

  @override
  String wellStartAt(String time) {
    return 'Empezar a las $time';
  }

  @override
  String wellLightsOutAt(String time) {
    return 'Luces apagadas a las $time';
  }

  @override
  String get wellBreatheIn => 'Inhala';

  @override
  String get wellBreatheOut => 'Exhala';

  @override
  String get wellBreatheRest => 'Pausa';

  @override
  String get wellPaused => 'En pausa';

  @override
  String get wellSlower => 'Más lento';

  @override
  String get wellFaster => 'Más rápido';

  @override
  String wellPaceSemantic(int inhale, int exhale) {
    return 'Tu ritmo: $inhale segundos al inhalar, $exhale segundos al exhalar';
  }

  @override
  String get wellYourPace => 'Tu ritmo';

  @override
  String get wellResume => 'Reanudar';

  @override
  String get wellFinish => 'Terminar';

  @override
  String get wellLightHeaded =>
      '¿Sientes aturdimiento? Detente y respira con normalidad.';

  @override
  String get wellTryGrounding => 'Probar un anclaje';

  @override
  String get wellStopAndClose => 'Detener y cerrar';

  @override
  String get wellSafetyInfo => 'Información de seguridad';

  @override
  String get wellBreathStopInfo =>
      'Mantén la respiración suave y nunca la retengas. Si sientes mareo, aturdimiento, falta de aire, pánico o más angustia, detente y respira con normalidad.';

  @override
  String wellBreathHowReduced(String inCue, String outCue) {
    return 'Inhala mientras la cuenta avanza en «$inCue» y exhala en «$outCue». Por la nariz, si te resulta cómodo.';
  }

  @override
  String get wellBreathHow =>
      'Inhala mientras crece, exhala mientras se encoge. Respira por la nariz si te resulta cómodo.';

  @override
  String get wellTranscript => 'Transcripción';

  @override
  String get wellSleepTimer => 'Temporizador de sueño';

  @override
  String get wellSleepTimerOff => 'Desactivado · reproducir hasta el final';

  @override
  String wellPauseAfter(int minutes) {
    return 'Pausar tras $minutes min';
  }

  @override
  String get wellCloseSession => 'Cerrar sesión de práctica';

  @override
  String get wellCaptionsOn => 'Subtítulos activados';

  @override
  String get wellCaptionsOff => 'Subtítulos desactivados';

  @override
  String get wellClosePlayer => 'Cerrar reproductor';

  @override
  String wellSleepTimerSet(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Temporizador de sueño, $minutes minutos',
      one: 'Temporizador de sueño, 1 minuto',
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
    return 'En posición sentada: $line';
  }

  @override
  String get wellBack10 => 'Retroceder 10 segundos';

  @override
  String get wellForward10 => 'Avanzar 10 segundos';

  @override
  String get wellStandingVersion => 'Versión de pie';

  @override
  String get wellChairVersion => 'Versión en silla';

  @override
  String get wellNextPose => 'Siguiente postura';

  @override
  String get wellBackgroundSound => 'Sonido de fondo';

  @override
  String get wellBackgroundSoundOn => 'Sonido de fondo activado';

  @override
  String get wellBackgroundSoundOff => 'Sonido de fondo desactivado';

  @override
  String wellPlaybackSpeed(String speed) {
    return 'Velocidad de reproducción $speed';
  }

  @override
  String get wellSafetyWhenStop => 'Seguridad: cuándo parar';

  @override
  String get wellPainDizziness => '¿Dolor, mareo o angustia?';

  @override
  String get wellStopAnyTime => 'Para en cualquier momento';

  @override
  String get wellHideTranscript => 'Ocultar transcripción';

  @override
  String wellVideoSemantic(String title) {
    return 'Video de $title';
  }

  @override
  String wellVideoChairSemantic(String title) {
    return 'Video de $title, versión en silla';
  }

  @override
  String wellTranscriptLineSemantic(String time, String title, String line) {
    return '$time, $title. $line';
  }

  @override
  String get wellRestWell => 'Descansa bien';

  @override
  String get wellNicelyDone => 'Bien hecho';

  @override
  String get wellAnyPracticeCounts => 'Cualquier práctica cuenta.';

  @override
  String get wellEverythingToday => 'Eso es todo por hoy.';

  @override
  String wellProgressToday(String done, String total) {
    return 'Llevas $done de $total por hoy.';
  }

  @override
  String wellNumberWord(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'ninguna',
      '1': 'una',
      '2': 'dos',
      '3': 'tres',
      '4': 'cuatro',
      '5': 'cinco',
      '6': 'seis',
      '7': 'siete',
      '8': 'ocho',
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
    return '$title · $minutes min. $progress No hay nada más que hacer esta noche.';
  }

  @override
  String get wellStoppingFine => 'Parar siempre está bien';

  @override
  String wellPractisedFor(int minutes) {
    return 'Practicaste $minutes min. Eso también cuenta, si quieres.';
  }

  @override
  String get wellListeningIsPractice =>
      'Escuchar lo que necesitas es parte de la práctica.';

  @override
  String get wellCountItToday => 'Contarla para hoy';

  @override
  String get wellBackToToday => 'Volver a hoy';

  @override
  String get wellTalkWithCompanion => 'Hablarlo con tu acompañante';

  @override
  String get wellFeedbackPrompt =>
      'Tu respuesta influye en lo que te sugerimos después.';

  @override
  String get wellFeedbackHelpfulReply =>
      'Gracias. Te sugeriremos más cosas así.';

  @override
  String get wellFeedbackNotHelpfulReply =>
      'Gracias por decírnoslo. Te la sugeriremos menos y probaremos algo diferente.';

  @override
  String get wellFeedbackUncomfortableReply =>
      'Gracias por contárnoslo. Dejaremos de sugerirte esta. Nunca tienes que forzarte a pesar de la incomodidad.';

  @override
  String get wellGentlerOption => 'Una opción más suave';

  @override
  String get wellHowDidThatFeel => '¿Cómo te sentiste?';

  @override
  String get wellFeedbackNotSaved =>
      'Tu respuesta no se guardó. Inténtalo de nuevo en un momento.';

  @override
  String get wellWorseReply =>
      'Sentimos que te lo haya hecho más difícil. No volveremos a sugerirla. Si la sensación continúa, hablar con alguien puede ayudar.';

  @override
  String get wellTalkItThrough => 'Habla de ello';

  @override
  String get wellTalkItThroughSub =>
      'Acompañante de IA · no es profesional de la salud';

  @override
  String get wellFindProfessional => 'Buscar profesional';

  @override
  String get wellFindProfessionalSub =>
      'Profesionales de orientación y psicólogos con disponibilidad esta semana';

  @override
  String get wellNeedHelpNow => '¿Necesitas ayuda ahora mismo?';

  @override
  String get wellNeedHelpNowSub =>
      'Apoyo gratuito e inmediato, a cualquier hora';

  @override
  String get wellMettafyDisclaimer =>
      'Mettafy apoya tu bienestar. No diagnostica ni trata.';

  @override
  String get wellFeelNow => '¿Cómo te sientes ahora?';

  @override
  String wellFeelBefore(String mood) {
    return 'Antes dijiste: $mood.';
  }

  @override
  String wellFeelUp(String before, String after) {
    return 'De $before a $after.';
  }

  @override
  String get wellFeelUpBody =>
      'Unos minutos marcaron la diferencia hoy. Eso es tuyo.';

  @override
  String get wellFeelSame =>
      'Te mantuviste estable. Dedicarte este tiempo cuenta, sea cual sea la emoción.';

  @override
  String get wellFeelLow =>
      'Gracias por tu sinceridad. Hay días que pesan, y no tienes que cargarlos en soledad.';

  @override
  String get wellFeelThanks => 'Gracias. Así Mettafy aprende qué te funciona.';

  @override
  String get wellNewStar => 'Una nueva estrella en tu cielo';
}
