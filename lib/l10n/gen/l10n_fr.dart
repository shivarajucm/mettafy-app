// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class L10nFr extends L10n {
  L10nFr([String locale = 'fr']) : super(locale);

  @override
  String get accountRestoreTitle => 'Restaurer votre compte ?';

  @override
  String get accountRestoreBody =>
      'Ce compte a été supprimé. Tout son contenu est conservé en sécurité et peut revenir maintenant, tel que vous l’avez laissé.';

  @override
  String get accountRestoreAction => 'Restaurer mon compte';

  @override
  String get accountRestoreNotNow => 'Pas maintenant';

  @override
  String get accountRestoreDeclined =>
      'Votre compte reste supprimé. Pour l’effacer définitivement, contactez-nous.';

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
  String get assessScaleOftenNotAtAll => 'Pas du tout';

  @override
  String get assessScaleOftenRarely => 'Rarement';

  @override
  String get assessScaleOftenSometimes => 'Parfois';

  @override
  String get assessScaleOftenOften => 'Souvent';

  @override
  String get assessScaleOftenMostOfTheTime => 'La plupart du temps';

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
      'L’humeur donne le ton de la plupart des journées. Poser des questions à la fois sur les bons moments et sur les plus durs donne une image plus juste que l’un ou l’autre seul.';

  @override
  String get assessWbWhySleep =>
      'Le sommeil influe sur l’énergie, l’humeur et la concentration. Vos réponses nous aident à proposer les bonnes activités pour décompresser le soir.';

  @override
  String get assessWbWhyStress =>
      'Un stress qui ne retombe pas finit souvent par se voir dans le sommeil et l’humeur. Cela nous aide à voir s’il s’accumule.';

  @override
  String get assessWbWhyConnection =>
      'Se sentir lié aux autres est l’une des meilleures protections pour le bien-être.';

  @override
  String get assessInsWellbeingTitle => 'Questionnaire de bien-être';

  @override
  String get assessStemTwoWeeks => 'Au cours des deux dernières semaines';

  @override
  String get assessInsWellbeingSummary =>
      'Un tour d’horizon de quatre domaines du quotidien : humeur, sommeil, stress et lien social. Il montre ce qui va bien et ce qui mériterait un peu d’attention, avec des suggestions pour chacun.';

  @override
  String get assessInsWellbeingConcern => 'au moins un domaine';

  @override
  String get assessInsWellbeingWhy =>
      'Ce questionnaire couvre plusieurs domaines du quotidien pour que votre programme se concentre sur ce qui compte le plus pour vous en ce moment.';

  @override
  String get assessWbQ1 =>
      'À quelle fréquence vous êtes-vous senti·e joyeux·se et de bonne humeur ?';

  @override
  String get assessWbQ2 =>
      'À quelle fréquence vous êtes-vous senti·e abattu·e, sans entrain ou déprimé·e ?';

  @override
  String get assessWbQ3 =>
      'À quelle fréquence avez-vous pris plaisir aux choses que vous aimez faire d’habitude ?';

  @override
  String get assessWbQ4 =>
      'À quelle fréquence avez-vous eu de l’espoir pour les jours à venir ?';

  @override
  String get assessWbQ5 =>
      'À quelle fréquence vous êtes-vous réveillé·e en vous sentant reposé·e ?';

  @override
  String get assessWbQ6 =>
      'À quelle fréquence avez-vous eu du mal à vous endormir ou à rester endormi·e ?';

  @override
  String get assessWbQ7 =>
      'À quelle fréquence vous êtes-vous senti·e somnolent·e ou épuisé·e dans la journée ?';

  @override
  String get assessWbQ8 =>
      'À quelle fréquence avez-vous gardé une heure de coucher assez régulière ?';

  @override
  String get assessWbQ9 =>
      'À quelle fréquence vous êtes-vous senti·e tendu·e ou incapable de décrocher ?';

  @override
  String get assessWbQ10 =>
      'À quelle fréquence vous êtes-vous senti·e capable de faire face à ce que la journée vous demandait ?';

  @override
  String get assessWbQ11 =>
      'À quelle fréquence avez-vous été irritable ou à cran ?';

  @override
  String get assessWbQ12 =>
      'À quelle fréquence avez-vous eu du temps rien qu’à vous ?';

  @override
  String get assessWbQ13 =>
      'À quelle fréquence vous êtes-vous senti·e proche des personnes qui vous entourent ?';

  @override
  String get assessWbQ14 =>
      'À quelle fréquence vous êtes-vous senti·e seul·e ou mis·e à l’écart ?';

  @override
  String get assessWbQ15 =>
      'À quelle fréquence avez-vous eu quelqu’un à qui parler quand vous en aviez besoin ?';

  @override
  String get assessWbQ16 =>
      'À quelle fréquence avez-vous eu envie de rester dans votre coin plus que d’habitude ?';

  @override
  String get assessInsPhq9Title => 'Questionnaire sur l’humeur';

  @override
  String get assessInsPhq9Summary =>
      'Évalue à quelle fréquence une humeur basse, la fatigue et la perte d’intérêt vous ont gêné·e. Il vous donne une zone, avec une explication, et des suggestions pour la suite.';

  @override
  String get assessInsPhq9Concern => 'une humeur basse';

  @override
  String get assessInsPhq9Why =>
      'Ces questions font partie d’un dépistage de l’humeur très utilisé. Ensemble, elles montrent à quel point une humeur basse a pesé sur votre quotidien.';

  @override
  String get assessInsPhq9Topic1 =>
      'L’intérêt ou le plaisir à faire les choses';

  @override
  String get assessInsPhq9Topic2 => 'Se sentir abattu·e ou sans espoir';

  @override
  String get assessInsPhq9Topic3 => 'Le sommeil : trop peu ou trop';

  @override
  String get assessInsPhq9Topic4 => 'La fatigue ou le manque d’énergie';

  @override
  String get assessInsPhq9Topic5 => 'L’appétit : trop peu ou trop';

  @override
  String get assessInsPhq9Topic6 =>
      'Ce que vous avez ressenti envers vous-même';

  @override
  String get assessInsPhq9Topic7 =>
      'La concentration sur les choses du quotidien';

  @override
  String get assessInsPhq9Topic8 =>
      'Bouger ou parler plus lentement, ou se sentir agité·e';

  @override
  String get assessInsPhq9Topic9 =>
      'Penser qu’il vaudrait mieux ne plus être là, ou se faire du mal';

  @override
  String get assessInsGad7Title => 'Questionnaire sur l’anxiété';

  @override
  String get assessInsGad7Summary =>
      'Évalue à quelle fréquence l’inquiétude, la nervosité et la tension vous ont gêné·e. Il vous donne une zone, avec une explication, et des suggestions pour la suite.';

  @override
  String get assessInsGad7Concern => 'l’inquiétude';

  @override
  String get assessInsGad7Why =>
      'Ces questions font partie d’un dépistage de l’anxiété très utilisé. Elles montrent à quel point l’inquiétude a pesé sur votre quotidien.';

  @override
  String get assessInsGad7Topic1 => 'Se sentir nerveux·se ou tendu·e';

  @override
  String get assessInsGad7Topic2 =>
      'Pouvoir arrêter ou maîtriser ses inquiétudes';

  @override
  String get assessInsGad7Topic3 =>
      'S’inquiéter pour beaucoup de choses différentes';

  @override
  String get assessInsGad7Topic4 => 'Avoir du mal à se détendre';

  @override
  String get assessInsGad7Topic5 =>
      'Être si agité·e qu’il est difficile de rester en place';

  @override
  String get assessInsGad7Topic6 => 'Être facilement agacé·e ou irritable';

  @override
  String get assessInsGad7Topic7 =>
      'Avoir l’impression que quelque chose de terrible pourrait arriver';

  @override
  String get assessInsPss10Title => 'Questionnaire sur le stress';

  @override
  String get assessStemLastMonth => 'Au cours du dernier mois';

  @override
  String get assessInsPss10Summary =>
      'Évalue à quel point la vie vous a paru imprévisible, incontrôlable et surchargée ces derniers temps. Il mesure le stress ressenti, pas une maladie.';

  @override
  String get assessInsPss10Concern => 'le stress';

  @override
  String get assessInsPss10Why =>
      'Ces questions mesurent à quel point la vie vous a paru stressante, ce qui est différent de la quantité de choses à gérer.';

  @override
  String get assessInsPss10Topic1 =>
      'Être bouleversé·e par quelque chose d’inattendu';

  @override
  String get assessInsPss10Topic2 =>
      'Se sentir incapable de maîtriser les choses importantes';

  @override
  String get assessInsPss10Topic3 => 'Se sentir nerveux·se et stressé·e';

  @override
  String get assessInsPss10Topic4 =>
      'Se sentir capable de gérer ses problèmes personnels';

  @override
  String get assessInsPss10Topic5 =>
      'Sentir que les choses allaient dans votre sens';

  @override
  String get assessInsPss10Topic6 => 'Se sentir incapable de faire face à tout';

  @override
  String get assessInsPss10Topic7 => 'Pouvoir maîtriser ses agacements';

  @override
  String get assessInsPss10Topic8 =>
      'Avoir le sentiment de maîtriser la situation';

  @override
  String get assessInsPss10Topic9 =>
      'Être en colère à cause de choses hors de votre contrôle';

  @override
  String get assessInsPss10Topic10 =>
      'Des difficultés qui s’accumulent au point d’être ingérables';

  @override
  String get assessInsIsiTitle => 'Questionnaire sur le sommeil';

  @override
  String get assessInsIsiSummary =>
      'Évalue l’endormissement, les réveils nocturnes, les réveils trop matinaux et l’effet du sommeil sur vos journées. Il vous donne une zone et des suggestions pour de meilleures nuits.';

  @override
  String get assessInsIsiConcern => 'un sommeil perturbé';

  @override
  String get assessInsIsiWhy =>
      'Ces questions font partie d’un dépistage du sommeil très utilisé. Elles montrent à quel point le sommeil a pesé sur vos journées.';

  @override
  String get assessInsIsiTopic1 => 'Difficulté à s’endormir';

  @override
  String get assessInsIsiTopic2 => 'Difficulté à rester endormi·e';

  @override
  String get assessInsIsiTopic3 => 'Se réveiller trop tôt';

  @override
  String get assessInsIsiTopic4 =>
      'Satisfaction vis-à-vis de votre sommeil actuel';

  @override
  String get assessInsIsiTopic5 =>
      'À quel point vos problèmes de sommeil se voient pour les autres';

  @override
  String get assessInsIsiTopic6 =>
      'Inquiétude ou détresse liée à votre sommeil';

  @override
  String get assessInsIsiTopic7 => 'L’effet du sommeil sur votre quotidien';

  @override
  String get assessInsBrsTitle => 'Questionnaire sur la résilience';

  @override
  String get assessStemInGeneral => 'En pensant à vous de manière générale';

  @override
  String get assessInsBrsSummary =>
      'Évalue votre façon de rebondir après les moments difficiles. Il décrit une force que vous pouvez développer, pas une faiblesse.';

  @override
  String get assessInsBrsConcern =>
      'la capacité à rebondir après les moments difficiles';

  @override
  String get assessInsBrsWhy =>
      'Savoir comment vous vous remettez habituellement des revers nous aide à proposer des pratiques qui s’appuient sur ce qui marche déjà.';

  @override
  String get assessInsBrsTopic1 => 'Rebondir vite après les moments difficiles';

  @override
  String get assessInsBrsTopic2 =>
      'Avoir du mal à traverser les événements stressants';

  @override
  String get assessInsBrsTopic3 => 'Se remettre d’un événement stressant';

  @override
  String get assessInsBrsTopic4 =>
      'Avoir du mal à se ressaisir quand quelque chose de mal arrive';

  @override
  String get assessInsBrsTopic5 => 'Traverser les périodes difficiles';

  @override
  String get assessInsBrsTopic6 => 'Mettre longtemps à se remettre des revers';

  @override
  String get assessInsUcla3Title => 'Questionnaire sur la solitude';

  @override
  String get assessStemHowOftenFeel => 'How often do you feel';

  @override
  String get assessInsUcla3Summary =>
      'Trois courtes questions sur le lien avec les autres. La solitude est fréquente, et elle peut évoluer.';

  @override
  String get assessInsUcla3Concern => 'un sentiment d’isolement';

  @override
  String get assessInsUcla3Why =>
      'Se sentir coupé·e des autres influe sur le sommeil, l’humeur et le stress. Trois questions suffisent pour voir si cela mérite de l’attention.';

  @override
  String get assessInsUcla3Topic1 => 'Manquer de compagnie';

  @override
  String get assessInsUcla3Topic2 => 'Se sentir mis·e à l’écart';

  @override
  String get assessInsUcla3Topic3 => 'Se sentir isolé·e des autres';

  @override
  String get assessInsWho5Title => 'Indice de bien-être';

  @override
  String get assessInsWho5ShortTitle => 'Indice de bien-être';

  @override
  String get assessInsWho5Summary =>
      'Cinq courtes questions sur le bien-être positif : humeur, calme, énergie, repos et intérêt. Plus les réponses sont élevées, meilleur est le bien-être.';

  @override
  String get assessInsWho5Concern => 'un bien-être en baisse';

  @override
  String get assessInsWho5Why =>
      'C’est une mesure courte et très utilisée du bien-être positif.';

  @override
  String get assessInsWho5Topic1 => 'Se sentir joyeux·se et de bonne humeur';

  @override
  String get assessInsWho5Topic2 => 'Se sentir calme et détendu·e';

  @override
  String get assessInsWho5Topic3 => 'Se sentir actif·ve et plein·e d’énergie';

  @override
  String get assessInsWho5Topic4 => 'Se réveiller frais·che et reposé·e';

  @override
  String get assessInsWho5Topic5 =>
      'Un quotidien rempli de choses qui vous intéressent';

  @override
  String get assessInsAsrsTitle => 'Questionnaire sur l’attention';

  @override
  String get assessInsAsrsSummary =>
      'Évalue l’attention et l’agitation au quotidien.';

  @override
  String get assessInsAsrsConcern => 'l’attention';

  @override
  String get assessInsPcptsd5Title => 'Questionnaire lié au trauma';

  @override
  String get assessInsPcptsd5Summary =>
      'Évalue comment une expérience passée difficile peut encore vous affecter.';

  @override
  String get assessInsPcptsd5Concern => 'une expérience difficile';

  @override
  String get assessInsMdqTitle => 'Questionnaire sur les variations d’humeur';

  @override
  String get assessInsMdqSummary =>
      'Évalue des périodes d’énergie ou d’humeur inhabituellement élevées.';

  @override
  String get assessInsMdqConcern => 'l’instabilité de l’humeur';

  @override
  String get assessAreaWellbeing => 'Bien-être';

  @override
  String get assessAreaMood => 'Humeur';

  @override
  String get assessAreaAnxiety => 'Anxiété';

  @override
  String get assessAreaStress => 'Stress';

  @override
  String get assessAreaSleep => 'Sommeil';

  @override
  String get assessAreaResilience => 'Résilience';

  @override
  String get assessAreaLoneliness => 'Solitude';

  @override
  String get assessAreaFocused => 'Ciblés';

  @override
  String get assessDomainMood => 'Humeur';

  @override
  String get assessDomainSleep => 'Sommeil';

  @override
  String get assessDomainStress => 'Stress';

  @override
  String get assessDomainConnection => 'Lien social';

  @override
  String get assessTimeframeTwoWeeks => '2 dernières semaines';

  @override
  String get assessTimeframeMonth => 'Dernier mois';

  @override
  String get assessTimeframeSixMonths => '6 derniers mois';

  @override
  String get assessTimeframeGeneral => 'En général';

  @override
  String get assessTimeframeEver => 'Au cours de la vie';

  @override
  String get assessBandTypical => 'Habituel';

  @override
  String get assessBandSomewhatElevated => 'Plutôt élevé';

  @override
  String get assessBandElevated => 'Élevé';

  @override
  String get assessBandTypicalLower => 'habituel';

  @override
  String get assessBandSomewhatElevatedLower => 'plutôt élevé';

  @override
  String get assessBandElevatedLower => 'élevé';

  @override
  String assessBandSentence(String band) {
    return 'Votre résultat se situe dans la zone « $band »';
  }

  @override
  String get assessWhenTwoWeeks => 'ces deux dernières semaines';

  @override
  String get assessWhenMonth => 'ce dernier mois';

  @override
  String get assessWhenGeneral => 'votre situation en général';

  @override
  String assessNotDiagnosisNote(String when) {
    return 'Ceci est un résultat de dépistage, pas un diagnostic. Il reflète vos réponses sur $when et peut évoluer.';
  }

  @override
  String get assessStepTalkTitle => 'En parler';

  @override
  String get assessStepTalkDetail => 'Avec votre compagnon IA, dès maintenant';

  @override
  String get assessStepProTitle =>
      'Envisager de parler à un·e professionnel·le';

  @override
  String get assessStepProDetail => 'Voir qui est disponible cette semaine';

  @override
  String get assessStepRemindTitle => 'Refaire le point dans deux semaines';

  @override
  String get assessStepRemindDetail =>
      'Nous vous le rappellerons une fois, discrètement';

  @override
  String get assessStepGentlerTitle => 'Une routine plus douce cette semaine';

  @override
  String get assessStepGentlerDetail =>
      'Des séances plus courtes, choisies pour les jours de faible énergie';

  @override
  String get assessStepRoutineTitle => 'Poursuivre votre routine';

  @override
  String get assessStepRoutineReady => 'Votre programme du jour est prêt';

  @override
  String assessStepRoutineProgress(int done, int total) {
    return 'Aujourd’hui : $done sur $total faites';
  }

  @override
  String get assessIncompleteHeadline =>
      'Ce questionnaire n’est pas encore terminé';

  @override
  String assessIncompleteBody(int answered, int total) {
    return 'Vous avez répondu à $answered questions sur $total. Nous n’affichons pas de résultat à partir de réponses partielles, car il pourrait être trompeur.';
  }

  @override
  String get assessIncompleteNextLabel => 'Vos options';

  @override
  String assessResumeFromQuestion(int number) {
    return 'Reprendre à la question $number';
  }

  @override
  String assessMinutesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Environ $count minutes restantes',
      one: 'Environ $count minute restante',
    );
    return '$_temp0';
  }

  @override
  String get assessStartAgain => 'Recommencer';

  @override
  String get assessStartAgainFresh => 'Reprendre depuis la première question';

  @override
  String assessStartAgainClears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Efface vos $count réponses enregistrées',
      one: 'Efface votre réponse enregistrée',
    );
    return '$_temp0';
  }

  @override
  String get assessTypicalHeadline =>
      'Vos réponses se situent dans une zone habituelle';

  @override
  String get assessTypicalBody =>
      'Par rapport à la plupart des personnes qui font ce questionnaire, vos réponses ne signalent pas de difficulté particulière pour le moment. Si les choses changent, vous pouvez le refaire à tout moment.';

  @override
  String get assessNextKeepGoing => 'Continuer sur cette lancée';

  @override
  String get assessMildHeadline =>
      'Vos réponses se situent dans une zone plutôt élevée';

  @override
  String assessMildBody(String concern, String when) {
    return 'Certaines réponses suggèrent que, sur $when, $concern a parfois pesé sur votre quotidien. Cela vaut la peine d’y prêter attention, et de petits changements aident souvent. Un dépistage ne peut pas vous dire pourquoi.';
  }

  @override
  String get assessNextWhatYouCanDo => 'Ce que vous pouvez faire ensuite';

  @override
  String get assessElevatedHeadline =>
      'Vos réponses se situent dans une zone élevée';

  @override
  String assessElevatedBody(String concern, String when) {
    return 'Plusieurs réponses suggèrent que, sur $when, $concern a pesé sur votre quotidien. Cela mérite votre attention, et c’est fréquent. Un dépistage ne peut pas vous dire pourquoi.';
  }

  @override
  String get assessReviewHeadline =>
      'L’avis d’un·e professionnel·le est recommandé';

  @override
  String get assessReviewBody =>
      'Certaines de vos réponses suggèrent qu’il serait utile d’en parler bientôt avec un·e professionnel·le qualifié·e. Ce n’est pas un diagnostic. C’est une invitation à avoir une vraie conversation avec une personne formée pour aider.';

  @override
  String get assessNextMeantime => 'En attendant';

  @override
  String get assessStepBreathingResetTitle =>
      'Une pause respiration de trois minutes';

  @override
  String get assessStepBreathingResetDetail => 'Pour tout de suite';

  @override
  String get assessStepSleepTitle => 'Aide au sommeil';

  @override
  String get assessStepSleepDetail =>
      'Audios pour décompresser et routines de sommeil douces';

  @override
  String get assessStepStressTitle => 'Respirer contre le stress';

  @override
  String get assessStepStressDetail =>
      'Des pratiques courtes pour vous aider à décrocher';

  @override
  String get assessStepTakeMoodCheck => 'Faire le questionnaire sur l’humeur';

  @override
  String get assessStepTakeSleepCheck =>
      'Faire le questionnaire sur le sommeil';

  @override
  String get assessStepTakeStressCheck =>
      'Faire le questionnaire sur le stress';

  @override
  String get assessStepTakeLonelinessCheck =>
      'Faire le questionnaire sur la solitude';

  @override
  String assessStepTakeCheckWhy(String area) {
    return 'Suggéré parce que le domaine « $area » ressortait';
  }

  @override
  String get assessAreasReviewBody =>
      'Plusieurs domaines ressortent en même temps. Un·e professionnel·le qualifié·e peut vous aider à y voir plus clair. Ce n’est pas un diagnostic. C’est une invitation à avoir une vraie conversation avec une personne formée pour aider.';

  @override
  String get assessAreasTypicalBody =>
      'Pour l’humeur, le sommeil, le stress et le lien social, vos réponses ne signalent pas de difficulté particulière pour le moment. Si les choses changent, vous pouvez le refaire à tout moment.';

  @override
  String get assessAreasOneHeadline =>
      'La plupart des domaines sont dans une zone habituelle';

  @override
  String assessAreasOneBody(String area) {
    return 'Le domaine « $area » ressort comme celui qui mérite un peu d’attention. Un dépistage ne peut pas vous dire pourquoi, et ce genre de chose évolue souvent.';
  }

  @override
  String get assessAreasSomeHeadline =>
      'Quelques domaines mériteraient un peu d’attention';

  @override
  String assessAreasSomeBody(String areas) {
    return 'Ces domaines ressortent : $areas. C’est fréquent, et de petits changements dans l’un aident souvent les autres. Un dépistage ne peut pas vous dire pourquoi.';
  }

  @override
  String assessListTwo(String first, String last) {
    return '$first et $last';
  }

  @override
  String get assessListSeparator => ', ';

  @override
  String get assessBadgeCompleted => 'Terminé';

  @override
  String get assessBadgeIncomplete => 'Incomplet';

  @override
  String get assessBadgeReview => 'Avis conseillé';

  @override
  String get assessErrorOffline =>
      'Vous êtes hors ligne ou le serveur est injoignable.';

  @override
  String get assessErrorNoSession => 'Ce questionnaire n’est plus en cours.';

  @override
  String get assessToday => 'Aujourd’hui';

  @override
  String get assessYesterday => 'Hier';

  @override
  String assessDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Il y a $count jours',
      one: 'Il y a $count jour',
    );
    return '$_temp0';
  }

  @override
  String assessWeeksAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Il y a $count semaines',
      one: 'Il y a $count semaine',
    );
    return '$_temp0';
  }

  @override
  String assessMonthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Il y a $count mois',
    );
    return '$_temp0';
  }

  @override
  String assessQuestionsMeta(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count questions',
      one: '$count question',
    );
    return '$_temp0 · $minutes min';
  }

  @override
  String assessQuestionsAboutMeta(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count questions',
      one: '$count question',
    );
    return '$_temp0 · environ $minutes min';
  }

  @override
  String assessQuestionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count questions',
      one: '$count question',
    );
    return '$_temp0';
  }

  @override
  String get assessStatusInProgress => 'En cours';

  @override
  String get assessStatusNotStarted => 'Pas commencé';

  @override
  String get assessNotDiagnosisShort =>
      'Un résultat de dépistage, pas un diagnostic.';

  @override
  String get assessOfflineTitle => 'Vous êtes hors ligne';

  @override
  String get assessOfflineBody =>
      'Vos réponses sont enregistrées sur cet appareil et seront synchronisées quand vous serez de nouveau en ligne.';

  @override
  String get assessRetry => 'Réessayer';

  @override
  String assessAnsweredOf(int done, int total) {
    return '$done sur $total répondues';
  }

  @override
  String assessAnsweredOfSaved(int done, int total) {
    return '$done sur $total répondues · vos réponses sont gardées 7 jours';
  }

  @override
  String get assessResume => 'Reprendre';

  @override
  String assessResumeCheck(String check) {
    return 'Reprendre : $check';
  }

  @override
  String assessSuggestedSemantic(String check, String reason) {
    return 'Suggestion : $check. $reason';
  }

  @override
  String get assessSuggestedNext => 'SUGGESTION';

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
      'Les dépistages ciblés (attention, trauma et autres) s’ouvrent après un premier échange avec un·e professionnel·le.';

  @override
  String assessDomainNotEnoughSemantic(String area) {
    return '$area : pas assez de réponses pour se prononcer';
  }

  @override
  String assessDomainBandSemantic(String area, String band) {
    return '$area : $band';
  }

  @override
  String get assessDomainNotEnough => 'Pas assez de réponses';

  @override
  String get assessScreeningResultEyebrow => 'RÉSULTAT DU DÉPISTAGE';

  @override
  String get assessReviewCardTitle => 'Parlez bientôt à un·e professionnel·le';

  @override
  String get assessReviewCardBody =>
      'Vous pouvez partager ce résultat en réservant, pour ne pas avoir à tout réexpliquer.';

  @override
  String get assessFindProfessional => 'Trouver un·e professionnel·le';

  @override
  String assessReviewCardCrisis(String crisisLine) {
    return 'Si vous ne vous sentez pas en sécurité en ce moment, contactez les services d’urgence locaux (112) ou $crisisLine.';
  }

  @override
  String get assessGetHelpNow => 'Obtenir de l’aide';

  @override
  String get assessRemindToast =>
      'Nous vous le rappellerons une fois, dans deux semaines';

  @override
  String get assessStartAgainTitle => 'Recommencer ?';

  @override
  String assessStartAgainBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Vos $count réponses enregistrées seront effacées. Cette action est irréversible.',
      one:
          'Votre réponse enregistrée sera effacée. Cette action est irréversible.',
    );
    return '$_temp0';
  }

  @override
  String get assessKeepMyAnswers => 'Garder mes réponses';

  @override
  String assessSharedWith(String name) {
    return 'Partagé avec $name';
  }

  @override
  String get assessSharedBody =>
      'Cette personne voit ce résultat, sa date et sa version. Pas vos réponses détaillées.';

  @override
  String get assessStop => 'Arrêter';

  @override
  String get assessStopSharing => 'Arrêter le partage';

  @override
  String get assessSharingStopped => 'Partage arrêté';

  @override
  String get assessHowWorkedOut => 'Comment c’est calculé';

  @override
  String get assessHowWorkedOutBody =>
      'Chaque réponse a une valeur fixe. Nous les additionnons selon des règles de calcul éprouvées, jamais par IA, et plaçons le total dans l’une des trois zones. Les mêmes réponses donnent toujours le même résultat.';

  @override
  String get assessHowCheck => 'Questionnaire';

  @override
  String assessHowCheckValue(String check, String code) {
    return '$check ($code)';
  }

  @override
  String get assessHowInstrumentVersion => 'Version de l’outil';

  @override
  String get assessHowScoringVersion => 'Version du calcul';

  @override
  String get assessHowWordingVersion => 'Version du texte';

  @override
  String get assessHowYourTotal => 'Votre total';

  @override
  String assessHowTotalValue(int score, int min, int max) {
    return '$score (de $min à $max possible)';
  }

  @override
  String get assessHowYourScore => 'Votre score';

  @override
  String assessHowAverageValue(String score, String min, String max) {
    return 'Moyenne $score (de $min à $max)';
  }

  @override
  String assessHowPercentValue(String percent, int score, int max) {
    return '$percent % (total $score sur $max)';
  }

  @override
  String assessHowCountValue(int score, int max) {
    return '$score questions de dépistage remplies sur $max';
  }

  @override
  String get assessHowSource => 'Source';

  @override
  String get assessHowSkipped => 'Passées';

  @override
  String get assessHowCompleted => 'Terminé le';

  @override
  String get assessHowWorkedOutNote =>
      'Un total seul ne sert jamais à poser un diagnostic ni à décider d’un traitement. Seul·e un·e professionnel·le qualifié·e peut le faire, au cours d’une vraie conversation.';

  @override
  String get assessShareTitle => 'Partager ou télécharger';

  @override
  String assessShareWith(String name) {
    return 'Partager avec $name';
  }

  @override
  String get assessYourProfessional => 'votre professionnel·le';

  @override
  String get assessShareBeforeConsultation =>
      'Avant votre prochaine consultation';

  @override
  String assessShareAgreeSemantic(String name) {
    return 'J’accepte de partager ce résultat, sa date et sa version avec $name';
  }

  @override
  String assessShareAgree(String name) {
    return 'J’accepte de partager ce résultat, sa date et sa version avec $name. Je peux arrêter le partage à tout moment.';
  }

  @override
  String get assessShareResult => 'Partager le résultat';

  @override
  String assessShareAlready(String name) {
    return 'Ce résultat est partagé avec $name.';
  }

  @override
  String get assessDownloadSummary => 'Télécharger un résumé (PDF)';

  @override
  String get assessSummarySaved => 'Résumé enregistré dans vos téléchargements';

  @override
  String get assessShareNote =>
      'Vos réponses détaillées ne sont jamais partagées. Un résumé contient le questionnaire, la date, la version et la zone, avec la mention sur le dépistage.';

  @override
  String get assessWhyTitle => 'Pourquoi nous posons cette question';

  @override
  String assessWhyTopic(String topic) {
    return 'Cette question porte sur : $topic.';
  }

  @override
  String get assessWhyPrivacy =>
      'Vos réponses restent privées, sauf si vous choisissez de les partager. Vous pouvez faire une pause à tout moment.';

  @override
  String get assessGotIt => 'Compris';

  @override
  String get assessLockedTitle => 'Ce n’est pas encore disponible pour vous';

  @override
  String get assessLockedBody =>
      'Les dépistages ciblés s’ouvrent après un premier échange avec un·e professionnel·le, pour que quelqu’un puisse revoir le résultat avec vous.';

  @override
  String get assessBackToAssessments => 'Retour aux questionnaires';

  @override
  String get assessNotFoundTitle => 'Questionnaire introuvable';

  @override
  String get assessNotFoundBody =>
      'Il a peut-être été renommé ou retiré. Vos réponses et résultats enregistrés sont en sécurité.';

  @override
  String get assessFirstResult =>
      'Votre premier résultat pour ce questionnaire.';

  @override
  String assessLastTime(String date, String band) {
    return 'La dernière fois, $date : $band.';
  }

  @override
  String get assessHistoryLink => 'Historique';

  @override
  String get assessConsentScreening =>
      'Je comprends qu’il s’agit d’un dépistage, pas d’un diagnostic';

  @override
  String get assessConsentRequired => 'Nécessaire pour continuer';

  @override
  String get assessConsentProcess =>
      'Traiter mes réponses pour afficher mon résultat';

  @override
  String assessConsentShare(String name) {
    return 'Partager ce résultat avec $name';
  }

  @override
  String get assessConsentShareDetail =>
      'Facultatif · avant votre prochaine consultation';

  @override
  String get assessScreeningEyebrow => 'DÉPISTAGE';

  @override
  String assessAboutMinutes(int minutes) {
    return 'Environ $minutes min';
  }

  @override
  String get assessSkipAnyQuestion => 'Passez les questions que vous voulez';

  @override
  String get assessBoundaryNote =>
      'Un résultat de dépistage n’est pas un diagnostic. Seul·e un·e professionnel·le qualifié·e peut poser un diagnostic ou recommander un traitement.';

  @override
  String get assessExpectPrivate =>
      'Privé. Personne ne voit vos réponses, sauf si vous choisissez de partager un résultat.';

  @override
  String get assessExpectPause =>
      'Faites une pause à tout moment. Les réponses sont gardées 7 jours, sur tous vos appareils.';

  @override
  String get assessExpectOnScreen =>
      'Votre résultat s’affiche à l’écran, jamais dans une notification.';

  @override
  String get assessBeforeYouStart => 'Avant de commencer';

  @override
  String assessConsentSemantic(String title, String detail) {
    return '$title. $detail';
  }

  @override
  String assessSourceLicensed(String code) {
    return 'Les questions viennent du $code, utilisé sous licence et revu par notre équipe clinique.';
  }

  @override
  String get assessSourceOwn =>
      'Les questions ont été rédigées en langage simple par l’équipe clinique de Mettafy.';

  @override
  String get assessStartCheck => 'Commencer le questionnaire';

  @override
  String get assessTickToContinue =>
      'Cochez les deux premières cases pour continuer.';

  @override
  String get assessHistoryNote =>
      'Les résultats sont comparés uniquement à vos propres résultats précédents pour le même questionnaire. Vous pouvez supprimer n’importe lequel.';

  @override
  String assessRecordMeta(String date, String code, String version) {
    return '$date · $code · version $version';
  }

  @override
  String get assessDeleteTitle => 'Supprimer ce résultat ?';

  @override
  String assessDeleteBody(String check, String date) {
    return 'Votre $check du $date sera retiré de votre historique et de tout ce que vous avez partagé. Cette action est irréversible.';
  }

  @override
  String get assessKeepIt => 'Le garder';

  @override
  String get assessDelete => 'Supprimer';

  @override
  String get assessResultDeleted => 'Résultat supprimé';

  @override
  String get assessFilterAll => 'Tous';

  @override
  String assessHistoryRowSemantic(String check, String date, String badge) {
    return '$check, $date, $badge. Appui long pour supprimer.';
  }

  @override
  String assessDeleteRecordLabel(String check, String date) {
    return 'Supprimer $check du $date';
  }

  @override
  String get assessNoResultsTitle => 'Pas encore de résultats';

  @override
  String get assessNoResultsBody =>
      'Après votre premier questionnaire, les résultats s’affichent ici pour que vous puissiez voir leur évolution dans le temps.';

  @override
  String get assessTakeWellbeingCheck => 'Faire le questionnaire de bien-être';

  @override
  String assessNoResultYetBody(String check) {
    return 'Après votre premier $check, votre résultat s’affiche ici pour que vous puissiez voir son évolution dans le temps.';
  }

  @override
  String assessTakeCheck(String check) {
    return 'Faire le $check';
  }

  @override
  String get assessNewerInProgress =>
      'Un questionnaire plus récent est en cours';

  @override
  String assessQuestionOf(int number, int total) {
    return 'Question $number sur $total';
  }

  @override
  String get assessPause => 'Pause';

  @override
  String assessQuestionAbout(String topic) {
    return 'Sujet : $topic';
  }

  @override
  String get assessAnswerGroup => 'Réponse';

  @override
  String get assessSkipQuestion => 'Passer cette question';

  @override
  String get assessWhyAsked => 'Pourquoi cette question ?';

  @override
  String get assessPreviousQuestion => 'Question précédente';

  @override
  String get assessPauseTitle => 'Faire une pause ici ?';

  @override
  String get assessPauseNothingSaved =>
      'Rien n’est encore enregistré. Vous pouvez commencer quand vous voulez.';

  @override
  String assessPauseSaved(int count, int question) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Vos $count réponses sont gardées 7 jours. Vous pourrez reprendre à la question $question sur n’importe quel appareil.',
      one:
          'Votre réponse est gardée 7 jours. Vous pourrez reprendre à la question $question sur n’importe quel appareil.',
    );
    return '$_temp0';
  }

  @override
  String get assessKeepGoing => 'Continuer';

  @override
  String get assessLeave => 'Quitter';

  @override
  String get assessSaveAndExit => 'Enregistrer et quitter';

  @override
  String get assessDiscardAnswers => 'Effacer mes réponses';

  @override
  String get assessExpiredTitle =>
      'Session fermée pour protéger votre confidentialité';

  @override
  String assessExpiredBody(int count, int question) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Vous vous êtes absenté·e un moment. Vos $count réponses sont enregistrées, et vous reviendrez directement à la question $question.',
      one:
          'Vous vous êtes absenté·e un moment. Votre réponse est enregistrée, et vous reviendrez directement à la question $question.',
    );
    return '$_temp0';
  }

  @override
  String get assessLogInAgain => 'Se reconnecter';

  @override
  String get assessNotNow => 'Pas maintenant';

  @override
  String get assessSafetyTitle => 'Merci de nous l’avoir dit';

  @override
  String get assessSafetyBody =>
      'L’une de vos réponses indique que vous avez eu des pensées de ne plus être là, ou de vous faire du mal. C’est lourd à porter, et vous n’avez pas à le porter seul·e. Parler à quelqu’un peut aider, dès maintenant.';

  @override
  String get assessSafetyTalkNow => 'Parler à quelqu’un maintenant';

  @override
  String assessSafetyTalkNowDetail(String crisisLine) {
    return 'Gratuit et confidentiel · $crisisLine';
  }

  @override
  String get assessSafetyBookPro =>
      'Prendre rendez-vous avec un·e professionnel·le';

  @override
  String get assessSafetyDanger =>
      'Si vous êtes en danger immédiat, contactez les services d’urgence locaux (112).';

  @override
  String get assessSafetyPrivacy =>
      'Votre réponse reste liée à ce questionnaire pour que votre résultat puisse proposer la bonne étape suivante. Elle n’est pas partagée, sauf si vous le choisissez.';

  @override
  String get assessSafetyGetSupport => 'Obtenir du soutien maintenant';

  @override
  String get assessSafetyContinue => 'Continuer le questionnaire';

  @override
  String get assessProcessingLabel => 'Calcul de votre résultat';

  @override
  String get assessProcessingOfflineTitle => 'Vos réponses sont enregistrées';

  @override
  String get assessProcessingTitle => 'Analyse de vos réponses';

  @override
  String get assessProcessingOfflineBody =>
      'Vous êtes hors ligne. Nous calculerons votre résultat dès que vous serez de nouveau en ligne. Il s’affichera ici, jamais dans une notification.';

  @override
  String get assessProcessingBody =>
      'Quelques secondes. Votre résultat s’affiche ici, jamais dans une notification.';

  @override
  String get assessTryAgain => 'Réessayer';

  @override
  String get assessShowResult => 'Afficher le résultat';

  @override
  String get assessPreviewTitle => 'Aperçu des états des questionnaires';

  @override
  String get assessPreviewTypical => 'Résultat · zone habituelle';

  @override
  String get assessPreviewMild => 'Résultat · plutôt élevé';

  @override
  String get assessPreviewElevated => 'Résultat · élevé';

  @override
  String get assessPreviewIncomplete => 'Résultat · incomplet';

  @override
  String get assessPreviewReview => 'Résultat · avis d’un·e professionnel·le';

  @override
  String get assessPreviewSafety => 'Question · réponse de sécurité';

  @override
  String get assessPreviewSafetyDetail => 'Écran intermédiaire de soutien';

  @override
  String get assessPreviewExpired => 'Question · session expirée';

  @override
  String get assessPreviewProcessing => 'Traitement';

  @override
  String get assessPreviewLocked => 'Dépistage ciblé · verrouillé';

  @override
  String get assessPreviewLockedDetail => 'Accès refusé';

  @override
  String get assessCentreIntro =>
      'De courts dépistages qui montrent où vous en êtes aujourd’hui. Ce n’est jamais un diagnostic.';

  @override
  String get assessByArea => 'PAR DOMAINE';

  @override
  String get assessTitle => 'Évaluer';

  @override
  String get assessHistoryTitle => 'Historique des questionnaires';

  @override
  String assessSavedToast(int question) {
    return 'Enregistré. Reprenez à la question $question quand vous voulez.';
  }

  @override
  String get assessLeaveTitle => 'Quitter sans enregistrer ?';

  @override
  String get assessLeaveBody =>
      'Vos réponses à ce questionnaire seront effacées. Cette action est irréversible.';

  @override
  String get assessDiscardAndLeave => 'Effacer et quitter';

  @override
  String assessSignedInToast(int question) {
    return 'Vous êtes connecté·e. Vous revoici à la question $question.';
  }

  @override
  String get assessSeeMyResult => 'Voir mon résultat';

  @override
  String get assessNext => 'Suivant';

  @override
  String get assessByAreaHeader => 'Par domaine';

  @override
  String get assessAssessments => 'Questionnaires';

  @override
  String get assessLatestResults => 'Derniers résultats';

  @override
  String get assessSeeAll => 'Tout voir';

  @override
  String assessLatestRowSemantic(String check, String date, String badge) {
    return '$check, $date, $badge';
  }

  @override
  String get assessBoundaryTitle => 'Dépistage, pas diagnostic';

  @override
  String get assessBoundaryScoring =>
      'Les résultats sont calculés selon des règles fixes et éprouvées, jamais par IA, et comparés uniquement à vos propres résultats précédents.';

  @override
  String get assessFocusedScreenings => 'Dépistages ciblés';

  @override
  String get assessAfterFirstConversation => 'Après un premier échange';

  @override
  String get assessTakeItAgain => 'Le refaire';

  @override
  String get assessHistoryVersionsNote =>
      'Un résultat de dépistage, pas un diagnostic. Les versions indiquent quels textes et calculs validés ont été utilisés.';

  @override
  String get assessResultCrumb => 'Résultat';

  @override
  String assessResultEyebrow(String date) {
    return 'Résultat du dépistage · $date';
  }

  @override
  String get assessResultFooter =>
      'Mettafy accompagne le bien-être. Mettafy ne pose pas de diagnostic.';

  @override
  String get assessMeansTitle => 'Ce que cela signifie';

  @override
  String get assessMeans1 =>
      'Où se situent vos réponses par rapport à la plupart des personnes qui font ce questionnaire.';

  @override
  String assessMeans2(String when) {
    return 'Votre ressenti sur $when.';
  }

  @override
  String get assessMeans3 =>
      'Un point de départ pour choisir ce qui pourrait aider.';

  @override
  String get assessNotMeansTitle => 'Ce que cela ne signifie pas';

  @override
  String get assessNotMeans1 =>
      'Ce n’est pas un diagnostic. Seul·e un·e professionnel·le qualifié·e peut poser un diagnostic.';

  @override
  String get assessNotMeans2 =>
      'Cela ne peut pas vous dire pourquoi vous vous sentez ainsi.';

  @override
  String get assessNotMeans3 =>
      'Ce n’est pas figé. Les résultats évoluent souvent, et vous pouvez le refaire.';

  @override
  String get assessShareCardBody =>
      'Pour ne pas avoir à tout réexpliquer. Uniquement avec votre consentement, et vous pouvez arrêter à tout moment.';

  @override
  String assessChangeBetter(String date) {
    return 'Mieux que le $date : un changement assez important pour compter.';
  }

  @override
  String assessChangeWorse(String date) {
    return 'Plus difficile que le $date : un changement assez important pour compter.';
  }

  @override
  String assessChangeSame(String date) {
    return 'À peu près comme le $date. Les petites variations sont normales.';
  }

  @override
  String assessRecheckOn(String date) {
    return 'Un bon moment pour refaire le point : $date.';
  }

  @override
  String get assessSuggestStart =>
      'Suggéré parce que c\'est le moyen le plus rapide de voir par où commencer.';

  @override
  String assessSuggestAreaStoodOut(String area, String date) {
    return 'Suggéré parce que $area ressortait dans votre bilan de bien-être du $date.';
  }

  @override
  String assessSuggestRecheck(String date) {
    return 'Suggéré parce qu\'il est temps de voir comment les choses ont évolué depuis votre bilan du $date.';
  }

  @override
  String get assessInsDailyLifeTopic =>
      'À quel point ces problèmes ont rendu difficiles le travail, la vie à la maison ou les relations avec les autres';

  @override
  String get assessHowDailyLife => 'Effet sur la vie quotidienne';

  @override
  String get assessTrendTitle => 'Vos résultats au fil du temps';

  @override
  String get assessTrendHigherBetter => 'Plus haut, c\'est mieux.';

  @override
  String get assessTrendHigherHarder =>
      'Plus haut signifie que les choses ont été plus difficiles.';

  @override
  String assessTrendSemantic(int count, String from, String to, String value) {
    return '$count résultats du $from au $to. Dernier : $value.';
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
  String get billPayOnWeb => 'Pour l’instant, payez sur le web.';

  @override
  String get billCheckoutLoadFailed =>
      'Le paiement Razorpay n’a pas pu se charger. Vérifiez votre connexion et réessayez.';

  @override
  String get billCrisisAlwaysFree =>
      'L’aide en cas de crise est toujours gratuite.';

  @override
  String get billFewerThan20 => 'moins de 20';

  @override
  String get billDemoPaymentLabel =>
      'Paiement de démo — aucun argent n’est débité';

  @override
  String billDemoBody(String amount) {
    return 'Les paiements sont en mode démo, rien n’est facturé. Choisissez comment ce paiement de $amount doit se terminer.';
  }

  @override
  String billDemoBodyFor(String amount, String description) {
    return 'Les paiements sont en mode démo, rien n’est facturé. Choisissez comment ce paiement de $amount pour $description doit se terminer.';
  }

  @override
  String get billDemoSucceeds => 'Le paiement réussit';

  @override
  String get billDemoPending =>
      'Le paiement est toujours en cours de confirmation';

  @override
  String get billDemoFails => 'Le paiement échoue';

  @override
  String get billWelcomePro => 'Bienvenue dans Mettafy Pro. Merci.';

  @override
  String get billPendingTitle => 'Paiement en cours de confirmation';

  @override
  String get billPendingBody =>
      'Cela peut prendre jusqu’à une minute. Votre formule démarre dès que le paiement est confirmé. Si l’argent a quitté votre compte et que rien ne change dans l’heure, il vous est remboursé automatiquement.';

  @override
  String get billLater => 'Plus tard';

  @override
  String get billCheckAgain => 'Vérifier à nouveau';

  @override
  String get billPaymentFailed =>
      'Le paiement n’est pas passé. Vous n’avez pas été débité·e.';

  @override
  String get billProBadge => 'Pro';

  @override
  String get billUpgradeTitle =>
      'Les tendances sur le long terme sont incluses dans Mettafy Pro';

  @override
  String get billUpgradeBody =>
      'La vue sur 3 mois et le rapport trimestriel sont inclus dans Mettafy Pro. Les vues semaine et mois restent gratuites.';

  @override
  String get billUpgradeBack => 'Afficher le dernier mois';

  @override
  String get billSeeMettafyPro => 'Découvrir Mettafy Pro';

  @override
  String billSaveWithPro(String amount) {
    return 'Économisez $amount avec Pro';
  }

  @override
  String billPlanCardPro(int pct) {
    return '$pct % de réduction sur chaque consultation';
  }

  @override
  String billPlanCardProUntil(int pct, String date) {
    return '$pct % de réduction sur chaque consultation · Payé jusqu’au $date';
  }

  @override
  String get billGetMettafyPro => 'Passer à Mettafy Pro';

  @override
  String billPlanCardFree(int pct) {
    return '$pct % de réduction sur les consultations et tendances sur 3 mois';
  }

  @override
  String billPlanCardFreeFrom(int pct, String price) {
    return '$pct % de réduction sur les consultations et tendances sur 3 mois · à partir de $price/mois';
  }

  @override
  String billConsultNote(int pct) {
    return 'Les membres Pro économisent $pct % sur chaque consultation.';
  }

  @override
  String get billSeePro => 'Découvrir Pro';

  @override
  String billSavingsNote(String amount) {
    return 'Avec Pro, vous auriez économisé $amount sur vos consultations cette année.';
  }

  @override
  String get billOfferOptedOut =>
      'Nous ne vous montrerons plus d’offres. Pro reste disponible dans Paramètres → Abonnement.';

  @override
  String billOfferTitle(int pct) {
    return 'Économisez $pct % sur chaque consultation';
  }

  @override
  String billOfferBody(int pct) {
    return 'Mettafy Pro retire $pct % sur chaque réservation et débloque les tendances sur 3 mois. Votre professionnel·le reçoit quand même la totalité de ses honoraires.';
  }

  @override
  String get billMonthly => 'Mensuel';

  @override
  String get billAnnual => 'Annuel';

  @override
  String billPriceMonth(String price) {
    return '$price par mois';
  }

  @override
  String billPriceYear(String price) {
    return '$price par an';
  }

  @override
  String billPriceYearMonthly(String price, String monthly) {
    return '$price par an · $monthly/mois';
  }

  @override
  String billSavePercent(int pct) {
    return 'Économisez $pct %';
  }

  @override
  String get billGetPro => 'Passer à Pro';

  @override
  String get billNotNow => 'Pas maintenant';

  @override
  String get billDontShowOffers => 'Ne plus afficher les offres';

  @override
  String get billCrisisFreeAnyPlan =>
      'L’aide en cas de crise est toujours gratuite, quelle que soit la formule.';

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
  String get capQuestionToday => 'Comment s’est passée votre journée ?';

  @override
  String get capQuestionLookingForward =>
      'Quelle est une chose que vous attendez avec plaisir ?';

  @override
  String get capVoiceCheckInTitle => 'Bilan vocal';

  @override
  String get capVideoConfirmTitle => 'Enregistrer aussi la vidéo ?';

  @override
  String get capVideoConfirmBody =>
      'La vidéo sert uniquement pour cette séance et n’est jamais analysée pour détecter des émotions. Elle est supprimée une fois traitée, sauf si vous avez choisi de garder les enregistrements. Vous pouvez couper la caméra à tout moment.';

  @override
  String get capVideoConfirmTurnOn => 'Activer la vidéo';

  @override
  String get capNotNow => 'Pas maintenant';

  @override
  String get capMicrophone => 'Micro';

  @override
  String get capMicrophoneHint => 'Dites quelques mots';

  @override
  String get capMicGood => 'On vous entend';

  @override
  String get capMicCheck => 'Trop faible';

  @override
  String get capCamera => 'Caméra';

  @override
  String get capCameraHint => 'Facultative pour ce bilan';

  @override
  String get capCameraGood => 'Fonctionne';

  @override
  String get capCameraCheck => 'Introuvable';

  @override
  String get capQualityChecks => 'Vérifications de qualité';

  @override
  String get capCheckAgain => 'Vérifier à nouveau';

  @override
  String get capQualityNote =>
      'Une pièce calme et une lumière stable aident. Rien n’est enregistré pendant cette vérification, et aucun de ces points ne vous empêchera de continuer.';

  @override
  String get capStartWithVoice => 'Commencer avec la voix';

  @override
  String get capUseVideo => 'Utiliser aussi la vidéo';

  @override
  String get capStepDeviceCheck => 'Vérification de l’appareil';

  @override
  String get capDeviceCheckTitle => 'Vérifions votre micro et votre caméra';

  @override
  String get capDiscardTitle => 'Arrêter et supprimer ?';

  @override
  String get capDiscardBody =>
      'Rien de ce bilan n’est conservé. Vous pouvez réessayer quand vous voulez, ou utiliser un questionnaire.';

  @override
  String get capDiscardConfirm => 'Arrêter et supprimer';

  @override
  String get capKeepRecording => 'Continuer l’enregistrement';

  @override
  String get capRecordingDiscarded => 'Enregistrement supprimé';

  @override
  String get capNoiseHint =>
      'C’est un peu bruyant. Continuez, ou installez-vous dans un endroit plus calme.';

  @override
  String get capFramingHint =>
      'Décalez-vous un peu vers le centre pour que votre visage soit dans le contour.';

  @override
  String get capCameraOff => 'Couper la caméra et continuer avec la voix';

  @override
  String get capStartAgain => 'Recommencer';

  @override
  String get capFinishRecording => 'Terminer l’enregistrement';

  @override
  String get capFinishQuestion => 'Terminer cette question';

  @override
  String get capResumeRecording => 'Reprendre l’enregistrement';

  @override
  String get capPauseRecording => 'Mettre l’enregistrement en pause';

  @override
  String capQuestionOf(int index, int total) {
    return 'Question $index sur $total';
  }

  @override
  String get capRecordingTime => 'Durée d’enregistrement';

  @override
  String get capCameraPreviewCaption =>
      'Aperçu de la caméra. Gardez votre visage dans le contour';

  @override
  String get capTalkHint =>
      'Parlez pendant environ une minute. Il n’y a pas de bonne réponse.';

  @override
  String get capProcessing => 'Traitement en cours';

  @override
  String get capListeningBack => 'Écoute en cours';

  @override
  String get capProcessingKeep =>
      'Environ 20 secondes. Vous avez choisi de garder l’enregistrement, il est donc conservé 7 jours.';

  @override
  String get capProcessingDelete =>
      'Environ 20 secondes. Votre enregistrement est supprimé dès que c’est terminé.';

  @override
  String get capSaveFailed => 'Impossible d’enregistrer ce bilan';

  @override
  String get capSimulatedNote =>
      'L’enregistrement est simulé dans cette version : aucun son ni aucune vidéo ne quitte encore votre appareil.';

  @override
  String get capBackToAssessments => 'Retour aux questionnaires';

  @override
  String get capBadgeOptional => 'Facultatif';

  @override
  String get capBadgeExperimental => 'Expérimental';

  @override
  String get capExplainLooksAtLead => 'Ce qui est analysé.';

  @override
  String get capExplainLooksAtBody =>
      'Le rythme, les pauses et l’énergie de votre voix, comparés uniquement à vos propres enregistrements précédents.';

  @override
  String get capExplainNeverLead => 'Ce qui n’est jamais fait.';

  @override
  String get capExplainNeverBody =>
      'Aucune émotion n’est lue sur votre visage, et aucune probabilité ni aucun diagnostic n’est jamais donné.';

  @override
  String get capExplainRecordingLead => 'Ce que devient l’enregistrement.';

  @override
  String get capExplainRecordingBody =>
      'Il est supprimé dès qu’il a été traité, sauf si vous choisissez de le garder.';

  @override
  String get capConsentVoice => 'Enregistrer ma voix pour ce bilan';

  @override
  String get capConsentVoiceHint => 'Nécessaire pour continuer';

  @override
  String get capConsentVideo => 'Enregistrer aussi la vidéo';

  @override
  String get capConsentVideoHint =>
      'Facultatif. Utilisée uniquement pour la séance, jamais analysée pour détecter des émotions.';

  @override
  String get capConsentKeep => 'Garder l’enregistrement ensuite';

  @override
  String get capConsentKeepOn =>
      'Activé : conservé 7 jours, puis supprimé. Vous pouvez le supprimer avant à tout moment.';

  @override
  String get capConsentKeepOff => 'Désactivé : supprimé dès qu’il est traité';

  @override
  String capConsentShare(String name) {
    return 'Partager le résumé avec $name';
  }

  @override
  String get capConsentShareGeneric =>
      'Partager le résumé avec votre professionnel·le';

  @override
  String get capConsentShareOn =>
      'Activé : cette personne voit le résumé, jamais l’enregistrement';

  @override
  String get capConsentShareOff => 'Désactivé : vous seul·e pouvez le voir';

  @override
  String capNotSaved(String error) {
    return 'Non enregistré : $error';
  }

  @override
  String get capPrivacyNote =>
      'Les enregistrements sont chiffrés, jamais utilisés à des fins publicitaires, et jamais partagés avec un·e professionnel·le sauf si vous l’activez.';

  @override
  String capStepTitle(int step, int total, String label) {
    return 'Étape $step sur $total · $label';
  }

  @override
  String capStepOf(int step, int total) {
    return 'Étape $step sur $total';
  }

  @override
  String get capChecking => 'Vérification…';

  @override
  String get capCameraPreview => 'Aperçu de la caméra';

  @override
  String capQualitySemantics(String title, String status) {
    return '$title : $status';
  }

  @override
  String get capLight => 'Lumière';

  @override
  String get capLightGood => 'Lumière stable sur votre visage';

  @override
  String get capLightFix =>
      'Un peu sombre. Tournez-vous vers une fenêtre ou une lampe si possible.';

  @override
  String get capNoise => 'Bruit de fond';

  @override
  String get capNoiseGood => 'Assez calme';

  @override
  String get capNoiseFix =>
      'Un peu de bruit. Un endroit plus calme aide, mais vous pouvez continuer.';

  @override
  String get capFraming => 'Cadrage';

  @override
  String get capFramingGood => 'Visage dans le contour';

  @override
  String get capFramingFix => 'Décalez-vous un peu vers le centre.';

  @override
  String capRecordingClock(String time) {
    return 'Enregistrement · $time';
  }

  @override
  String capPausedClock(String time) {
    return 'En pause · $time';
  }

  @override
  String get capDismiss => 'Fermer';

  @override
  String get capLoadFailed => 'Impossible de charger ce bilan';

  @override
  String get capCheckConnection => 'Vérifiez votre connexion et réessayez.';

  @override
  String get capEmptyTitle => 'Pas encore de bilans';

  @override
  String get capEmptyBody =>
      'Les bilans vocaux sont facultatifs. Quand vous en faites un, son résumé s’affiche ici.';

  @override
  String get capEmptyAction => 'Commencer un bilan';

  @override
  String get capNoticedEyebrow => 'Ce que nous avons remarqué';

  @override
  String capFeatureSemantics(String label, String value, String explain) {
    return '$label : $value. $explain';
  }

  @override
  String get capMeaningEyebrow => 'Ce que cela peut vouloir dire';

  @override
  String get capCertaintyEyebrow => 'Degré de certitude';

  @override
  String get capLimitsTitle => 'Limites de ce bilan';

  @override
  String get capLimitExperimental =>
      'Expérimental, et non validé comme outil clinique.';

  @override
  String get capLimitAffectedBy =>
      'Influencé par le bruit de fond, un rhume et la langue que vous parlez.';

  @override
  String get capLimitNoScore =>
      'Jamais présenté sous forme de score ou de probabilité, et jamais utilisé seul pour suggérer un résultat.';

  @override
  String get capNotADiagnosis =>
      'Ceci n’est pas un diagnostic. Seul·e un·e professionnel·le qualifié·e peut poser un diagnostic ou recommander un traitement.';

  @override
  String get capTalkSemantics => 'En parler avec votre compagnon IA';

  @override
  String get capAiCompanion => 'Compagnon IA';

  @override
  String get capTalkTitle => 'En parler';

  @override
  String get capTalkSubtitle => 'Avec votre compagnon IA';

  @override
  String capRetentionNote(String note) {
    return '$note Ce résumé reste jusqu’à ce que vous le supprimiez.';
  }

  @override
  String get capKeptTitle => 'Enregistrement conservé 7 jours';

  @override
  String get capKeptBodyAfter7Days =>
      'Vous avez choisi de le garder. Il sera supprimé automatiquement après 7 jours.';

  @override
  String capKeptBodyOn(String date) {
    return 'Vous avez choisi de le garder. Il sera supprimé automatiquement le $date.';
  }

  @override
  String get capDeleteNow => 'Supprimer maintenant';

  @override
  String get capDeleteRecordingTitle => 'Supprimer l’enregistrement ?';

  @override
  String get capDeleteRecordingBody =>
      'Le résumé reste. L’audio et la vidéo éventuelle sont supprimés immédiatement.';

  @override
  String get capDeleteRecordingConfirm => 'Supprimer l’enregistrement';

  @override
  String get capRecordingDeleted => 'Enregistrement supprimé';

  @override
  String get capStopSharing => 'Arrêter le partage';

  @override
  String get capShareWithPro => 'Partager avec un·e professionnel·le';

  @override
  String get capSharingStopped => 'Partage arrêté';

  @override
  String get capSummaryShared =>
      'Résumé partagé avec votre professionnel·le. L’enregistrement n’est jamais partagé.';

  @override
  String get capDeleteCheckIn => 'Supprimer ce bilan';

  @override
  String get capDelete => 'Supprimer';

  @override
  String get capDeleteCheckInTitle => 'Supprimer ce bilan ?';

  @override
  String get capDeleteCheckInBody =>
      'Le résumé est supprimé de votre compte immédiatement et de nos sauvegardes sous 30 jours. Cette action est irréversible.';

  @override
  String get capDeletePermanently => 'Supprimer définitivement';

  @override
  String get capKeepIt => 'Le garder';

  @override
  String get capDeletedTitle => 'Bilan supprimé';

  @override
  String get capDeletedBody =>
      'Le résumé a disparu de votre compte et quittera nos sauvegardes sous 30 jours. Rien d’autre ne change : votre routine et vos résultats restent tels quels.';

  @override
  String get capContinue => 'Continuer';

  @override
  String get capUseQuestionnaire => 'Utiliser plutôt un questionnaire';

  @override
  String get capIntroTitle => 'Bilan vocal et vidéo';

  @override
  String get capIntroBody =>
      'Parlez pendant une minute au lieu de toucher des réponses. Certaines personnes trouvent plus facile de dire comment elles vont.';

  @override
  String get capStepConsent => 'Consentement';

  @override
  String get capVoiceNeeded =>
      'L’enregistrement vocal est nécessaire pour ce bilan. Un questionnaire fonctionne tout aussi bien.';

  @override
  String get capAgreeContinue => 'Accepter et continuer';

  @override
  String get capConsentTitle => 'Vous décidez de ce qui est enregistré';

  @override
  String get capConsentBody =>
      'Seul le premier choix est nécessaire. Modifiez-les plus tard dans les Paramètres.';

  @override
  String get capHowItWorks => 'Comment ça marche';

  @override
  String get capHowStep1 => 'Consentir à ce qui est enregistré';

  @override
  String get capHowStep2 => 'Vérification rapide du micro et de la caméra';

  @override
  String get capHowStep3 =>
      'Répondre à voix haute à deux questions, environ une minute chacune';

  @override
  String get capHowStep4 =>
      'Lire un court résumé, puis le garder ou le supprimer';

  @override
  String get capAssessmentsLink => 'Questionnaires';

  @override
  String get capWhatNext => 'Et ensuite';

  @override
  String get careNoTimesSoon => 'Pas de créneau prochainement';

  @override
  String get careScopeCardPsychiatrist =>
      'Peut évaluer, diagnostiquer et prescrire des médicaments.';

  @override
  String get careScopeCardClinical =>
      'Évaluation et psychothérapie. Ne prescrit pas.';

  @override
  String get careScopeCardCounsellingPsych =>
      'Thérapie par la parole pour le stress du quotidien et les relations. Ne prescrit pas.';

  @override
  String get careScopeCardCounsellor =>
      'Accompagnement et écoute. Ne pose pas de diagnostic et ne prescrit pas.';

  @override
  String get careExplainerPsychiatrist =>
      'Un·e médecin qui peut évaluer, diagnostiquer et prescrire des médicaments, et peut aussi proposer une thérapie.';

  @override
  String get careExplainerClinical =>
      'Un·e psychologue formé·e pour évaluer et proposer une thérapie psychologique structurée, comme les TCC. Ne prescrit pas de médicaments.';

  @override
  String get careExplainerCounsellingPsych =>
      'Un·e psychologue qui propose une thérapie par la parole pour le stress du quotidien, les relations, le deuil et les transitions de vie. Ne prescrit pas, et oriente vers un autre spécialiste pour une évaluation clinique.';

  @override
  String get careExplainerCounsellor =>
      'Offre un espace calme et concret pour parler. Ce n’est pas un·e clinicien·ne : ne pose pas de diagnostic, ne prescrit pas, et oriente vers d’autres spécialistes quand une évaluation clinique est nécessaire.';

  @override
  String get careCanDoPsychiatrist =>
      'Évaluer, diagnostiquer et prescrire des médicaments. Peut aussi proposer une thérapie.';

  @override
  String get careCanDoClinical =>
      'Évaluer et proposer une thérapie psychologique structurée.';

  @override
  String get careCanDoCounsellingPsych =>
      'Thérapie par la parole pour le stress du quotidien, les relations et le deuil.';

  @override
  String get careCanDoCounsellor =>
      'Écouter, soutenir et vous aider à y voir plus clair.';

  @override
  String get careCannotDoPsychiatrist =>
      'Propose généralement des suivis moins nombreux et plus courts qu’un·e thérapeute.';

  @override
  String get careCannotDoClinical => 'Ne prescrit pas de médicaments.';

  @override
  String get careCannotDoCounsellingPsych =>
      'Ne prescrit pas. Oriente vers d’autres spécialistes pour une évaluation clinique.';

  @override
  String get careCannotDoCounsellor =>
      'Pas un·e clinicien·ne. Ne pose pas de diagnostic et ne prescrit pas.';

  @override
  String get careGoodWhenPsychiatrist =>
      'Le sommeil, l’humeur ou l’inquiétude pèsent sur votre quotidien, ou vous voulez parler de médicaments.';

  @override
  String get careGoodWhenClinical =>
      'Vous voulez comprendre vos schémas et apprendre des outils sur plusieurs séances.';

  @override
  String get careGoodWhenCounsellingPsych =>
      'Quelque chose dans votre vie vous pèse et vous voulez un espace structuré pour en parler.';

  @override
  String get careGoodWhenCounsellor =>
      'Vous aimeriez que quelqu’un vous écoute le temps de retrouver vos repères.';

  @override
  String get carePluralPsychiatrists => 'Psychiatres';

  @override
  String get carePluralClinical => 'Psychologues cliniciens';

  @override
  String get carePluralCounsellingPsych => 'Psychologues conseil';

  @override
  String get carePluralCounsellors => 'Conseillers';

  @override
  String get careQualificationMdPsychiatry => 'MD (Psychiatrie)';

  @override
  String get careVerifiedRecently => 'récemment';

  @override
  String careTimeRange(String start, String end) {
    return '$start à $end';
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
  String get careToday => 'Aujourd’hui';

  @override
  String get careTomorrow => 'Demain';

  @override
  String careInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dans $count jours',
      one: 'Dans $count jour',
    );
    return '$_temp0';
  }

  @override
  String get careFreeWindowLabel => '24 heures';

  @override
  String get careRefundPeriod => '5 à 7 jours ouvrés';

  @override
  String get careWhenToday => 'Aujourd’hui';

  @override
  String get careWhenThisWeek => 'Cette semaine';

  @override
  String get careWhenEvenings => 'En soirée';

  @override
  String get careWhenWeekends => 'Le week-end';

  @override
  String get careFeeAny => 'Tous tarifs';

  @override
  String careFeeUpTo(String amount) {
    return 'Jusqu’à $amount';
  }

  @override
  String get careGenderWoman => 'Une femme';

  @override
  String get careGenderMan => 'Un homme';

  @override
  String get careShareResultsLabel => 'Mes derniers résultats de dépistage';

  @override
  String get careShareResultsDescription =>
      'Scores et zones des questionnaires terminés. Des résultats de dépistage, pas un diagnostic.';

  @override
  String get careShareTrendsLabel => 'Mes tendances sur quatre semaines';

  @override
  String get careShareTrendsDescription =>
      'Humeur, sommeil et pratiques sur les 28 derniers jours.';

  @override
  String get careShareAiSummaryLabel => 'Un résumé du compagnon IA';

  @override
  String get careShareAiSummaryDescription =>
      'Un court résumé que vous pouvez lire avant. Jamais la conversation elle-même.';

  @override
  String get careShareNothing => 'Rien de partagé';

  @override
  String get careShareResultsShort => 'derniers résultats de dépistage';

  @override
  String get careShareTrendsShort => 'tendances sur quatre semaines';

  @override
  String get careShareAiSummaryShort => 'résumé du compagnon IA';

  @override
  String get careListSeparator => ', ';

  @override
  String get careTabUpcoming => 'À venir';

  @override
  String get careTabPast => 'Passés';

  @override
  String get careTabCancelled => 'Annulés';

  @override
  String get careRatingHelpful => 'Utile';

  @override
  String get careRatingMixed => 'Mitigé';

  @override
  String get careRatingNotHelpful => 'Pas utile';

  @override
  String careReviewWeekOf(String date) {
    return 'Bilan · semaine du $date';
  }

  @override
  String get careYourProfessional => 'Votre professionnel·le';

  @override
  String get careProNotFoundTitle => 'Professionnel·le introuvable';

  @override
  String get careProNotFoundBody =>
      'Cette personne n’accepte peut-être plus de nouvelles réservations. Toutes les personnes listées dans la recherche sont vérifiées et disponibles.';

  @override
  String get careFindAProfessional => 'Trouver un·e professionnel·le';

  @override
  String get careAppointmentsTitle => 'Rendez-vous';

  @override
  String get careRemindersPrivacyNote =>
      'Les rappels n’affichent jamais le nom d’un·e professionnel·le sur votre écran de verrouillage.';

  @override
  String get careAppointmentTitle => 'Rendez-vous';

  @override
  String get careAppointmentNotFoundTitle => 'Rendez-vous introuvable';

  @override
  String get careAppointmentNotFoundBody =>
      'Il a peut-être été déplacé ou supprimé.';

  @override
  String get careAllAppointments => 'Tous les rendez-vous';

  @override
  String get careBookingTitle => 'Réservation';

  @override
  String get careBookingClosePending =>
      'Fermer, la réservation reste en attente';

  @override
  String get careBookingBackToReview => 'Retour au récapitulatif';

  @override
  String get careViewAppointment => 'Voir le rendez-vous';

  @override
  String get careBackToHome => 'Retour à l’accueil';

  @override
  String get careYourAppointments => 'Vos rendez-vous';

  @override
  String get careFilters => 'Filtres';

  @override
  String careFiltersOn(int count) {
    return 'Filtres, $count actifs';
  }

  @override
  String get careNoMatches => 'Aucun résultat';

  @override
  String careVerifiedProCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count professionnel·les vérifié·es',
      one: '$count professionnel·le vérifié·e',
    );
    return '$_temp0';
  }

  @override
  String get careRegistrationCheckedNote =>
      'Mettafy vérifie l’inscription professionnelle de chaque praticien·ne avant qu’on puisse réserver avec cette personne.';

  @override
  String get careRemoveFromSaved => 'Retirer des favoris';

  @override
  String get careSaveProfile => 'Enregistrer le profil';

  @override
  String get careSavedToList => 'Ajouté à votre liste';

  @override
  String get careRemovedFromSaved => 'Retiré des favoris';

  @override
  String get careSeeAllAvailability => 'Voir toutes les disponibilités';

  @override
  String careTabWithCount(String label, int count) {
    return '$label · $count';
  }

  @override
  String careCarePlanLinkSemantics(String name, String date) {
    return 'Votre plan de soins, rédigé par $name. Mis à jour le $date';
  }

  @override
  String get careYourCarePlan => 'Votre plan de soins';

  @override
  String careWrittenByUpdated(String name, String date) {
    return 'Rédigé par $name · mis à jour le $date';
  }

  @override
  String get careOfflineTitle => 'Vous êtes hors ligne';

  @override
  String get careLoadFailedTitle => 'Impossible de charger ce contenu';

  @override
  String get careCheckConnection => 'Vérifiez votre connexion et réessayez.';

  @override
  String get careAppointmentMissingTitle => 'Rendez-vous introuvable';

  @override
  String get careAppointmentMissingBody =>
      'Il a peut-être été annulé ou déplacé.';

  @override
  String get careSearchHint => 'Nom, langue ou difficulté';

  @override
  String get careSearchLabel => 'Rechercher par nom, langue ou difficulté';

  @override
  String get careTypeOfProfessional => 'Type de professionnel·le';

  @override
  String get careKindAll => 'Tous';

  @override
  String get careClearFilters => 'Effacer les filtres';

  @override
  String get careClear => 'Effacer';

  @override
  String get careCredentialsVerified => 'Diplômes vérifiés';

  @override
  String careProCardSemantics(
    String name,
    String kind,
    String scope,
    String next,
    String languages,
    String fee,
  ) {
    return '$name, $kind. $scope Prochain créneau : $next. $languages. $fee';
  }

  @override
  String careKindQualification(String kind, String qualification) {
    return '$kind · $qualification';
  }

  @override
  String careNextSlot(String time) {
    return 'Prochain : $time';
  }

  @override
  String get careKindGuideCardSemantics =>
      'Vous ne savez pas qui consulter ? Ce que chaque type de professionnel·le peut faire ou non';

  @override
  String get careNotSureWhoToSee => 'Vous ne savez pas qui consulter ?';

  @override
  String get careKindGuideCardBody =>
      'Ce que chaque type de professionnel·le peut faire ou non';

  @override
  String get careKindGuideTitle => 'Quel·le professionnel·le me convient ?';

  @override
  String get careKindGuideIntro =>
      'Chacun·e est une bonne première étape. En cas de doute, un·e conseiller·ère ou un·e psychologue peut vous aider à choisir et vous orienter.';

  @override
  String get careClinician => 'Clinicien·ne';

  @override
  String get careNotAClinician => 'Pas clinicien·ne';

  @override
  String careSeeKind(String kinds) {
    return 'Voir les $kinds';
  }

  @override
  String get careNeedHelpNowLead => 'Besoin d’aide tout de suite ? ';

  @override
  String careNeedHelpNowBody(String crisisLine) {
    return 'Utilisez Aide immédiate, ou appelez $crisisLine. C’est gratuit et toujours disponible.';
  }

  @override
  String get careFilterProfessional => 'Professionnel·le';

  @override
  String get careFilterConsultationType => 'Type de consultation';

  @override
  String get careFilterLanguage => 'Langue';

  @override
  String get careFilterWhen => 'Quand';

  @override
  String get careFilterFee => 'Tarif par séance';

  @override
  String get careFilterPreferToSee => 'Je préfère consulter';

  @override
  String get careNoPreference => 'Pas de préférence';

  @override
  String get careClearAll => 'Tout effacer';

  @override
  String get careNoMatchesYet => 'Pas encore de résultat';

  @override
  String careShowProfessionals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Afficher $count professionnel·les',
      one: 'Afficher $count professionnel·le',
    );
    return '$_temp0';
  }

  @override
  String careNoResultsQuery(String query) {
    return 'Aucun résultat pour « $query ». Essayez un nom, une langue ou une difficulté comme le sommeil.';
  }

  @override
  String careNoResultsFilters(String filters) {
    return 'Personne ne correspond à cette combinaison cette semaine : $filters. Élargir un filtre aide généralement.';
  }

  @override
  String get careNoResultsTitle => 'Personne ne correspond à tous ces filtres';

  @override
  String get careClearSearch => 'Effacer la recherche';

  @override
  String careRemoveFilter(String filter) {
    return 'Retirer « $filter »';
  }

  @override
  String get careClearAllFilters => 'Effacer tous les filtres';

  @override
  String careListAnd(String items, String last) {
    return '$items et $last';
  }

  @override
  String careRatingSummary(String rating, int count, int years) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count avis',
      one: '$count avis',
    );
    String _temp1 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years ans',
      one: '$years an',
    );
    return '$rating sur $_temp0 · $_temp1 d’exercice';
  }

  @override
  String careWhatKindDoes(String kind) {
    return 'Ce que fait un·e $kind';
  }

  @override
  String get careCompareKinds => 'Comparer les types de professionnel·les';

  @override
  String get careCredentials => 'Diplômes';

  @override
  String get careQualification => 'Qualification';

  @override
  String get careRegistration => 'Inscription professionnelle';

  @override
  String get careVerifiedByMettafy => 'Vérifié par Mettafy';

  @override
  String get careExperience => 'Expérience';

  @override
  String careYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ans',
      one: '$count an',
    );
    return '$_temp0';
  }

  @override
  String get careLanguages => 'Langues';

  @override
  String get careBasedIn => 'Basé·e à';

  @override
  String careBasedInValue(String city) {
    return '$city · consulte en ligne dans toute l’Inde';
  }

  @override
  String get careConsultations => 'Consultations';

  @override
  String careModeMinutes(String mode, int minutes) {
    return '$mode · $minutes min';
  }

  @override
  String careFreeCancelBefore(String window) {
    return 'Annulation ou report gratuits jusqu’à $window avant le début.';
  }

  @override
  String get careAbout => 'À propos';

  @override
  String get careNextAvailable => 'Prochaines disponibilités';

  @override
  String get careNoOpenTimesThreeWeeks =>
      'Aucun créneau libre dans les trois prochaines semaines.';

  @override
  String get careWhatPeopleSay => 'Ce qu’en disent les gens';

  @override
  String careRatedSemantics(String rating, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count avis',
      one: '$count avis',
    );
    return 'Noté $rating sur 5 d’après $_temp0';
  }

  @override
  String careRatingShort(String rating, int count) {
    return '$rating · $count';
  }

  @override
  String get careReviewsNote =>
      'Les avis viennent de personnes qui ont terminé une séance. Les noms ne sont jamais affichés.';

  @override
  String careQuoted(String text) {
    return '« $text »';
  }

  @override
  String careBookingStepOf(int step, int total) {
    return 'Réservation · étape $step sur $total';
  }

  @override
  String careStepOf(int step, int total) {
    return 'Étape $step sur $total';
  }

  @override
  String get careMorning => 'Matin';

  @override
  String get careAfternoon => 'Après-midi';

  @override
  String get careEvening => 'Soir';

  @override
  String get carePreviousWeek => 'Semaine précédente';

  @override
  String get careNextWeek => 'Semaine suivante';

  @override
  String get careDotMeansOpen =>
      'Un point signifie qu’il y a des créneaux libres ce jour-là.';

  @override
  String careSlotJustBooked(String time) {
    return 'Le créneau de $time vient d’être réservé par quelqu’un d’autre';
  }

  @override
  String get careSlotJustBookedBody =>
      'Vous n’avez rien payé. Choisissez un autre horaire ci-dessous.';

  @override
  String get careDismiss => 'Fermer';

  @override
  String get careThatDidntWork => 'Ça n’a pas fonctionné';

  @override
  String careNoTimesLeftOn(String weekday) {
    return 'Plus de créneau le $weekday';
  }

  @override
  String get carePickDayWithDot =>
      'Choisissez un jour avec un point, ou essayez la semaine suivante.';

  @override
  String get careTimesInIst =>
      'Horaires affichés dans votre fuseau horaire, l’heure normale de l’Inde (IST).';

  @override
  String careSlotBookedSemantics(String time) {
    return '$time, réservé';
  }

  @override
  String get careShareBeforeSession => 'Partager avant la séance';

  @override
  String careShareConsentNote(String name) {
    return 'Vous choisissez ce que $name peut voir, et pouvez arrêter le partage à tout moment. Rien d’autre de Mettafy n’est partagé.';
  }

  @override
  String careNameKind(String name, String kind) {
    return '$name · $kind';
  }

  @override
  String get careConsultationFee => 'Tarif de la consultation';

  @override
  String get careProSaving => 'Réduction Pro';

  @override
  String careMinusAmount(String amount) {
    return '−$amount';
  }

  @override
  String get careTaxesAndCharges => 'Taxes et frais';

  @override
  String get careIncluded => 'Inclus';

  @override
  String get careYouPay => 'Vous payez';

  @override
  String get careProSavingNote =>
      'Mettafy prend la réduction à sa charge : votre professionnel·le reçoit la totalité de ses honoraires.';

  @override
  String get carePaymentPending => 'Paiement en attente';

  @override
  String get careStatusCancelled => 'Annulé';

  @override
  String get careStatusCompleted => 'Terminé';

  @override
  String careModeMinutesName(String mode, int minutes, String name) {
    return '$mode · $minutes min · $name';
  }

  @override
  String get careCheckPayment => 'Vérifier le paiement';

  @override
  String get careJoinNow => 'Rejoindre';

  @override
  String careJoinOpensBefore(int minutes) {
    return 'Accès ouvert $minutes min avant';
  }

  @override
  String get careDetails => 'Détails';

  @override
  String get careBookAgain => 'Réserver à nouveau';

  @override
  String get careGiveFeedback => 'Donner votre avis';

  @override
  String get careBookAnotherTime => 'Réserver un autre horaire';

  @override
  String get careEmptyUpcomingTitle => 'Aucune réservation pour l’instant';

  @override
  String get careEmptyUpcomingBody =>
      'Quand vous réservez une consultation, elle s’affiche ici, avec un rappel avant le début.';

  @override
  String get careEmptyPastTitle => 'Aucune consultation passée';

  @override
  String get careEmptyPastBody => 'Vos séances passées seront listées ici.';

  @override
  String get careEmptyCancelledTitle => 'Rien d’annulé';

  @override
  String get careEmptyCancelledBody =>
      'Les rendez-vous annulés et leurs remboursements s’affichent ici.';

  @override
  String get careChooseTimeToContinue => 'Choisissez un horaire pour continuer';

  @override
  String get careConfirmNewTime => 'Confirmer le nouvel horaire';

  @override
  String carePayAndConfirm(String amount) {
    return 'Payer $amount et confirmer';
  }

  @override
  String get careContinue => 'Continuer';

  @override
  String get carePayOnWeb => 'Pour l’instant, payez sur le web.';

  @override
  String get carePaymentsUnavailable =>
      'Les paiements ne sont pas disponibles pour le moment. Rien n’a été débité.';

  @override
  String careMoveAppointmentWith(String name) {
    return 'Déplacer votre rendez-vous avec $name';
  }

  @override
  String careChooseTimeWith(String name) {
    return 'Choisir un horaire avec $name';
  }

  @override
  String careCurrently(String when) {
    return 'Actuellement : $when';
  }

  @override
  String careMovingFreeUntil(String window) {
    return 'Le report est gratuit jusqu’à $window avant le début.';
  }

  @override
  String careWhatShouldSee(String name) {
    return 'Que souhaitez-vous que $name voie ?';
  }

  @override
  String careShareStepIntro(String name) {
    return '$name voit uniquement ce que vous activez ici, et seulement pour cette consultation. Le partage est facultatif ; la séance fonctionne dans tous les cas.';
  }

  @override
  String get careNeverShared => 'Jamais partagé';

  @override
  String get careNeverSharedAi => 'Vos conversations avec le compagnon IA';

  @override
  String get careNeverSharedJournal =>
      'Entrées de journal et enregistrements vocaux';

  @override
  String get careNeverSharedOther =>
      'Tout ce qui concerne d’autres rendez-vous';

  @override
  String get careNoteLabel =>
      'Un sujet dont vous aimeriez parler ? (facultatif)';

  @override
  String get careNoteHint =>
      'Par exemple : je dors moins bien depuis une échéance';

  @override
  String get careNoteHelper =>
      'Visible par vous seul·e. Affiché sur votre rendez-vous pour vous en souvenir.';

  @override
  String get careCheckNewTime => 'Vérifier le nouvel horaire';

  @override
  String get careReviewAndPay => 'Vérifier et payer';

  @override
  String careSlotModeMinutes(String when, String mode, int minutes) {
    return '$when · $mode · $minutes min';
  }

  @override
  String careMovingFrom(String when) {
    return 'Déplacé depuis $when';
  }

  @override
  String careSharingWith(String name) {
    return 'Partage avec $name';
  }

  @override
  String get careChange => 'Modifier';

  @override
  String careProEndsBeforeSession(String date) {
    return 'Votre formule Pro se termine le $date, avant cette séance. La réduction s’applique car vous payez maintenant.';
  }

  @override
  String get carePayWith => 'Payer avec';

  @override
  String get careRazorpayCheckout => 'Paiement sécurisé Razorpay';

  @override
  String get carePayDemoNote =>
      'Les paiements sont en mode démo. Vous choisissez comment le paiement se termine ; rien n’est facturé.';

  @override
  String get carePayWebOnlyNote =>
      'Pour l’instant, payez sur le web. Le paiement Razorpay s’ouvre dans la version navigateur de Mettafy.';

  @override
  String get carePayRazorpayNote =>
      'Carte, UPI, virement bancaire en ligne ou portefeuille électronique. Vous saisissez vos informations de paiement sur Razorpay, jamais dans Mettafy.';

  @override
  String careSlotHeldWhilePay(int minutes) {
    return 'Votre créneau est réservé pendant $minutes minutes le temps de payer.';
  }

  @override
  String get careAddedToCalendar =>
      'Ajouté à votre agenda. L’événement s’intitule simplement « Rendez-vous ».';

  @override
  String get careTryAnotherMethod => 'Essayer un autre moyen';

  @override
  String get careTryAgain => 'Réessayer';

  @override
  String get carePaymentFailedTitle => 'Le paiement n’est pas passé';

  @override
  String carePaymentFailedBody(String name, int minutes) {
    return 'Vous n’avez rien payé. Votre créneau avec $name reste réservé encore $minutes minutes.';
  }

  @override
  String get carePaymentConfirmingTitle => 'Paiement en cours de confirmation';

  @override
  String get carePaymentConfirmingBody =>
      'Cela peut prendre jusqu’à une minute. Gardez cet écran ouvert ; votre créneau est réservé.';

  @override
  String get careCheckStatus => 'Vérifier le statut';

  @override
  String get careNeedHelpWithPayment => 'Besoin d’aide pour le paiement ?';

  @override
  String get careHelpWithPayment => 'Aide au paiement';

  @override
  String get careHelpWithPaymentBody =>
      'Si l’argent a quitté votre compte mais que la réservation n’est pas confirmée dans l’heure, vous êtes remboursé·e automatiquement. Vous pouvez aussi écrire au support depuis les Paramètres, en indiquant l’heure du paiement.';

  @override
  String careMovedTo(String weekday, String time) {
    return 'Déplacé à $weekday, $time';
  }

  @override
  String careMovedBody(String when, String name) {
    return '$when. $name a été prévenu·e. Tout ce que vous avez choisi de partager reste inchangé.';
  }

  @override
  String get careAddToCalendar => 'Ajouter à l’agenda';

  @override
  String get careYouAreBooked => 'C’est réservé';

  @override
  String get careBookedBody =>
      'Nous vous avons envoyé les détails par e-mail. Rien concernant le rendez-vous ne s’affichera sur votre écran de verrouillage.';

  @override
  String careKindModeMinutes(String kind, String mode, int minutes) {
    return '$kind · $mode · $minutes min';
  }

  @override
  String careSharingSummary(String items) {
    return 'Partage : $items';
  }

  @override
  String get careStatusConfirmed => 'Confirmé';

  @override
  String get carePaymentHeldBody =>
      'Votre créneau est réservé. Cela peut prendre jusqu’à une minute ; nous vous préviendrons dès qu’il est confirmé.';

  @override
  String get carePaymentReceived => 'Paiement reçu. C’est réservé.';

  @override
  String get carePaymentStillConfirming =>
      'Toujours en cours de confirmation. Nous vous préviendrons.';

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
      'L’accès s’ouvre une fois le paiement confirmé';

  @override
  String get careJoinConsultation => 'Rejoindre la consultation';

  @override
  String careJoinOpensAt(String time) {
    return 'Accès ouvert à $time';
  }

  @override
  String get careTestCameraMic => 'Tester la caméra et le micro';

  @override
  String get careBeforeYouJoin => 'Avant de rejoindre';

  @override
  String get careNoteWhatToTalkAbout => 'Notez ce dont vous voulez parler';

  @override
  String careYourNoteValue(String note) {
    return 'Votre note : $note';
  }

  @override
  String get careHowToPrepare => 'Comment vous préparer';

  @override
  String get careReschedule => 'Reporter';

  @override
  String get careCancel => 'Annuler';

  @override
  String get careCancelAppointment => 'Annuler le rendez-vous';

  @override
  String careFreeCancelUntil(String when) {
    return 'Annulation ou report gratuits jusqu’à $when. Ensuite, le montant n’est pas remboursé.';
  }

  @override
  String careWithinWindowNoRefund(String window) {
    return 'Le début est dans moins de $window : si vous annulez, le montant n’est pas remboursé. Vous pouvez quand même reporter une fois.';
  }

  @override
  String get careLockScreenNote =>
      'Rien concernant ce rendez-vous ne s’affiche sur votre écran de verrouillage. Les rappels indiquent seulement « Vous avez un rendez-vous ».';

  @override
  String careTimeModeMinutes(String time, String mode, int minutes) {
    return '$time · $mode · $minutes min';
  }

  @override
  String get careHowWasIt => 'Comment ça s’est passé ?';

  @override
  String get careThanksForFeedback => 'Merci pour votre avis';

  @override
  String get careBookFollowUp => 'Réserver un suivi';

  @override
  String get careWhatYouShared => 'Ce que vous avez partagé';

  @override
  String get careNothingIsShared => 'Rien n’est partagé';

  @override
  String careStillShared(String items) {
    return 'Toujours partagé : $items';
  }

  @override
  String get careStop => 'Arrêter';

  @override
  String careNoLongerSees(String name) {
    return '$name ne peut plus voir ce que vous avez partagé.';
  }

  @override
  String careYourCarePlanFrom(String name) {
    return 'Votre plan de soins de $name';
  }

  @override
  String get careCancelledTitle => 'Votre rendez-vous est annulé';

  @override
  String careCancelledBody(
    String when,
    String name,
    String amount,
    String period,
  ) {
    return '$when avec $name. Votre remboursement de $amount arrivera sur votre moyen de paiement d’origine sous $period.';
  }

  @override
  String get careTipQuietPlace =>
      'Trouvez un endroit calme et privé, et utilisez un casque ou des écouteurs si possible.';

  @override
  String get careTipWifi =>
      'Connectez-vous en Wi-Fi si possible. L’audio seul fonctionne avec une connexion faible.';

  @override
  String get careTipJotDown =>
      'Notez deux ou trois sujets dont vous voulez surtout parler.';

  @override
  String get careTipMedicines =>
      'Ayez la liste des médicaments que vous prenez, le cas échéant.';

  @override
  String careNothingPreparedOk(String name) {
    return 'Ce n’est pas grave d’arriver sans rien préparer. $name guidera la conversation.';
  }

  @override
  String careActionRowSemantics(String text, String action) {
    return '$text. $action';
  }

  @override
  String careWhatCanSee(String name) {
    return 'Ce que $name peut voir';
  }

  @override
  String careManageSharingBody(String name) {
    return '$name perd l’accès dès que vous désactivez un élément. Les notes cliniques rédigées par cette personne lui appartiennent ; ce que vous partagez reste à vous.';
  }

  @override
  String get careDone => 'Terminé';

  @override
  String get careStopSharingEverything => 'Arrêter tout partage';

  @override
  String get careStarterSleep => 'Je dors moins bien ces derniers temps';

  @override
  String get careStarterWorry => 'Inquiétudes après le travail';

  @override
  String get careStarterMedication => 'Questions sur les médicaments';

  @override
  String get careStarterScreening => 'Ce que signifie le résultat du dépistage';

  @override
  String get careWhatToTalkAbout => 'De quoi aimeriez-vous parler ?';

  @override
  String get careNotePrivate =>
      'Cette note est visible par vous seul·e. Abordez-la pendant la séance si vous le souhaitez.';

  @override
  String get careYourNote => 'Votre note';

  @override
  String get careNoteFewWords => 'Quelques mots suffisent';

  @override
  String get careSaveNote => 'Enregistrer la note';

  @override
  String get careNoteSaved => 'Note enregistrée';

  @override
  String get careCancelThisTitle => 'Annuler ce rendez-vous ?';

  @override
  String careCancelRefundBody(String amount) {
    return 'Vous êtes dans la période d’annulation gratuite : $amount sera remboursé sur votre moyen de paiement d’origine.';
  }

  @override
  String careCancelNoRefundBody(String window) {
    return 'Le début est dans moins de $window : le montant n’est pas remboursé. Un report reste gratuit.';
  }

  @override
  String get careKeepAppointment => 'Garder mon rendez-vous';

  @override
  String get careRescheduleInstead => 'Reporter plutôt';

  @override
  String get careCancelFailed =>
      'Impossible d’annuler. Réessayez dans un instant.';

  @override
  String careCancelDone(String name) {
    return 'Rendez-vous annulé. $name a été prévenu·e.';
  }

  @override
  String careAppointmentsWebSubtitle(int minutes) {
    return 'L’accès s’ouvre $minutes minutes avant chaque consultation. Vous décidez de ce que chaque professionnel·le peut voir.';
  }

  @override
  String get careCarePlan => 'Plan de soins';

  @override
  String get careAppointmentNotFoundBodyWeb =>
      'Il a peut-être été déplacé ou supprimé. Vos autres rendez-vous sont ci-dessous.';

  @override
  String get careBook => 'Réserver';

  @override
  String get careBackToProfile => 'Retour au profil';

  @override
  String get careBack => 'Retour';

  @override
  String get careYourBooking => 'Votre réservation';

  @override
  String get careSummaryWhen => 'Quand';

  @override
  String get careNotChosenYet => 'Pas encore choisi';

  @override
  String get careSummaryConsultation => 'Consultation';

  @override
  String get careSummarySharing => 'Partage';

  @override
  String get careFindWebSubtitle =>
      'Psychiatres, psychologues et conseiller·ères, tous vérifiés. Chaque profil indique ce que la personne peut faire ou non.';

  @override
  String careFiltersCount(int count) {
    return 'Filtres · $count';
  }

  @override
  String carePreviewOf(String name) {
    return 'Aperçu de $name';
  }

  @override
  String careFeeMinutes(String fee, int minutes) {
    return '$fee · $minutes min';
  }

  @override
  String get careViewFullProfile => 'Voir le profil complet';

  @override
  String get careNoPlanTitle => 'Pas encore de plan de soins';

  @override
  String get careNoPlanBody =>
      'Après une consultation, un·e psychiatre ou un·e psychologue peut partager un plan avec vous ici.';

  @override
  String carePlanWebSubtitle(String name) {
    return 'Rédigé par $name. En lecture seule : Mettafy vous aide à le suivre et ne le modifie jamais.';
  }

  @override
  String get careWrittenByClinician => 'Rédigé par votre clinicien·ne';

  @override
  String get careReadOnly => 'Lecture seule';

  @override
  String careKindUpdated(String kind, String date) {
    return '$kind · mis à jour le $date';
  }

  @override
  String careOnlyAuthorCanChange(String name) {
    return 'Seul·e $name peut modifier ce plan. Mettafy et le compagnon IA peuvent vous le rappeler, mais ne le modifient jamais.';
  }

  @override
  String get careThePlan => 'Le plan';

  @override
  String careInAuthorsWords(String name) {
    return 'Avec les mots de $name';
  }

  @override
  String get careGoalsFourWeeks =>
      'Objectifs pour les quatre prochaines semaines';

  @override
  String get careFollowUpTasks => 'Tâches de suivi';

  @override
  String careTasksDoneOf(int done, int total) {
    return '$done sur $total de vos tâches faites';
  }

  @override
  String careTaskMineSemantics(String title, String due, String done) {
    String _temp0 = intl.Intl.selectLogic(done, {
      'true': ', faite',
      'other': '',
    });
    return '$title, pour vous, $due$_temp0';
  }

  @override
  String careTaskYouDue(String due) {
    return 'Vous · $due';
  }

  @override
  String careOpenTask(String title) {
    return 'Ouvrir $title';
  }

  @override
  String careTaskTheirsSemantics(String title, String name, String due) {
    return '$title, pour $name, $due';
  }

  @override
  String careTaskNameDue(String name, String due) {
    return '$name · $due';
  }

  @override
  String get careTickingNote =>
      'Cocher une tâche suit vos progrès. Cela ne modifie pas le plan.';

  @override
  String get careNextReview => 'Prochain bilan';

  @override
  String careReviewNotBooked(String when) {
    return '$when · pas encore réservé';
  }

  @override
  String careBookedFor(String when) {
    return 'Réservé pour $when';
  }

  @override
  String get careFindATime => 'Trouver un horaire';

  @override
  String get careBetweenSessions => 'Entre les séances';

  @override
  String get careHelpNow => 'Aide immédiate';

  @override
  String get careQuestionsAboutPlan =>
      'Des questions sur le plan ? Posez-les lors de votre prochaine consultation.';

  @override
  String get careLeaveConsultationTitle => 'Quitter la consultation ?';

  @override
  String careLeaveConsultationBody(String time) {
    return 'Vous pouvez la rejoindre à nouveau depuis votre rendez-vous jusqu’à $time.';
  }

  @override
  String get careStay => 'Rester';

  @override
  String get careLeave => 'Quitter';

  @override
  String get careYourCameraPreview => 'Aperçu de votre caméra';

  @override
  String get careCameraNotAvailable => 'Caméra indisponible';

  @override
  String get careStartingCamera => 'Démarrage de votre caméra…';

  @override
  String get careCameraIsOff => 'La caméra est coupée';

  @override
  String get careCouldntConnect => 'Connexion impossible';

  @override
  String get careCameraNotWorkingTitle => 'Votre caméra ne fonctionne pas';

  @override
  String careCameraNotWorkingBody(String name) {
    return 'Vous pouvez rejoindre en audio seul le temps de régler le problème. $name sera prévenu·e que vous êtes en audio.';
  }

  @override
  String get careCheckCameraMic => 'Vérifiez votre caméra et votre micro';

  @override
  String get careReadyToJoin => 'Prêt·e à rejoindre ?';

  @override
  String get careDeviceCheckNote =>
      'Rien n’est enregistré ni envoyé. Cela vérifie seulement vos appareils.';

  @override
  String careReadyToJoinBody(String when, String name) {
    return '$when avec $name. Les séances ne sont jamais enregistrées.';
  }

  @override
  String get careMicPickingUp => 'Le micro capte du son';

  @override
  String get careMicIsOff => 'Le micro est coupé';

  @override
  String get careMuteMic => 'Couper le micro';

  @override
  String get careUnmuteMic => 'Activer le micro';

  @override
  String get careTurnCameraOff => 'Couper la caméra';

  @override
  String get careTurnCameraOn => 'Activer la caméra';

  @override
  String get careJoinWithAudio => 'Rejoindre en audio';

  @override
  String get careTestCameraAgain => 'Tester à nouveau la caméra';

  @override
  String get careEverythingWorks => 'Tout fonctionne';

  @override
  String get careMyCameraNotWorking => 'Ma caméra ne fonctionne pas';

  @override
  String get careClose => 'Fermer';

  @override
  String get careDeviceCheck => 'Vérification des appareils';

  @override
  String get careVideoConsultation => 'Consultation vidéo';

  @override
  String get careNetGood => 'Bonne connexion';

  @override
  String get careNetWeak => 'Connexion faible';

  @override
  String get careNetReconnecting => 'Reconnexion';

  @override
  String carePrivateSessionElapsed(String clock) {
    return 'Séance privée, $clock écoulées';
  }

  @override
  String get carePrivateSession => 'Séance privée';

  @override
  String carePrivateClock(String clock) {
    return 'Privé · $clock';
  }

  @override
  String get carePrivate => 'Privé';

  @override
  String careNetSemantics(String status) {
    return '$status. Détails de la connexion';
  }

  @override
  String careVideoOf(String name) {
    return 'Vidéo de $name';
  }

  @override
  String carePeerLeft(String name) {
    return '$name a quitté l’appel';
  }

  @override
  String carePeerTold(String name) {
    return '$name a été prévenu·e de votre arrivée';
  }

  @override
  String get careConnecting => 'Connexion…';

  @override
  String carePeerMutedCamOff(String name) {
    return '$name a coupé son micro · caméra coupée';
  }

  @override
  String get careCameraOff => 'Caméra coupée';

  @override
  String careStayHereRejoin(String name, String time) {
    return 'Restez ici : $name peut revenir jusqu’à $time.';
  }

  @override
  String careWaitingRoom(String name, String time) {
    return 'Vous êtes en salle d’attente. $name vous fera entrer à $time.';
  }

  @override
  String get careYourCameraIsOff => 'Votre caméra est coupée';

  @override
  String get careYou => 'Vous';

  @override
  String get careYouAreMuted => 'Votre micro est coupé';

  @override
  String get careCloseChat => 'Fermer le chat';

  @override
  String get careOpenChat => 'Ouvrir le chat';

  @override
  String get careLeaveConsultation => 'Quitter la consultation';

  @override
  String get careLeaveWaitingRoom => 'Quitter la salle d’attente';

  @override
  String get careSlowConnectionTitle => 'La connexion est lente';

  @override
  String get careSlowConnectionBody =>
      'La vidéo peut se figer. L’audio seul fonctionne bien avec une connexion faible.';

  @override
  String get careAudioOnly => 'Audio seul';

  @override
  String get careOnAudio => 'En audio';

  @override
  String get careConnectionProblem => 'Problème de connexion';

  @override
  String careChatNotReady(String name) {
    return 'Le chat se connecte peu après l’arrivée de $name. Réessayez dans un instant.';
  }

  @override
  String get careConnection => 'Connexion';

  @override
  String get careNetGoodBody =>
      'Votre connexion est bonne. La vidéo et l’audio devraient être nets.';

  @override
  String get careNetWeakBody =>
      'Votre connexion est lente. La vidéo peut se figer ; passer en audio seul aide généralement.';

  @override
  String get careNetReconnectingBody =>
      'La connexion a été perdue un instant, reconnexion en cours.';

  @override
  String get careSwitchToAudio => 'Passer en audio seul';

  @override
  String get careTurnVideoOn => 'Réactiver la vidéo';

  @override
  String get careReconnectingEllipsis => 'Reconnexion…';

  @override
  String get careReconnectingBody =>
      'Vous êtes toujours dans la séance. Cela prend généralement quelques secondes ; le temps perdu n’est pas décompté.';

  @override
  String get careLeaveInstead => 'Quitter plutôt';

  @override
  String careFeedbackTitle(String name) {
    return 'Comment s’est passée votre séance avec $name ?';
  }

  @override
  String careFeedbackIntro(String name) {
    return 'Votre réponse est envoyée à Mettafy, pas nominativement à $name.';
  }

  @override
  String get careFeedbackRatingGroup => 'Comment s’est passée la séance';

  @override
  String get careFeedbackCommentLabel =>
      'Quelque chose que vous aimeriez nous dire ?';

  @override
  String get careOptional => 'Facultatif';

  @override
  String careFollowUpSuggested(String name) {
    return '$name a proposé un suivi dans deux semaines';
  }

  @override
  String get careCarePlanUnderAppointments =>
      'Votre plan de soins se trouve dans Rendez-vous';

  @override
  String get careConcernSemantics =>
      'Quelque chose n’allait pas. Demander à l’équipe de soins de me contacter';

  @override
  String get careConcernTitle => 'Quelque chose n’allait pas';

  @override
  String careConcernBody(String name) {
    return 'L’équipe de soins de Mettafy vous contactera en toute confidentialité. $name ne saura pas qui a fait le signalement.';
  }

  @override
  String get careSendFeedback => 'Envoyer mon avis';

  @override
  String get careThankYou => 'Merci';

  @override
  String get careFeedbackThanksConcern =>
      'Nous avons bien reçu votre avis. Une personne de l’équipe de soins vous contactera sous un jour ouvré.';

  @override
  String get careFeedbackThanks =>
      'Votre avis aide à garder un accompagnement sûr et utile sur Mettafy.';

  @override
  String get careViewCarePlan => 'Voir le plan de soins';

  @override
  String get careSkip => 'Passer';

  @override
  String get careSkipFeedback => 'Passer l’avis';

  @override
  String get commonLoading => 'Chargement';

  @override
  String get commonLoadFailedTitle => 'Impossible de charger ce contenu';

  @override
  String get commonLoadFailedBody => 'Vérifiez votre connexion et réessayez.';

  @override
  String get commonRetry => 'Réessayer';

  @override
  String get commonClose => 'Fermer';

  @override
  String get commonCancel => 'Annuler';

  @override
  String get commonConfirm => 'Confirmer';

  @override
  String get commonCompanionTyping => 'Le compagnon écrit';

  @override
  String get commonScreenBeingBuilt => 'Cet écran est en cours de création.';

  @override
  String commonNumberCopied(String number) {
    return '$number copié. Appelez-le depuis votre téléphone.';
  }

  @override
  String commonNamedNumberCopied(String name, String number) {
    return '$name · $number copié. Appelez-le depuis votre téléphone.';
  }

  @override
  String get commonMoodPrompt => 'Comment allez-vous en ce moment ?';

  @override
  String get commonGetHelpNow => 'Obtenir de l’aide';

  @override
  String get shellNotFoundGoStart => 'Revenir au début';

  @override
  String get shellNotFoundBackWorkspace => 'Retour à votre espace';

  @override
  String get shellNotFoundBackAdmin => 'Retour à la vue d’ensemble admin';

  @override
  String get shellNotFoundBackHome => 'Retour à l’accueil';

  @override
  String get shellNotFoundTitle => 'Page introuvable';

  @override
  String get shellNotFoundBody =>
      'Le lien est peut-être ancien ou mal saisi. Rien de ce que vous avez enregistré n’est touché.';

  @override
  String get shellOpenCompanion => 'Ouvrir le compagnon IA';

  @override
  String get commonCategoryYoga => 'Yoga';

  @override
  String get commonCategoryYogaLong => 'Yoga et mouvements doux';

  @override
  String get commonCategoryMeditation => 'Méditation';

  @override
  String get commonCategoryBreathing => 'Respiration';

  @override
  String get commonCategorySleep => 'Sommeil';

  @override
  String get commonCategorySleepLong => 'Aide au sommeil';

  @override
  String get commonCategoryStress => 'Stress';

  @override
  String get commonCategoryStressLong => 'Gestion du stress';

  @override
  String get commonCategoryActivation => 'Activation';

  @override
  String get commonCategoryActivationLong => 'Activation comportementale';

  @override
  String get commonCategoryReflection => 'Réflexion';

  @override
  String get commonCategoryReflectionLong => 'Réflexion et journal';

  @override
  String get commonCategoryLearning => 'Apprendre';

  @override
  String get commonCategoryLearningLong => 'Hygiène de vie';

  @override
  String get commonSlotMorning => 'Matin';

  @override
  String get commonSlotMidday => 'Midi';

  @override
  String get commonSlotAfternoon => 'Après-midi';

  @override
  String get commonSlotEvening => 'Soir';

  @override
  String get commonSlotBeforeSleep => 'Avant de dormir';

  @override
  String get commonFormatVideo => 'Vidéo';

  @override
  String get commonFormatAudioTranscript => 'Audio avec transcription';

  @override
  String get commonFormatGuided => 'Guidé';

  @override
  String commonActivityMeta(int minutes, String format) {
    return '$minutes min · $format';
  }

  @override
  String get commonProPsychiatrist => 'Psychiatre';

  @override
  String get commonProPsychiatristScope =>
      'Peut évaluer, diagnostiquer et prescrire.';

  @override
  String get commonProClinicalPsychologist => 'Psychologue clinicien·ne';

  @override
  String get commonProClinicalPsychologistScope =>
      'Peut évaluer et proposer une psychothérapie.';

  @override
  String get commonProCounsellingPsychologist => 'Psychologue conseil';

  @override
  String get commonProCounsellingPsychologistScope =>
      'Thérapie par la parole et soutien structuré.';

  @override
  String get commonProCounsellor => 'Conseiller·ère';

  @override
  String get commonProCounsellorScope =>
      'Écoute et soutien face aux difficultés du quotidien.';

  @override
  String commonProTitle(String kind, String credentials) {
    return '$kind · $credentials';
  }

  @override
  String get commonModeVideo => 'Vidéo';

  @override
  String get commonModeAudio => 'Audio';

  @override
  String get commonModeInPerson => 'En personne';

  @override
  String get commonModeChat => 'Chat';

  @override
  String get commonMoodRough => 'Difficile';

  @override
  String get commonMoodLow => 'Bas';

  @override
  String get commonMoodOkay => 'Ça va';

  @override
  String get commonMoodGood => 'Bien';

  @override
  String get commonMoodGreat => 'Très bien';

  @override
  String get commonBandTypical => 'Zone habituelle';

  @override
  String get commonBandMild => 'Quelques signes';

  @override
  String get commonBandElevated => 'À examiner de plus près';

  @override
  String get shellNavHome => 'Accueil';

  @override
  String get shellNavExplore => 'Explorer';

  @override
  String get shellNavAssess => 'Évaluer';

  @override
  String get shellNavInsights => 'Tendances';

  @override
  String get shellNavProfile => 'Profil';

  @override
  String get shellNavMyWellness => 'Mon bien-être';

  @override
  String get shellNavAssessments => 'Questionnaires';

  @override
  String get shellNavAiCompanion => 'Compagnon IA';

  @override
  String get shellNavDailyRoutine => 'Routine du jour';

  @override
  String get shellNavYogaMeditation => 'Yoga et méditation';

  @override
  String get shellNavBreathing => 'Respiration';

  @override
  String get shellNavSleepStress => 'Sommeil et stress';

  @override
  String get shellNavProgressInsights => 'Progrès et tendances';

  @override
  String get shellNavFindProfessional => 'Trouver un·e professionnel·le';

  @override
  String get shellNavAppointments => 'Rendez-vous';

  @override
  String get shellNavResources => 'Ressources';

  @override
  String get shellNavSettings => 'Paramètres';

  @override
  String get shellNavOverview => 'Vue d’ensemble';

  @override
  String get shellNavMyClients => 'Mes client·es';

  @override
  String get shellNavClientInsights => 'Suivi des client·es';

  @override
  String get shellNavClinicalNotes => 'Notes cliniques';

  @override
  String get shellNavCarePlans => 'Plans de soins';

  @override
  String get shellNavMessages => 'Messages';

  @override
  String get shellNavAvailability => 'Disponibilités';

  @override
  String get shellNavReports => 'Rapports';

  @override
  String get shellNavUsers => 'Utilisateurs';

  @override
  String get shellNavProfessionals => 'Professionnels';

  @override
  String get shellNavClinicalContent => 'Contenu clinique';

  @override
  String get shellNavAssessmentInstruments => 'Outils d’évaluation';

  @override
  String get shellNavWellnessLibrary => 'Bibliothèque bien-être';

  @override
  String get shellNavAiGovernance => 'Gouvernance de l’IA';

  @override
  String get shellNavSafetyEvents => 'Événements de sécurité';

  @override
  String get shellNavSubscriptions => 'Abonnements';

  @override
  String get shellNavPayments => 'Paiements';

  @override
  String get shellNavAnalytics => 'Statistiques';

  @override
  String get shellNavAuditLogs => 'Journaux d’audit';

  @override
  String get shellNavPrimary => 'Principale';

  @override
  String get shellNavMain => 'Menu principal';

  @override
  String get shellSearchHint => 'Rechercher séances, résultats, personnes';

  @override
  String get shellSearchHintAdmin =>
      'Rechercher personnes, contenus, événements';

  @override
  String get shellSearchHintPro => 'Rechercher client·es, notes, rendez-vous';

  @override
  String get shellSwitchTheme => 'Changer de thème';

  @override
  String get shellNotifications => 'Notifications';

  @override
  String get shellYourProfile => 'Votre profil';

  @override
  String get shellUrgentHelp => 'Aide urgente';

  @override
  String get shellRoleAdmin => 'Admin';

  @override
  String get shellRoleProfessional => 'Professionnel';

  @override
  String get commonSignOut => 'Se déconnecter';

  @override
  String get apiOffline =>
      'Vous êtes hors ligne ou le serveur est injoignable.';

  @override
  String get apiTimeout =>
      'Cela prend plus de temps que d’habitude. Réessayez dans un instant.';

  @override
  String get apiForbidden => 'Vous n’avez pas accès à ce contenu.';

  @override
  String get apiNotFound => 'Introuvable.';

  @override
  String get apiServerError =>
      'Un problème est survenu de notre côté. Réessayez dans un instant.';

  @override
  String get apiGenericError => 'Un problème est survenu. Réessayez.';

  @override
  String get flagCompanionPausedTitle => 'Le compagnon IA est en pause';

  @override
  String get flagCompanionPausedBody =>
      'Nous avons mis le compagnon en pause pour un petit moment. Vos conversations sont en sécurité. La respiration, les pratiques et les bilans fonctionnent toujours.';

  @override
  String get flagCapturePausedTitle => 'Les bilans vidéo sont en pause';

  @override
  String get flagCapturePausedBody =>
      'Nous avons mis les bilans vidéo en pause pour un petit moment. Un bilan écrit fonctionne tout aussi bien aujourd’hui.';

  @override
  String get flagVideoCallsPausedTitle =>
      'Les consultations vidéo sont en pause';

  @override
  String get flagVideoCallsPausedBody =>
      'Nous avons mis les consultations vidéo en pause pour un petit moment. Votre rendez-vous n’est pas annulé : votre professionnel·le vous contactera pour convenir de la façon de vous voir.';

  @override
  String get flagBookingPausedTitle =>
      'Les nouvelles réservations sont en pause';

  @override
  String get flagBookingPausedBody =>
      'Nous avons mis les nouvelles réservations en pause pour un petit moment. Vos rendez-vous existants ne changent pas.';

  @override
  String flagPausedBody(String reason) {
    return '$reason\n\nSi vous avez besoin d’aide maintenant, un soutien est toujours disponible.';
  }

  @override
  String callChatWith(String name) {
    return 'Discuter avec $name';
  }

  @override
  String get callChat => 'Chat';

  @override
  String get callCloseChat => 'Fermer le chat';

  @override
  String callChatPrivacy(String name) {
    return 'Seuls vous et $name voyez ces messages. Ils ne sont pas enregistrés.';
  }

  @override
  String get callChatEmpty =>
      'Écrivez ici si c’est plus facile à écrire qu’à dire.';

  @override
  String get callWriteMessage => 'Écrire un message';

  @override
  String get callSendMessage => 'Envoyer le message';

  @override
  String get callMicUnavailable =>
      'Impossible d’accéder à votre micro. Vérifiez que le navigateur ou l’appli peut l’utiliser, puis réessayez.';

  @override
  String get callStartFailed =>
      'Impossible de lancer l’appel sur cet appareil. Essayez de rejoindre à nouveau.';

  @override
  String get callConnectionLost =>
      'La connexion a été perdue. Quittez puis rejoignez à nouveau, ou vérifiez votre connexion internet.';

  @override
  String get commonShowPassword => 'Afficher le mot de passe';

  @override
  String get commonHidePassword => 'Masquer le mot de passe';

  @override
  String get commonSearch => 'Rechercher';

  @override
  String get commonBack => 'Retour';

  @override
  String get commonBreadcrumb => 'Fil d’Ariane';

  @override
  String commonRemoveItem(String item) {
    return 'Retirer $item';
  }

  @override
  String commonPositionOf(String position, String duration) {
    return '$position sur $duration';
  }

  @override
  String get commonAiCompanion => 'Compagnon IA';

  @override
  String commonStepOf(int current, int total) {
    return 'Étape $current sur $total';
  }

  @override
  String get compSourceReviewed =>
      'Informations générales sur le bien-être rédigées pour Mettafy · pas un avis médical';

  @override
  String get compSourceFallback => 'Source';

  @override
  String get compTopicDifficultDay => 'Une journée difficile';

  @override
  String get compTopicDifficultDayOpener =>
      'J’ai eu une journée difficile au travail.';

  @override
  String get compTopicSleep => 'Du mal à dormir';

  @override
  String get compTopicSleepOpener => 'J’ai du mal à dormir.';

  @override
  String get compTopicWorry => 'Une inquiétude qui ne me lâche pas';

  @override
  String get compTopicWorryOpener => 'J’ai une inquiétude qui ne me lâche pas.';

  @override
  String get compTopicLow => 'Le moral en baisse';

  @override
  String get compTopicLowOpener => 'J’ai le moral en baisse.';

  @override
  String get compTopicGood => 'Il m’est arrivé quelque chose de bien';

  @override
  String get compTopicGoodOpener =>
      'Il m’est arrivé quelque chose de bien aujourd’hui.';

  @override
  String get compTopicUnsure => 'Je ne sais pas par où commencer';

  @override
  String get compTopicUnsureOpener => 'Je ne sais pas par où commencer.';

  @override
  String get compPromptCantSwitchOff => 'Je n’arrive pas à décrocher ce soir';

  @override
  String get compPromptPlanTomorrow => 'Aidez-moi à organiser demain';

  @override
  String get compPromptFeelingLow => 'J’ai un peu le moral en baisse';

  @override
  String get compPromptTellMore => 'Dites-m’en plus';

  @override
  String get compPromptGuideMe => 'Guidez-moi';

  @override
  String get compPromptSomethingElse => 'Autre chose';

  @override
  String get compReflect1 =>
      'Comment décririez-vous votre journée en quelques mots ?';

  @override
  String get compReflect2 =>
      'Qu’est-ce qui, dans votre journée, vous reste encore en tête ?';

  @override
  String get compReflect3 =>
      'Que diriez-vous à un·e ami·e qui ressentirait la même chose ?';

  @override
  String get compReflect4 => 'Quelle petite chose pourrait vous aider demain ?';

  @override
  String get compMoodTense => 'Tendu·e';

  @override
  String get compMoodTired => 'Fatigué·e';

  @override
  String get compMoodFlat => 'Éteint·e';

  @override
  String get compMoodRestless => 'Agité·e';

  @override
  String get compMoodHopeful => 'Plein·e d’espoir';

  @override
  String get compMoodCalm => 'Calme';

  @override
  String get compToday => 'Aujourd’hui';

  @override
  String get compYesterday => 'Hier';

  @override
  String get compConversationFallback => 'Conversation';

  @override
  String get compVoiceIdleTitle => 'Quand vous voulez';

  @override
  String get compVoiceIdleCaption => 'Écrivez ci-dessous ce que vous diriez.';

  @override
  String get compVoiceMicUnavailable => 'La voix n’est pas encore disponible';

  @override
  String get compVoiceListeningTitle => 'À l’écoute';

  @override
  String get compVoiceListeningCaption => 'À l’écoute.';

  @override
  String get compVoiceProcessingTitle => 'Réflexion';

  @override
  String get compVoiceProcessingCaption => 'Un instant.';

  @override
  String get compVoiceMute => 'Couper le micro';

  @override
  String get compVoiceSpeakingTitle => 'Réponse en cours';

  @override
  String get compVoiceSpeakingCaption =>
      'La réponse s’affiche ici en sous-titres.';

  @override
  String get compVoiceInterrupt => 'Interrompre et parler';

  @override
  String get compVoiceMutedTitle => 'Votre micro est coupé';

  @override
  String get compVoiceMutedCaption =>
      'Le compagnon ne vous entend pas. Touchez le micro pour le réactiver.';

  @override
  String get compVoiceUnmute => 'Activer le micro';

  @override
  String get compVoiceErrorTitle => 'Je n’ai pas bien entendu';

  @override
  String get compVoiceErrorCaption =>
      'Il y a eu un problème avec l’audio. Rien n’a été perdu.';

  @override
  String get compVoiceTryAgain => 'Réessayer';

  @override
  String get compVoiceDisconnectedTitle => 'Connexion perdue';

  @override
  String get compVoiceDisconnectedCaption =>
      'Votre conversation jusqu’ici est enregistrée. Vous pouvez vous reconnecter ou continuer par écrit.';

  @override
  String get compVoiceReconnect => 'Se reconnecter';

  @override
  String get compVoiceModeIdle => 'En attente';

  @override
  String get compVoiceModeListening => 'Écoute';

  @override
  String get compVoiceModeProcessing => 'Traitement';

  @override
  String get compVoiceModeSpeaking => 'Parole';

  @override
  String get compVoiceModeMuted => 'Micro coupé';

  @override
  String get compVoiceModeError => 'Erreur';

  @override
  String get compVoiceModeDisconnected => 'Déconnecté';

  @override
  String get compVoiceTextOnlyNotice =>
      'La voix n’est pas encore activée. Écrivez ci-dessous ce que vous diriez ; la réponse s’affiche en sous-titres.';

  @override
  String get compVoiceGreeting =>
      'Bonjour. Dites-moi ce qui vous préoccupe, quand vous serez prêt·e.';

  @override
  String get compVoiceNeedsConsent =>
      'Le compagnon a d’abord besoin de votre autorisation pour utiliser l’IA. Touchez Écrire plutôt pour l’accorder.';

  @override
  String get compVoiceNothingLost =>
      'Rien n’a été perdu. Réessayez dans un instant.';

  @override
  String get compSourceSheetTitle => 'Source';

  @override
  String get compExplainsTitle =>
      'Le compagnon explique, sans poser de diagnostic';

  @override
  String get compExplainsBody =>
      'Les réponses s’appuient sur des sources validées et sont rédigées par l’IA. Seul·e un·e professionnel·le qualifié·e peut poser un diagnostic ou recommander un traitement.';

  @override
  String get compUrgentHelp => 'Aide urgente';

  @override
  String compUrgentBody(String crisisLine) {
    return 'Si vous ne vous sentez pas en sécurité ou êtes en crise, n’attendez pas. Contactez les services d’urgence locaux, ou appelez $crisisLine. On vous répond jour et nuit, gratuitement et en toute confidentialité.';
  }

  @override
  String get compUrgentAiNote =>
      'Le compagnon est une IA et ne peut pas vous envoyer de l’aide.';

  @override
  String get compOpenHelpNow => 'Ouvrir Aide immédiate';

  @override
  String get compTalkToProfessional => 'Parler à un·e professionnel·le';

  @override
  String get compMenuTitle => 'Conversations et confidentialité';

  @override
  String get compPrivateConversation => 'Conversation privée';

  @override
  String get compPrivateOn =>
      'Activé : cette conversation n’est pas enregistrée et aucun résumé n’est gardé.';

  @override
  String get compPrivateOff =>
      'Désactivé : enregistrée dans votre historique, visible par vous seul·e.';

  @override
  String get compConversationHistory => 'Historique des conversations';

  @override
  String get compNewConversation => 'Nouvelle conversation';

  @override
  String get compEndSummarise => 'Terminer et résumer';

  @override
  String get compShownOnceDiscarded => 'Affiché une fois, puis effacé';

  @override
  String get compDeleteThisConversation => 'Supprimer cette conversation';

  @override
  String get compConversationDeleted => 'Conversation supprimée';

  @override
  String get compDeleteAllTitle => 'Supprimer toutes les conversations ?';

  @override
  String get compDeleteOneTitle => 'Supprimer cette conversation ?';

  @override
  String get compDeleteAllBody =>
      'Toutes les conversations et tous les résumés sont supprimés de votre compte immédiatement. Cette action est irréversible.';

  @override
  String get compDeleteOneBody =>
      'Les messages et l’éventuel résumé sont supprimés de votre compte immédiatement. Cette action est irréversible.';

  @override
  String get compDeleteAll => 'Tout supprimer';

  @override
  String get compDelete => 'Supprimer';

  @override
  String get compStopSharing => 'Arrêter de partager le résumé';

  @override
  String compShareWith(String name) {
    return 'Partager le résumé avec $name';
  }

  @override
  String get compYourProfessional => 'votre professionnel·le';

  @override
  String get compSharedSubtitle =>
      'Votre professionnel·le peut voir ce résumé, pas les messages.';

  @override
  String get compShareSubtitle =>
      'Seul le résumé est partagé, jamais les messages.';

  @override
  String get compShareNeedsSummary =>
      'Seul un résumé enregistré peut être partagé. Terminez et résumez d’abord la conversation.';

  @override
  String get compSharingStopped => 'Partage arrêté';

  @override
  String get compSummaryShared => 'Résumé partagé';

  @override
  String get compDeleteConversation => 'Supprimer la conversation';

  @override
  String get compPreviewStateTitle => 'Aperçu de l’état du compagnon';

  @override
  String get compPrevIntro => 'Introduction';

  @override
  String get compPrevStreaming => 'Réponse en cours';

  @override
  String get compPrevStreamingDesc =>
      'Points de saisie, puis les mots arrivent';

  @override
  String get compPrevFailed => 'Échec de la réponse';

  @override
  String get compPrevFailedDesc =>
      'Hors ligne ou erreur du fournisseur, avec nouvel essai';

  @override
  String get compPrevSafety => 'Écran intermédiaire de sécurité';

  @override
  String get compPrevSafetyDesc =>
      'Affiché quand un message soulève une inquiétude pour la sécurité';

  @override
  String get compPrevNewDesc => 'Chat vide avec suggestions';

  @override
  String get compPrevPrivateDesc => 'Non enregistré dans l’historique';

  @override
  String get compPrevTopics => 'Sujets suggérés';

  @override
  String get compPrevReflectDesc => '4 questions';

  @override
  String get compPrevSummaryDesc => 'Résumé, activité, orientation';

  @override
  String get compClose => 'Fermer';

  @override
  String get compOrbIntroLabel => 'La sphère du compagnon';

  @override
  String get compIntroTitle => 'Découvrez votre compagnon';

  @override
  String get compIntroBody =>
      'Une IA avec qui réfléchir à voix haute, qui écoute, reformule ce que vous dites et propose de petites étapes.';

  @override
  String get compDiscAiLead => 'C’est une IA, pas un·e clinicien·ne.';

  @override
  String get compDiscAiBody =>
      'L’IA ne peut pas poser de diagnostic, prescrire ni modifier un plan de soins établi par votre professionnel·le.';

  @override
  String get compDiscPrivateLead => 'Vos conversations restent privées.';

  @override
  String get compDiscPrivateBody =>
      'Supprimez-en une, ou toutes, quand vous le souhaitez.';

  @override
  String get compDiscUrgentLead => 'Si c’est urgent,';

  @override
  String get compDiscUrgentBody =>
      'vous serez orienté·e vers des personnes qui peuvent vous aider tout de suite.';

  @override
  String get compStartTalking => 'Commencer à parler';

  @override
  String get compUseVoice => 'Utiliser plutôt la voix';

  @override
  String get compIntroConsent =>
      'En commençant, vous autorisez l’IA à traiter ce que vous écrivez ou dites. Vous pouvez désactiver cela à tout moment dans Confidentialité.';

  @override
  String get compStartConversation => 'Commencer une conversation';

  @override
  String get compWhatsOnMind => 'Qu’est-ce qui vous préoccupe ?';

  @override
  String get compFollowGuide => 'Ou suivez un guide';

  @override
  String get compGuidedReflection => 'Réflexion guidée';

  @override
  String get compReflectMeta => '4 questions · 5 min';

  @override
  String get compMoodCheckIn => 'Bilan d’humeur';

  @override
  String get compOneMin => '1 min';

  @override
  String get compMoodQuestion => 'Comment vous sentez-vous en ce moment ?';

  @override
  String get compMoodWordsQuestion => 'Des mots qui vous correspondent ?';

  @override
  String get compMoodNoteLabel => 'Ajoutez une note, si vous voulez';

  @override
  String get compMoodNoteHint => 'Qu’est-ce qui se cache derrière ?';

  @override
  String get compMoodNoteHelper => 'Vous seul·e pouvez voir ceci.';

  @override
  String get compSaveCheckIn => 'Enregistrer le bilan';

  @override
  String compMoodMessage(String mood) {
    return 'Bilan d’humeur : $mood.';
  }

  @override
  String compMoodMessageWords(String mood, String words) {
    return 'Bilan d’humeur : $mood. Mots qui me correspondent : $words.';
  }

  @override
  String get compCheckInSaved => 'Bilan enregistré';

  @override
  String compReflectProgress(int current, int total) {
    return 'Réflexion guidée · $current sur $total';
  }

  @override
  String compReflectProgressLabel(int current, int total) {
    return 'Question $current sur $total';
  }

  @override
  String get compFinish => 'Terminer';

  @override
  String get compCompanion => 'Compagnon';

  @override
  String get compReflectNote =>
      'Une phrase suffit. Il n’y a pas de bonne réponse.';

  @override
  String get compReflectHint => 'Écrivez autant ou aussi peu que vous voulez';

  @override
  String get compSayItInstead => 'Le dire plutôt';

  @override
  String get compSkipThis => 'Passer celle-ci';

  @override
  String get compFinishReflection => 'Terminer la réflexion';

  @override
  String get compNextPrompt => 'Question suivante';

  @override
  String get compSummaryPrivateBody =>
      'Ce résumé est affiché une seule fois et n’est pas enregistré.';

  @override
  String get compSummaryWriting =>
      'Rédaction d’un court résumé. L’IA tourne sur le propre serveur de Mettafy, cela peut donc prendre jusqu’à une minute.';

  @override
  String get compSummaryErrorTitle => 'Impossible de rédiger le résumé';

  @override
  String get compNothingToSummarise => 'Rien à résumer pour l’instant';

  @override
  String get compNothingToSummariseBody =>
      'Échangez d’abord un peu avec le compagnon, puis revenez ici.';

  @override
  String get compBackToConversation => 'Retour à la conversation';

  @override
  String get compThisConversation => 'Cette conversation';

  @override
  String get compRecommendedNext => 'À faire ensuite';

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
    return '$minutes min · suggéré par votre compagnon';
  }

  @override
  String get compTalkPersonTitle => 'Parler à quelqu’un vous aiderait-il ?';

  @override
  String get compTalkPersonBody =>
      'Si cela revient souvent, un·e psychologue ou un·e conseiller·ère peut travailler dessus avec vous. Le compagnon ne peut pas remplacer cela.';

  @override
  String get compSeeProfessionals => 'Voir les professionnel·les';

  @override
  String compSummaryLabelAi(String label) {
    return '$label. Rédigé par l’IA à partir de cette conversation.';
  }

  @override
  String compSummaryLabelTemplate(String label) {
    return '$label. Rédigé à partir d’un modèle fixe car l’IA n’était pas disponible.';
  }

  @override
  String compLabelSentence(String label) {
    return '$label.';
  }

  @override
  String get compSummariesDisclaimer =>
      'Les résumés sont rédigés par l’IA. Ce n’est pas une évaluation clinique.';

  @override
  String get compSessionSummary => 'Résumé de la séance';

  @override
  String get compAutomaticSummary => 'Résumé automatique';

  @override
  String get compAiSummary => 'Résumé IA';

  @override
  String get compSaveToInsights => 'Enregistrer dans Tendances';

  @override
  String get compDone => 'Terminé';

  @override
  String get compSavedToInsights => 'Enregistré dans Tendances';

  @override
  String compIdentitySemantics(String title) {
    return '$title. IA, pas un·e clinicien·ne.';
  }

  @override
  String get compOrbLabel => 'Sphère du compagnon';

  @override
  String get compPrivateAiNotClinician => 'Privé · IA · pas un·e clinicien·ne';

  @override
  String get compAiNotClinician => 'IA · pas un·e clinicien·ne';

  @override
  String get compSources => 'Sources';

  @override
  String compSourceSemantics(String label) {
    return 'Source : $label. Ouvre les détails';
  }

  @override
  String get compNeedHelpTitle => 'Besoin d’aide tout de suite ?';

  @override
  String compNeedHelpBody(String crisisLine) {
    return 'Si vous ne vous sentez pas en sécurité ou êtes en crise, contactez les services d’urgence locaux ou $crisisLine. On vous répond jour et nuit.';
  }

  @override
  String get compSafetyQuestion => 'Êtes-vous en sécurité en ce moment ?';

  @override
  String compSafetyBody(String crisisLine) {
    return 'Vous n’avez pas à gérer cela seul·e. Une personne formée peut parler avec vous maintenant, gratuitement et en toute confidentialité : $crisisLine.';
  }

  @override
  String get compGetHelpNow => 'Obtenir de l’aide';

  @override
  String get compFindProfessional => 'Trouver un·e professionnel·le';

  @override
  String get compSafeForNow => 'Je suis en sécurité pour l’instant';

  @override
  String get compPrivateNotSaved =>
      'Conversation privée · non enregistrée dans l’historique';

  @override
  String compPrivateToYou(String when) {
    return 'Visible par vous seul·e · $when';
  }

  @override
  String compStartedAt(String day, String time) {
    return '$day, $time';
  }

  @override
  String get compThinking => 'Le compagnon réfléchit';

  @override
  String get compAiRestingTitle => 'L’IA se repose pour le moment';

  @override
  String get compAiRestingBody =>
      'C’était une réponse fixe, pas l’IA. Votre message est enregistré. Réessayez dans une minute ou deux.';

  @override
  String get compCouldNotReplyTitle => 'Le compagnon n’a pas pu répondre';

  @override
  String get compCouldNotReplyBody =>
      'Votre message est enregistré. Réessayez, ou revenez plus tard.';

  @override
  String get compRetry => 'Réessayer';

  @override
  String get compEmptyBody =>
      'Écrivez, ou utilisez la voix. Choisissez un point de départ ci-dessous si cela vous aide.';

  @override
  String get compSafetyFirst => 'La sécurité d’abord';

  @override
  String get compFixedReply => 'Réponse fixe · l’IA n’était pas disponible';

  @override
  String get compYouSaid => 'Vous avez dit';

  @override
  String get compCompanionSaid => 'Le compagnon a dit';

  @override
  String get compConsentTitle => 'Autoriser l’IA à lire vos messages ?';

  @override
  String get compConsentBody =>
      'Le compagnon a besoin de votre autorisation pour traiter vos messages avec l’IA. Le traitement se fait sur le propre serveur de Mettafy, ne sert jamais à poser un diagnostic, et vous pouvez le désactiver à tout moment dans Confidentialité.';

  @override
  String get compSaving => 'Enregistrement…';

  @override
  String get compAllowContinue => 'Autoriser et continuer';

  @override
  String get compHelpNow => 'Aide immédiate';

  @override
  String get compMessageField => 'Écrire à votre compagnon';

  @override
  String get compSwitchToVoice => 'Passer à la voix';

  @override
  String get compShowWholeReply => 'Afficher toute la réponse';

  @override
  String get compSend => 'Envoyer';

  @override
  String get compHistoryPrivacy =>
      'Vous seul·e pouvez les voir. Les professionnel·les ne voient une conversation que si vous choisissez d’en partager le résumé.';

  @override
  String get compConvoActions => 'Supprimer ou partager cette conversation';

  @override
  String get compNoConversations => 'Aucune conversation';

  @override
  String get compNoConversationsBody =>
      'Les conversations que vous gardez s’affichent ici. Les conversations privées ne sont jamais enregistrées.';

  @override
  String get compAllDeleted => 'Toutes les conversations ont été supprimées';

  @override
  String get compDeleteAllConversations => 'Supprimer toutes les conversations';

  @override
  String get compNotSummarised => 'Pas encore résumées';

  @override
  String get compNotSummarisedBody =>
      'Ouvrez la conversation et choisissez Terminer et résumer pour ajouter un court résumé.';

  @override
  String get compContinueConversation => 'Reprendre la conversation';

  @override
  String get compHistoryLoadError => 'Impossible de charger vos conversations';

  @override
  String get compCheckConnection => 'Vérifiez votre connexion et réessayez.';

  @override
  String get compConversations => 'Conversations';

  @override
  String get compHistorySubtitle =>
      'Les résumés de ce dont vous avez parlé. Supprimez-en quand vous voulez.';

  @override
  String get compBackToChat => 'Retour au chat';

  @override
  String get compVoicePreviewTitle => 'Aperçu du mode vocal';

  @override
  String get compPreviewVoiceModes => 'Aperçu des modes vocaux';

  @override
  String get compMinimiseVoice => 'Réduire la voix';

  @override
  String get compVoiceSemantics => 'Voix. IA, pas un·e clinicien·ne.';

  @override
  String get compVoice => 'Voix';

  @override
  String get compCaptionsOn => 'Sous-titres activés';

  @override
  String get compCaptionsOff => 'Sous-titres désactivés';

  @override
  String compQuoteLive(String caption) {
    return '« $caption… »';
  }

  @override
  String compQuote(String caption) {
    return '« $caption »';
  }

  @override
  String compVoiceGetHelp(String crisisLine) {
    return 'Obtenir de l’aide · $crisisLine';
  }

  @override
  String get compVoiceTypeInstead => 'Écrire plutôt';

  @override
  String get compEndVoice => 'Terminer la conversation vocale';

  @override
  String get compTranscript => 'Transcription';

  @override
  String get compTranscriptNote =>
      'Enregistrée avec cette conversation. L’audio n’est pas conservé.';

  @override
  String get compYou => 'Vous';

  @override
  String get compTypeWhatYouWouldSay => 'Écrivez ce que vous diriez';

  @override
  String get compBackToHome => 'Retour à l’accueil';

  @override
  String get compAiCompanion => 'Compagnon IA';

  @override
  String get compPreviewStates => 'Aperçu des états du compagnon';

  @override
  String get compAnAiNotClinician => 'Une IA, pas un·e clinicien·ne';

  @override
  String get compPanelBody =>
      'L’IA écoute et propose de petites étapes, mais ne peut pas poser de diagnostic, prescrire ni modifier votre plan de soins. Les réponses indiquent leurs sources.';

  @override
  String get compGuides => 'Guides';

  @override
  String get compSummaryOfConversation => 'Résumé IA de cette conversation';

  @override
  String get compSuggestedForYou => 'Suggéré pour vous';

  @override
  String get compPrivacy => 'Confidentialité';

  @override
  String get compPrivateShort =>
      'Non enregistrée dans l’historique, aucun résumé gardé.';

  @override
  String get compWellbeingDisclaimer =>
      'Mettafy accompagne le bien-être. Mettafy ne pose pas de diagnostic.';

  @override
  String get appTitle => 'Mettafy';

  @override
  String get languageIndianGroup => 'Langues indiennes';

  @override
  String get languageGlobalGroup => 'Autres langues';

  @override
  String get languageCrisisTitle => 'Les infos d’urgence restent locales';

  @override
  String languageCrisisBody(String crisisLine) {
    return 'Aide immédiate affiche toujours $crisisLine et les services d’urgence en Inde, quelle que soit la langue choisie.';
  }

  @override
  String get languageAiTitle => 'Le compagnon parle votre langue';

  @override
  String get languageAiNote =>
      'Le compagnon répond dans la langue que vous choisissez. Certaines réponses peuvent être plus simples qu’en anglais pendant que nous l’améliorons.';

  @override
  String get languageSaveFailed =>
      'Modifié sur cet appareil. Nous n’avons pas pu l’enregistrer sur votre compte ; nous réessaierons la prochaine fois.';

  @override
  String engageWelcomeDay(int day, int total) {
    return 'Jour $day sur $total';
  }

  @override
  String engageWelcomeProgress(int done, int total) {
    return '$done sur $total faites';
  }

  @override
  String get engageMilestoneThanks => 'Merci';

  @override
  String get engageRecapSee => 'Voir vos tendances';

  @override
  String get engageProgrammes => 'Programmes';

  @override
  String get engageProgrammesIntro =>
      'Quelques minutes par jour, sur un nombre de jours défini. Avancez à votre rythme : chaque jour vous attend, le temps qu’il faudra.';

  @override
  String get engageProgrammesExploreBody =>
      'Des journées guidées pour le sommeil, le calme et le stress.';

  @override
  String engageProgrammeMeta(int days, String minutes) {
    return '$days jours · $minutes min par jour';
  }

  @override
  String get engageWhyCheck =>
      'Suggéré d’après votre dernier bilan de bien-être';

  @override
  String get engageWhyGoal => 'Correspond à un objectif que vous avez choisi';

  @override
  String get engageDraft => 'Brouillon · en cours de revue clinique';

  @override
  String get engageStart => 'Commencer le programme';

  @override
  String get engageContinue => 'Continuer';

  @override
  String engageProgress(int done, int total) {
    return '$done jours sur $total';
  }

  @override
  String engageDay(int n) {
    return 'Jour $n';
  }

  @override
  String get engageDayOpens => 'S’ouvre après le jour précédent';

  @override
  String get engageOpenPractice => 'Ouvrir la pratique';

  @override
  String get engageReflectOn => 'Pour réfléchir';

  @override
  String engageMarkDone(int n) {
    return 'Marquer le jour $n comme fait';
  }

  @override
  String engageDayDone(int n) {
    return 'Jour $n terminé.';
  }

  @override
  String get engageFinished => 'Terminé. Gardez ce qui vous a aidé.';

  @override
  String get engageStartAgain => 'Recommencer';

  @override
  String get engageLeave => 'Arrêter ce programme';

  @override
  String engageLeaveTitle(String title) {
    return 'Arrêter $title ?';
  }

  @override
  String get engageLeaveBody =>
      'Si vous le reprenez plus tard, il recommencera au jour 1.';

  @override
  String get engageLeaveYes => 'Arrêter';

  @override
  String engageSwitchTitle(String title) {
    return 'Commencer $title ?';
  }

  @override
  String engageSwitchBody(String current) {
    return 'Cela arrête $current. Un programme à la fois, pour garder les choses légères.';
  }

  @override
  String get engageSwitchYes => 'Commencer celui-ci';

  @override
  String get engageTodayInProgramme => 'Aujourd’hui dans votre programme';

  @override
  String engageTry(String title) {
    return 'Essayer $title';
  }

  @override
  String get engageNotNow => 'Pas maintenant';

  @override
  String get engageNoProgrammes => 'Aucun programme pour l’instant';

  @override
  String get engageNoProgrammesBody =>
      'Les nouveaux programmes apparaîtront ici une fois examinés.';

  @override
  String homeGoodMorning(String name) {
    return 'Bonjour, $name';
  }

  @override
  String homeGoodAfternoon(String name) {
    return 'Bon après-midi, $name';
  }

  @override
  String homeGoodEvening(String name) {
    return 'Bonsoir, $name';
  }

  @override
  String homeWelcomeName(String name) {
    return 'Bienvenue, $name';
  }

  @override
  String get homeGoodMorningPlain => 'Bonjour';

  @override
  String get homeGoodAfternoonPlain => 'Bon après-midi';

  @override
  String get homeGoodEveningPlain => 'Bonsoir';

  @override
  String get homeWelcomePlain => 'Bienvenue';

  @override
  String get homeNotifications => 'Notifications';

  @override
  String get homeYourProfile => 'Votre profil';

  @override
  String get homeWebSubtitleNew =>
      'Quelques petites étapes pour faire de Mettafy votre espace. Dans l’ordre que vous voulez.';

  @override
  String get homeWebSubtitle =>
      'Encore une activité aujourd’hui, et la consultation de jeudi est confirmée.';

  @override
  String get homeDailyCheckIn => 'Bilan du jour';

  @override
  String get homeContinueRoutine => 'Poursuivre la routine';

  @override
  String get homePreviewStates => 'Aperçu des états de l’accueil';

  @override
  String get homePreviewState => 'Aperçu de l’état de l’accueil';

  @override
  String get homeNotDiagnoseFooter =>
      'Mettafy accompagne le bien-être. Mettafy ne pose pas de diagnostic.';

  @override
  String get homeSignInToContinue => 'Connectez-vous pour continuer';

  @override
  String get homeLeadNewUser => 'Nouvel utilisateur';

  @override
  String get homeLeadReturning => 'Utilisateur de retour';

  @override
  String get homeLeadIncomplete => 'Questionnaire incomplet';

  @override
  String get homeLeadCompleted => 'Questionnaire terminé';

  @override
  String get homeLeadAppointment => 'Rendez-vous à venir';

  @override
  String get homeLeadInactive => 'Aucune activité récente';

  @override
  String get homeLeadReview => 'Avis professionnel recommandé';

  @override
  String homeCheckInsThisWeek(int count, int total) {
    return '$count bilans sur $total cette semaine';
  }

  @override
  String get homeOverviewEyebrowWide => 'Aperçu bien-être · cette semaine';

  @override
  String get homeThisWeek => 'Cette semaine';

  @override
  String get homeHeroTitle => 'Des soirées plus sereines';

  @override
  String homeHeroBodyWide(int count, int days) {
    return 'Vous avez fait votre bilan $count jours sur les $days derniers, et vous mettez moins de temps à décompresser qu’il y a quinze jours.';
  }

  @override
  String homeHeroBody(int count, int days) {
    return 'Vous avez fait votre bilan $count jours sur les $days derniers, et vous mettez moins de temps à décompresser.';
  }

  @override
  String homeCountOfTotal(int count, int total) {
    return '$count sur $total';
  }

  @override
  String get homeStatCheckIns => 'Bilans';

  @override
  String homeMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get homeStatPractice => 'Pratique';

  @override
  String get homeStatAverageSleep => 'Sommeil moyen';

  @override
  String get homeSeeInsights => 'Voir les tendances';

  @override
  String get homeFirstStepsTitle =>
      'Trois petites étapes pour vous approprier l’appli';

  @override
  String get homeFirstStepsBody =>
      'Dans l’ordre que vous voulez, ou revenez plus tard.';

  @override
  String get homeFirstStepAccount => 'Créer votre compte';

  @override
  String get homeFirstStepCheck => 'Faire le questionnaire de bien-être';

  @override
  String get homeFirstStepBreathing => 'Essayer une pause respiration';

  @override
  String homeStepsDone(int done, int total) {
    return '$done étapes sur $total faites';
  }

  @override
  String get homeResumeCheckTitle =>
      'Reprenez votre questionnaire de bien-être';

  @override
  String homeResumeCheckProgress(int answered, int total, int minutes) {
    return '$answered sur $total répondues · environ $minutes min restantes';
  }

  @override
  String homeAnswered(int answered, int total) {
    return '$answered sur $total répondues';
  }

  @override
  String get homeResumeCheckSaved =>
      'Vos réponses jusqu’ici sont enregistrées sur votre compte.';

  @override
  String get homeResume => 'Reprendre';

  @override
  String get homeResultReadyTitle =>
      'Votre questionnaire de bien-être est prêt';

  @override
  String get homeCompletedToday => 'Terminé aujourd’hui';

  @override
  String get homeResultReadyBody =>
      'La plupart des domaines sont dans une zone habituelle. Le sommeil ressort comme celui qui mérite un peu d’attention.';

  @override
  String get homeScreeningNotDiagnosis =>
      'Un résultat de dépistage, pas un diagnostic.';

  @override
  String get homeViewResults => 'Voir les résultats';

  @override
  String get homeNoCatchUpTitle => 'Pas besoin de rattraper';

  @override
  String get homeNoCatchUpBody =>
      'Cela fait un petit moment, et ce n’est pas grave. Rien n’a été perdu. Commencez par une seule minute.';

  @override
  String get homeOneMinuteReset => 'Pause d’une minute';

  @override
  String get homeLighterPlan => 'Programme allégé';

  @override
  String get homeLighterPlanToast =>
      'Aujourd’hui, il ne reste qu’une courte activité';

  @override
  String get homeReviewTitle => 'L’avis d’un·e professionnel·le pourrait aider';

  @override
  String get homeReviewBody =>
      'Votre dernier dépistage suggère qu’il pourrait être utile d’en parler avec un·e professionnel·le qualifié·e. C’est une suggestion, pas un diagnostic.';

  @override
  String get homeFindProfessional => 'Trouver un·e professionnel·le';

  @override
  String get homeNotNow => 'Pas maintenant';

  @override
  String get homeToday => 'Aujourd’hui';

  @override
  String get homeTomorrow => 'Demain';

  @override
  String homeInDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Dans $days jours',
      one: 'Dans $days jour',
    );
    return '$_temp0';
  }

  @override
  String homeAppointmentWhen(String when) {
    return 'Rendez-vous · $when';
  }

  @override
  String homeVideoConsultation(int minutes) {
    return 'Consultation vidéo · $minutes min';
  }

  @override
  String homeKindVideo(String kind, int minutes) {
    return '$kind · Vidéo, $minutes min';
  }

  @override
  String get homeDetails => 'Détails';

  @override
  String get homeReschedule => 'Reporter';

  @override
  String get homeJoinOpens => 'L’accès s’ouvre 10 minutes avant le début.';

  @override
  String get homeAppointmentsEyebrow => 'Rendez-vous';

  @override
  String get homeNothingBooked => 'Aucune réservation';

  @override
  String get homeNothingBookedBody =>
      'Quand vous voudrez parler à quelqu’un, vous trouverez un créneau ici.';

  @override
  String get homeMoodQuestion => 'Comment allez-vous en ce moment ?';

  @override
  String get homeTapToCheckIn => 'Touchez pour faire votre bilan';

  @override
  String homeCheckInSavedMood(String mood) {
    return 'Bilan enregistré · $mood';
  }

  @override
  String get homeAddDetail => 'Ajouter des détails';

  @override
  String get homeRoutineLoadError => 'Votre routine ne s’est pas chargée';

  @override
  String get homeDailyPlan => 'Programme d’activités du jour';

  @override
  String get homeTodaysRoutine => 'Routine du jour';

  @override
  String homeDoneCount(int done, int total) {
    return '$done sur $total faites';
  }

  @override
  String get homeSeeAll => 'Tout voir';

  @override
  String get homeNothingPlanned =>
      'Rien de prévu aujourd’hui. Le repos compte aussi.';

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
    return '$meta · passée';
  }

  @override
  String get homeReplaceOrSkip => 'Remplacer ou passer';

  @override
  String get homeNotTodayTitle => 'Pas aujourd’hui ?';

  @override
  String get homeSwapShorter => 'Remplacer par quelque chose de plus court';

  @override
  String get homeSwappedToast => 'Remplacée par un ancrage de 3 minutes';

  @override
  String get homeSkipKeepWeek => 'Passer pour aujourd\'hui';

  @override
  String get homeSkippedToast => 'Passée. C\'est tout à fait normal.';

  @override
  String get homeTalkItThrough => 'En parler';

  @override
  String get homeTalkPrompt => 'Envie d’en parler ?';

  @override
  String get homeAiCompanion => 'Compagnon IA';

  @override
  String get homeHumanSupport => 'Soutien humain';

  @override
  String get homeAiNotClinician => 'IA · pas un·e clinicien·ne';

  @override
  String get homeCompanionPrompt =>
      'Quoi que vous ayez en tête, vous pouvez en parler ici, avec vos propres mots.';

  @override
  String get homeContinueConversation => 'Reprendre la conversation';

  @override
  String get homeTalkByVoice => 'Parler à voix haute';

  @override
  String get homeMoodWeekFew =>
      'Faites votre bilan encore quelques jours pour voir votre semaine se dessiner.';

  @override
  String get homeMoodWeekSteady =>
      'Stable sur les jours où vous avez fait votre bilan.';

  @override
  String homeMoodWeekRange(String low, String high) {
    return 'Au plus bas $low, au plus haut $high.';
  }

  @override
  String get homeMoodMonthFew =>
      'Quelques semaines de bilans de plus montreront votre tendance.';

  @override
  String get homeMoodMonthUp => 'Une légère hausse ces dernières semaines.';

  @override
  String get homeMoodMonthDown =>
      'Un peu plus bas qu’il y a quelques semaines.';

  @override
  String get homeMoodMonthSteady => 'Plutôt stable ces dernières semaines.';

  @override
  String get homeMoodThisWeek => 'Humeur cette semaine';

  @override
  String get homeMoodThisMonth => 'Humeur ce mois-ci';

  @override
  String get homeRangeWeek => 'Semaine';

  @override
  String get homeRangeMonth => 'Mois';

  @override
  String homeChartLabel(String title, String summary) {
    return '$title. $summary';
  }

  @override
  String get homeAssessmentSummary => 'Résumé des questionnaires';

  @override
  String get homeMoodCheckTypical =>
      'Questionnaire sur l’humeur · zone habituelle';

  @override
  String get homeTodayScreening =>
      'Aujourd’hui · un dépistage, pas un diagnostic';

  @override
  String get homeResultTypicalLabel =>
      'Résultat dans la partie habituelle de l’échelle';

  @override
  String get homeWellbeingCheck => 'Questionnaire de bien-être';

  @override
  String get homeSleepThisWeek => 'Sommeil cette semaine';

  @override
  String get homeSleep => 'Sommeil';

  @override
  String get homeAverage => 'en moyenne';

  @override
  String homeSleepChartLabel(String average) {
    return 'Sommeil de chaque nuit cette semaine, d’après vos bilans. Moyenne : $average.';
  }

  @override
  String homeSleepLongest(String day) {
    return 'Nuit la plus longue : $day, d’après vos réponses aux bilans.';
  }

  @override
  String get homeSleepEmpty =>
      'Répondez à la question sur le sommeil dans votre bilan pour voir vos nuits ici.';

  @override
  String get homeSupportTitle => 'Du soutien, quand vous le souhaitez';

  @override
  String get homeSupportBody =>
      'Psychiatres, psychologues et conseiller·ères disponibles cette semaine.';

  @override
  String get homeNeedHelpNow => 'Besoin d’aide tout de suite ?';

  @override
  String homeContactEmergency(String crisisLine) {
    return 'Contactez les services d’urgence locaux ou $crisisLine.';
  }

  @override
  String get homeEyebrow => 'Accueil';

  @override
  String get homeCheckInSubtitle =>
      'Une minute pour remarquer comment vous allez. Seule l’humeur est nécessaire ; tout le reste est facultatif.';

  @override
  String get homeCancel => 'Annuler';

  @override
  String get homeSaveCheckIn => 'Enregistrer le bilan';

  @override
  String get homeScaleEnergyQuestion => 'Comment est votre énergie ?';

  @override
  String get homeEnergyLow => 'Faible';

  @override
  String get homeEnergySteady => 'Stable';

  @override
  String get homeEnergyHigh => 'Élevée';

  @override
  String get homeScaleSleepQuestion => 'Comment avez-vous dormi cette nuit ?';

  @override
  String get homeSleepPoorly => 'Mal';

  @override
  String get homeSleepLightly => 'Léger';

  @override
  String get homeSleepOkay => 'Correct';

  @override
  String get homeSleepWell => 'Bien';

  @override
  String get homeScaleStressQuestion =>
      'Quel niveau de stress avez-vous ressenti aujourd’hui ?';

  @override
  String get homeStressVeryLittle => 'Très peu';

  @override
  String get homeStressSome => 'Un peu';

  @override
  String get homeStressQuiteALot => 'Beaucoup';

  @override
  String get homeChooseOne => 'Choisissez-en un';

  @override
  String get homeOptional => 'Facultatif';

  @override
  String get homeNoteLabel => 'Quelque chose à retenir ? (facultatif)';

  @override
  String get homeNoteHint => 'Un mot ou quelques lignes sur aujourd’hui';

  @override
  String get homeNoteHelper => 'Vous seul·e pouvez voir cette note.';

  @override
  String get homeCheckInPrivacy =>
      'Les bilans vous aident à repérer des tendances dans le temps. Ils restent privés et ne sont pas un diagnostic. Passez ce que vous voulez.';

  @override
  String get homeSupportSheetTitle => 'Vous n’avez pas à affronter cela seul·e';

  @override
  String get homeSupportSheetBody =>
      'Votre bilan est enregistré. Ce que vous avez écrit semble vraiment difficile. Si vous risquez de passer à l’acte sur des pensées de vous faire du mal, ou si vous n’êtes pas en sécurité en ce moment, parlez à quelqu’un maintenant.';

  @override
  String get homeCall => 'Appeler';

  @override
  String get homeMoreHelp => 'Autres moyens d’obtenir de l’aide maintenant';

  @override
  String get homeBackToHome => 'Retour à l’accueil';

  @override
  String get homeNotEmergency =>
      'Mettafy n’est pas un service d’urgence et ne surveille pas les bilans.';

  @override
  String get homeConnectionError => 'Vérifiez votre connexion et réessayez.';

  @override
  String get homeMarkAllRead => 'Tout marquer comme lu';

  @override
  String get homeNotificationSettings => 'Paramètres des notifications';

  @override
  String get homeNotificationsNew => 'Nouvelles';

  @override
  String get homeNotificationsEarlier => 'Plus anciennes';

  @override
  String get homeAllCaughtUpSentence => 'Vous êtes à jour.';

  @override
  String homeNewSinceLastLooked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nouvelles depuis votre dernière visite.',
      one: '$count nouvelle depuis votre dernière visite.',
    );
    return '$_temp0';
  }

  @override
  String homeNotificationLabel(String title, String body, String when) {
    return '$title. $body. $when';
  }

  @override
  String homeNotificationUnreadLabel(String title, String body, String when) {
    return 'Non lue. $title. $body. $when';
  }

  @override
  String get homeNotificationPrivacy =>
      'Les notifications n’affichent jamais de résultats, de noms de professionnel·les ni de texte de conversation sur votre écran de verrouillage.';

  @override
  String get homeFilterAll => 'Toutes';

  @override
  String get homeFilterUnread => 'Non lues';

  @override
  String homeFilterUnreadCount(int count) {
    return 'Non lues · $count';
  }

  @override
  String get homeAllCaughtUp => 'Vous êtes à jour';

  @override
  String get homeAllCaughtUpBody =>
      'Les nouveaux rappels et mises à jour s’afficheront ici.';

  @override
  String get homeNothingHereYet => 'Rien pour l’instant';

  @override
  String get homeNothingHereYetBody =>
      'Les rappels, les mises à jour de rendez-vous et votre récap de la semaine s’afficheront ici.';

  @override
  String get homeShowAll => 'Tout afficher';

  @override
  String get homeNotificationsLoadError =>
      'Impossible de charger vos notifications';

  @override
  String get homeJustNow => 'À l’instant';

  @override
  String homeMinutesAgo(int minutes) {
    return 'Il y a $minutes min';
  }

  @override
  String homeHoursAgo(int hours) {
    return 'Il y a $hours h';
  }

  @override
  String get homeYesterday => 'Hier';

  @override
  String get homeSkyNoteWaiting =>
      'Un mot que vous vous êtes laissé hier soir vous attend plus bas.';

  @override
  String homeSkyPracticeWeek(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutes',
      one: '1 minute',
    );
    return '$_temp0 de pratique cette semaine. Tout compte.';
  }

  @override
  String homeSkyCheckInsWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours',
      one: '1 jour',
    );
    return 'Vous avez fait votre bilan $_temp0 cette semaine.';
  }

  @override
  String get homeSkyFresh => 'Un petit pas suffit aujourd’hui.';

  @override
  String get homeSkyCaredToday =>
      'Vous avez déjà pris du temps pour vous aujourd’hui.';

  @override
  String get homeMoodReplyLow =>
      'Merci de me l’avoir dit. Gardons cette journée simple et douce.';

  @override
  String get homeMoodReplyOkay =>
      'Merci pour votre bilan. Voici quelque chose pour vous apaiser.';

  @override
  String get homeMoodReplyHigh =>
      'C’est chouette. Aidons ce sentiment à durer.';

  @override
  String get homeSupportStripTitle => 'Envie de parler à quelqu’un ?';

  @override
  String get homeSupportStripBody =>
      'Un soutien gratuit et confidentiel est disponible à tout moment.';

  @override
  String get homeSupportStripAction => 'Soutien';

  @override
  String get homeMomentEyebrow => 'Votre moment du jour';

  @override
  String get homeMomentWhyLow =>
      'Petit et apaisant, pour quand tout semble lourd. Rien à réussir.';

  @override
  String get homeMomentWhyHigh =>
      'Les bons moments durent plus longtemps quand on prend le temps de les remarquer.';

  @override
  String get homeMomentDone =>
      'C’est fait pour aujourd’hui. Le reste, c’est du bonus.';

  @override
  String get homeMomentBegin => 'Commencer';

  @override
  String get homeMomentOtherIdeas => 'Autres idées';

  @override
  String get homeMomentFewerIdeas => 'Moins d’idées';

  @override
  String get homeMomentOrIfYouPrefer => 'Ou, si vous préférez';

  @override
  String get homeMomentAllDone =>
      'Le programme du jour est fait. Le reste, c’est du bonus.';

  @override
  String get homeMomentExplore => 'Explorer les pratiques';

  @override
  String get homeSkyTitle => 'Votre ciel';

  @override
  String get homeSkyStay => 'Les étoiles restent. Toujours.';

  @override
  String homeSkyMoments(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count moments pour vous jusqu’ici',
      one: '1 moment pour vous jusqu’ici',
      zero: 'Votre première étoile n’est qu’à un moment d’ici',
    );
    return '$_temp0';
  }

  @override
  String homeSkyNext(int next) {
    return 'Chaque pratique et chaque bilan ajoutent une étoile. Une nouvelle constellation apparaîtra à $next étoiles.';
  }

  @override
  String homeSkyLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count étoiles',
      one: '1 étoile',
    );
    return '$_temp0, une pour chaque moment pris pour vous';
  }

  @override
  String get homeFollowEyebrow => 'Pour reprendre là où on s’était arrêté';

  @override
  String get homeFollowBetter => 'Mieux que prévu';

  @override
  String get homeFollowStill => 'J’y pense encore';

  @override
  String get homeFollowTalk => 'En parler';

  @override
  String get homeFollowBetterReply =>
      'Tant mieux si ça s’est mieux passé que vous ne le craigniez. C’est bon à se rappeler pour la prochaine fois.';

  @override
  String get homeFollowStillReply =>
      'C’est normal. Mettre ça de côté quelques minutes peut aider, ou nous pouvons en parler.';

  @override
  String get homePatternEyebrow => 'Votre tendance se dessine';

  @override
  String get homePatternBadge => 'Ce qui vous aide le plus · bientôt';

  @override
  String homePatternBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bilans',
      one: 'un bilan',
    );
    return 'Encore $_temp0 et votre première tendance apparaîtra ici, par exemple quelle pratique adoucit vos soirées.';
  }

  @override
  String get homePatternReadyTitle => 'Votre première tendance est prête';

  @override
  String get homePatternReadyBody =>
      'Découvrez ce qui tend à embellir vos journées, d’après vos propres bilans.';

  @override
  String get homeThoughtEyebrow => 'La pensée du jour';

  @override
  String get homeThoughtAnother => 'Une autre pensée';

  @override
  String get homeThought1Head => 'Le nommer aide à l’apaiser.';

  @override
  String get homeThought1Body =>
      'Mettre des mots sur une émotion peut la rendre un peu plus petite.';

  @override
  String get homeThought2Head => 'Le repos fait partie du chemin.';

  @override
  String get homeThought2Body =>
      'Une pause maintenant, c’est ce qui permet de continuer ensuite.';

  @override
  String get homeThought3Head => 'Votre souffle est toujours avec vous.';

  @override
  String get homeThought3Body =>
      'Une expiration lente aide le corps à se poser.';

  @override
  String get homeThought4Head => 'Les petites choses comptent.';

  @override
  String get homeThought4Body =>
      'Deux minutes de douceur, c’est déjà de la douceur.';

  @override
  String get homeThought5Head => 'Les émotions sont de passage.';

  @override
  String get homeThought5Body =>
      'Elles arrivent, restent un moment, puis s’en vont.';

  @override
  String get homeThought6Head =>
      'Offrez-vous l’amitié que vous offrez aux autres.';

  @override
  String get homeThought6Body =>
      'Que diriez-vous à un proche qui aurait eu votre journée ? Essayez de vous le dire.';

  @override
  String get homeThought7Head => 'Remarquez une bonne chose.';

  @override
  String get homeThought7Body =>
      'Pas besoin qu’elle soit grande. Une tasse chaude, un mot gentil, un bout de ciel.';

  @override
  String get homeNoteEyebrowWrite => 'Un mot pour vous, demain';

  @override
  String get homeNoteEyebrowRead => 'Un mot d’hier soir';

  @override
  String get homeNotePrompt => 'Laissez une phrase douce pour le matin';

  @override
  String get homeTomorrowNoteHint =>
      'Vous avez tenu le coup aujourd’hui. Allez-y doucement.';

  @override
  String get homeNoteSave => 'Le garder pour demain';

  @override
  String get homeNoteSaved => 'Enregistré. Il vous attendra à votre réveil.';

  @override
  String get homeNoteChange => 'En écrire un autre';

  @override
  String homeNoteWritten(String time) {
    return 'Écrit par vous à $time';
  }

  @override
  String get homeNoteNotSaved =>
      'Votre mot n’a pas été enregistré. Veuillez réessayer.';

  @override
  String get homeRhythmTitle =>
      'Quand souhaitez-vous un petit bilan en douceur ?';

  @override
  String get homeRhythmBody =>
      'Uniquement aux moments que vous choisissez, jamais plus de deux fois par jour. Modifiable à tout moment dans les Paramètres.';

  @override
  String get homeRhythmMornings => 'Le matin';

  @override
  String get homeRhythmEvenings => 'Le soir';

  @override
  String get homeRhythmBoth => 'Les deux';

  @override
  String get homeRhythmNotNow => 'Pas maintenant';

  @override
  String get homeRhythmSaved =>
      'C’est noté. Vous pouvez changer les horaires à tout moment dans les Paramètres.';

  @override
  String get homeRhythmOff =>
      'Pas de bilan. Mettafy est là chaque fois que vous l’ouvrez.';

  @override
  String homeCompany(int count) {
    return '$count personnes ont pris un moment de calme avec Mettafy au cours de la dernière heure';
  }

  @override
  String get homeWeekMoodDays => 'Votre humeur les jours de bilan';

  @override
  String homeWeekDayMood(String day, String mood) {
    return '$day : $mood';
  }

  @override
  String get homeWeekNoCheckIn => 'pas de bilan';

  @override
  String homeTomorrowEyebrow(String day) {
    return 'Demain · $day';
  }

  @override
  String get homeTomorrowWaits => 'Ce sera là quand le moment te conviendra.';

  @override
  String get insRangeWeek => 'Semaine';

  @override
  String get insRangeMonth => 'Mois';

  @override
  String get insRangeQuarter => '3 mois';

  @override
  String get insRangeWeekPhrase => 'cette semaine';

  @override
  String get insRangeMonthPhrase => 'ces quatre dernières semaines';

  @override
  String get insRangeQuarterPhrase => 'ces trois derniers mois';

  @override
  String insPeriod(String start, String end) {
    return '$start au $end';
  }

  @override
  String get insMetricMood => 'Humeur';

  @override
  String get insMetricSleep => 'Sommeil';

  @override
  String get insMetricStress => 'Stress';

  @override
  String get insMetricEnergy => 'Énergie';

  @override
  String get insMetricPractice => 'Pratique';

  @override
  String get insMetricCheckins => 'Bilans';

  @override
  String get insLegendMood => 'Humeur, auto-évaluée';

  @override
  String get insLegendSleep => 'Sommeil, heures (estimation)';

  @override
  String get insLegendStress => 'Stress, auto-évalué';

  @override
  String get insLegendEnergy => 'Énergie, auto-évaluée';

  @override
  String get insLegendPractice => 'Pratique, minutes';

  @override
  String get insLegendCheckins => 'Bilans';

  @override
  String insMinutes(int count) {
    return '$count min';
  }

  @override
  String get insCheckedIn => 'Bilan fait';

  @override
  String get insNoCheckIn => 'Pas de bilan';

  @override
  String insDaysOfTotal(int count, int total) {
    return '$count jours sur $total';
  }

  @override
  String insCountOfTotal(int count, int total) {
    return '$count sur $total';
  }

  @override
  String insHoursMinutes(int hours, String minutes) {
    return '$hours h $minutes';
  }

  @override
  String get insYouAddedNote => 'Vous avez ajouté une note.';

  @override
  String get insUsualForming =>
      'Votre zone habituelle est encore en cours de calcul.';

  @override
  String insUsualClose(String value) {
    return 'Proche de votre habitude ($value).';
  }

  @override
  String insUsualLower(String value) {
    return 'Un peu en dessous de votre habitude ($value).';
  }

  @override
  String insUsualHigher(String value) {
    return 'Un peu au-dessus de votre habitude ($value).';
  }

  @override
  String insChartNoEntries(String metric, String range) {
    return '$metric : aucune saisie $range.';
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
    return '$metric, $range. Minimum $low le $lowDay, maximum $high le $highDay. $baseline';
  }

  @override
  String insChartEvent(String day, String note) {
    return '$day, $note';
  }

  @override
  String insChartWithMarkers(String summary, String markers) {
    return '$summary Jours marqués : $markers';
  }

  @override
  String get insSeeTrend => 'Voir la tendance';

  @override
  String get insFindProfessional => 'Trouver un·e professionnel·le';

  @override
  String get insSignInToContinue => 'Connectez-vous pour continuer';

  @override
  String get insStateReady => 'Vue d’ensemble avec données';

  @override
  String get insStateLoading => 'Chargement';

  @override
  String get insStateEmpty => 'Vide · pas encore de bilan';

  @override
  String get insStateInsufficient =>
      'Référence en construction · moins de 3 bilans';

  @override
  String get insStateConsent => 'Consentement aux tendances requis';

  @override
  String get insStateUpgrade => 'Nécessite Mettafy Pro · vue sur 3 mois';

  @override
  String get insStateError => 'Erreur';

  @override
  String get insSectionMoodStress => 'Humeur et stress';

  @override
  String get insSectionMoodStressDesc =>
      'Moyennes et nombre de jours où vous avez ajouté une note (jamais la note elle-même)';

  @override
  String get insSectionSleep => 'Sommeil';

  @override
  String get insSectionSleepDesc =>
      'Heures moyennes et nuits en dessous de votre habitude';

  @override
  String get insSectionPractice => 'Pratique et routine';

  @override
  String get insSectionPracticeDesc => 'Séances et minutes';

  @override
  String get insSectionCheckins => 'Régularité des bilans';

  @override
  String get insSectionCheckinsDesc =>
      'Nombre de jours où vous avez fait votre bilan';

  @override
  String get insSectionNotes => 'Vos notes de bilan';

  @override
  String get insSectionNotesDesc =>
      'Désactivé par défaut. Les notes restent privées, sauf si vous les incluez';

  @override
  String get insSectionScreenings => 'Résultats de dépistage';

  @override
  String get insSectionScreeningsDesc =>
      'Derniers résultats uniquement. Un résultat de dépistage, pas un diagnostic';

  @override
  String insChartCompared(String summary, String metric, String reading) {
    return '$summary Comparé avec $metric : $reading';
  }

  @override
  String get insLegendUsualRange => 'Votre zone habituelle';

  @override
  String get insLegendNoted => 'Quelque chose que vous avez noté';

  @override
  String get insTableUsualForming => 'Habitude en cours de calcul';

  @override
  String get insTableNearUsual => 'Proche de votre habitude';

  @override
  String get insTableAboveUsual => 'Au-dessus de votre habitude';

  @override
  String get insTableBelowUsual => 'En dessous de votre habitude';

  @override
  String get insTableDay => 'Jour';

  @override
  String get insTableDate => 'Date';

  @override
  String get insTableCompared => 'Par rapport à l’habitude';

  @override
  String get insTableNoEntry => 'Aucune saisie';

  @override
  String get insTableNotEstimated => 'Non estimé';

  @override
  String get insTimeRange => 'Période';

  @override
  String get insCaptionWeek => 'Cette semaine';

  @override
  String get insCaptionMonth => '4 dernières semaines';

  @override
  String get insCaptionQuarter => '3 derniers mois';

  @override
  String insOpenTrend(String metric) {
    return '$metric, ouvrir la tendance détaillée';
  }

  @override
  String insCheckinsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bilans',
      one: '$count bilan',
    );
    return '$_temp0';
  }

  @override
  String insTwoSentences(String first, String second) {
    return '$first $second';
  }

  @override
  String get insOutOfFive => 'sur 5';

  @override
  String insUsualFormingProgress(String progress) {
    return 'Zone habituelle en cours de calcul · $progress';
  }

  @override
  String get insHeatLess => 'Moins';

  @override
  String get insHeatMoreMinutes => 'Plus de minutes';

  @override
  String insPracticeHeatSemantics(int days, int total) {
    return 'Pratique sur $days des $total derniers jours';
  }

  @override
  String get insCheckinConsistency => 'Régularité des bilans';

  @override
  String insCheckinHeatSemantics(int days, int total) {
    return 'Bilan fait $days des $total derniers jours';
  }

  @override
  String get insMissedDaysNote =>
      'Les jours manqués, ce n’est pas grave. Les tendances utilisent ce qui est là et ne comblent jamais les trous avec des estimations.';

  @override
  String get insPersonalGoals => 'Objectifs personnels';

  @override
  String insGoalSemantics(String title, String caption) {
    return '$title : $caption';
  }

  @override
  String get insHowWorkedOut => 'Comment c’est calculé';

  @override
  String get insHideHowWorkedOut => 'Masquer le calcul';

  @override
  String get insFactUsed => 'Données utilisées';

  @override
  String get insFactWhen => 'Quand';

  @override
  String get insFactMayMean => 'Ce que cela peut vouloir dire';

  @override
  String get insFactCannotTell => 'Ce que cela ne peut pas vous dire';

  @override
  String get insNotNow => 'Pas maintenant';

  @override
  String get insReviewPromptNote =>
      'Une suggestion, pas un diagnostic. Rien n’est partagé sauf si vous le choisissez.';

  @override
  String get insInsufficientTitle => 'Presque assez pour une tendance';

  @override
  String insCheckinsSoFar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bilans',
      one: '$count bilan',
      two: 'Deux bilans',
      zero: 'Aucun bilan',
    );
    return '$_temp0';
  }

  @override
  String insMoreToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Encore $count',
      one: 'Encore $count',
    );
    return '$_temp0';
  }

  @override
  String insInsufficientBody(String soFar, String more) {
    return '$soFar pour l’instant. $more et nous pourrons tracer votre première courbe sans rien deviner.';
  }

  @override
  String get insCheckInNow => 'Faire mon bilan';

  @override
  String get insInsufficientNote =>
      'Nous ne comblons jamais les trous avec des estimations.';

  @override
  String get insConsentTitle => 'Activer les tendances';

  @override
  String get insConsentBody =>
      'Les tendances comparent vos bilans et votre pratique à vos habitudes, et font ressortir des schémas. Rien n’est partagé avec qui que ce soit.';

  @override
  String get insConsentCta => 'Activer les tendances';

  @override
  String get insConsentNote =>
      'Vous pouvez les désactiver à tout moment dans les paramètres de confidentialité.';

  @override
  String get insErrorTitle => 'Impossible de charger vos tendances';

  @override
  String get insErrorBody =>
      'Le problème vient de notre côté ou de la connexion. Vos données sont en sécurité.';

  @override
  String get insTryAgain => 'Réessayer';

  @override
  String get insErrorNote =>
      'Toujours pas ? Les bilans que vous faites maintenant seront ajoutés dès notre retour.';

  @override
  String get insEmptyTitle => 'Vos tendances commencent ici';

  @override
  String get insEmptyBody =>
      'Faites quelques bilans et cette page se remplira de vos propres schémas : humeur, sommeil et pratique.';

  @override
  String get insEmptyCta => 'Faire un premier bilan';

  @override
  String get insEmptyNote => 'Cela prend environ dix secondes.';

  @override
  String insCheckinsDone(int done, int total) {
    return '$done bilans sur $total faits';
  }

  @override
  String get insLoading => 'Chargement de vos tendances';

  @override
  String get insStatePickerTitle => 'Aperçu de l’état des tendances';

  @override
  String insMetricAndMetric(String first, String second) {
    return '$first et $second';
  }

  @override
  String insEventLine(String day, String note) {
    return '$day : $note';
  }

  @override
  String get insCompareWith => 'Comparer avec';

  @override
  String get insUsualFormingTitle =>
      'Votre zone habituelle est encore en cours de calcul';

  @override
  String insUsualFormingBody(String metric) {
    return 'Nous l’établissons à partir de 14 jours de notes ($metric). D’ici là, la courbe montre uniquement ce que vous avez saisi, sans aucune comparaison.';
  }

  @override
  String insUsualRangeProgress(String progress) {
    return 'Zone habituelle : $progress';
  }

  @override
  String insDaysAWeek(String count) {
    return '$count jours par semaine';
  }

  @override
  String insPerWeek(String value) {
    return '$value par semaine';
  }

  @override
  String get insComparedWithUsual => 'Par rapport à votre habitude';

  @override
  String get insYourUsual => 'Votre habitude';

  @override
  String get insUsualExplained =>
      'Votre habitude correspond au milieu de vos propres saisies sur les quatre semaines précédant celle-ci.';

  @override
  String get insExplainShows => 'Ce que cela montre';

  @override
  String get insExplainNotShow => 'Ce que cela ne montre pas';

  @override
  String get insExplainNext => 'Ce que vous pourriez faire ensuite';

  @override
  String get insThingsNoted => 'Ce que vous avez noté';

  @override
  String get insNothingNoted =>
      'Rien de noté sur cette période. Les jours où vous ajoutez une note à un bilan sont marqués ici et sur le graphique ; la note elle-même reste privée.';

  @override
  String get insKeepItGoing => 'Continuez sur cette lancée';

  @override
  String get insRelatedActivities => 'Activités associées';

  @override
  String insActivityMeta(int minutes, String category) {
    return '$minutes min · $category';
  }

  @override
  String get insShareView => 'Partager cette vue avec un·e professionnel·le';

  @override
  String get insReportWeekly => 'Rapport hebdomadaire';

  @override
  String get insReportMonthly => 'Rapport mensuel';

  @override
  String get insReportQuarterly => 'Résumé sur trois mois';

  @override
  String get insExportCopied =>
      'Résumé copié. L’export PDF n’est pas encore prêt dans cette version.';

  @override
  String get insQuarterlyUpgradeTitle =>
      'Le rapport trimestriel est inclus dans Mettafy Pro';

  @override
  String get insUseMonthlyReport => 'Utiliser le rapport mensuel';

  @override
  String get insReportLoadFailed => 'Impossible de charger votre rapport';

  @override
  String get insCheckConnection => 'Vérifiez votre connexion et réessayez.';

  @override
  String get insReportLoading => 'Chargement de votre rapport';

  @override
  String get insStatCheckins => 'Bilans';

  @override
  String get insStatPractice => 'Pratique';

  @override
  String get insStatAvgSleep => 'Sommeil moy.';

  @override
  String get insWentWell => 'Ce qui s’est bien passé';

  @override
  String get insWorthNoticing => 'À remarquer';

  @override
  String get insSuggestionNextWeek => 'SUGGESTION POUR LA SEMAINE PROCHAINE';

  @override
  String get insSuggestion => 'SUGGESTION';

  @override
  String get insUpdateRoutine => 'Mettre à jour ma routine';

  @override
  String get insTryIt => 'Essayer';

  @override
  String get insReportFootnote =>
      'Établi à partir de vos propres bilans et activités. Pas une évaluation clinique. Les rapports hebdomadaires, mensuels et sur trois mois suivent le même format.';

  @override
  String get insShareWithPro => 'Partager avec un·e professionnel·le';

  @override
  String get insShareIntro =>
      'Choisissez ce qui est inclus. Rien n’est envoyé tant que vous n’avez pas donné votre accord ci-dessous, et vous pourrez retirer l’accès plus tard.';

  @override
  String insSharedWith(String name) {
    return 'Partagé avec $name';
  }

  @override
  String get insSharedWithGeneric => 'Partagé avec votre professionnel·le';

  @override
  String insSharedBody(int count, String period) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Cette personne voit uniquement les $count sections que vous avez choisies, pour la période du $period.',
      one:
          'Cette personne voit uniquement la section que vous avez choisie, pour la période du $period.',
    );
    return '$_temp0';
  }

  @override
  String get insWithdraw => 'Retirer l’accès';

  @override
  String get insWithdrawn => 'Accès retiré. Le résumé n’est plus partagé.';

  @override
  String get insWhatToInclude => 'Contenu à inclure';

  @override
  String get insSendTo => 'Envoyer à';

  @override
  String insCareTeamMember(String kind) {
    return '$kind · votre équipe de soins';
  }

  @override
  String get insNobodyDownload => 'Personne, je vais le télécharger';

  @override
  String get insKeepCopy => 'Garder une copie pour vous';

  @override
  String get insPreviewWhatTheySee =>
      'Voir l’aperçu de ce que la personne verra';

  @override
  String get insPreview => 'Aperçu';

  @override
  String get insChooseOneSection =>
      'Choisissez au moins une section pour continuer.';

  @override
  String get insShareSummary => 'Partager le résumé';

  @override
  String get insExportPdf => 'Exporter en PDF';

  @override
  String insConsentAgree(String name) {
    return 'J’accepte de partager ce résumé avec $name.';
  }

  @override
  String get insConsentDetail =>
      'Cette personne verra uniquement les sections ci-dessus. Je peux retirer l’accès à tout moment dans les paramètres de confidentialité.';

  @override
  String insConsentSemantics(String agree, String state) {
    return '$agree $state';
  }

  @override
  String get insChecked => 'Coché';

  @override
  String get insNotChecked => 'Non coché';

  @override
  String get insPreviewNotes =>
      'Vos notes de bilan de cette période, en intégralité.';

  @override
  String get insPreviewScreenings =>
      'Vos derniers résultats de dépistage. Un résultat de dépistage, pas un diagnostic.';

  @override
  String insPreviewHeader(String name, String title) {
    return '$name · $title';
  }

  @override
  String insPreviewFootnote(String name) {
    return 'Données déclarées par $name et partagées avec son consentement. Pas une évaluation clinique.';
  }

  @override
  String insNotIncluded(String sections) {
    return 'Non inclus : $sections.';
  }

  @override
  String get insNotIncludedNothing =>
      'Non inclus : rien n’a été laissé de côté.';

  @override
  String get insTitle => 'Tendances';

  @override
  String get insWhatWeNoticed => 'Ce que nous avons remarqué';

  @override
  String get insOverviewFootnote =>
      'Établi à partir de vos propres bilans et activités. Pas une évaluation clinique.';

  @override
  String get insViewAsChart => 'Afficher en graphique';

  @override
  String get insViewAsTable => 'Afficher en tableau';

  @override
  String get insDownloadPdf => 'Télécharger en PDF';

  @override
  String get insWebSubtitle =>
      'Vos propres schémas, comparés à vos habitudes. Établis à partir de vos bilans et activités.';

  @override
  String get insPreviewStates => 'Aperçu des états des tendances';

  @override
  String get insStatCheckinDays => 'Jours de bilan';

  @override
  String get insStatAverageSleep => 'Sommeil moyen';

  @override
  String get insStatAverageMood => 'Humeur moyenne, sur 5';

  @override
  String insDetailSubtitle(String source, String period) {
    return '$source. $period.';
  }

  @override
  String insReportSubtitle(String period) {
    return '$period. Gardez-le pour vous ou partagez-le avec une personne de votre équipe de soins.';
  }

  @override
  String get insDownloadPdfShort => 'Télécharger le PDF';

  @override
  String get onbTagline => 'Retrouvez votre équilibre, un jour à la fois';

  @override
  String get onbSplashOpening => 'Ouverture de Mettafy';

  @override
  String onbStepOf(int step, int total) {
    return 'Étape $step sur $total';
  }

  @override
  String get onbBack => 'Retour';

  @override
  String get onbSkip => 'Passer';

  @override
  String get onbContinue => 'Continuer';

  @override
  String get onbOptional => 'Facultatif';

  @override
  String get onbDone => 'Terminé';

  @override
  String get onbWelcomeOrbLabel => 'Le compagnon Mettafy';

  @override
  String get onbWelcomeBody =>
      'Un compagnon pour votre esprit : faites le point, pratiquez, et contactez un·e professionnel·le quand vous le souhaitez.';

  @override
  String get onbCreateAccount => 'Créer votre compte';

  @override
  String get onbHaveAccount => 'J’ai déjà un compte';

  @override
  String get onbWelcomeAdultsNote =>
      'Pour les adultes de 18 ans et plus. Mettafy accompagne votre bien-être et ne remplace pas un suivi professionnel.';

  @override
  String get onbProSignInLink => 'Connexion professionnelle';

  @override
  String get onbAdminSignInLink => 'Connexion admin';

  @override
  String get onbWelcomeStoryTitle =>
      'Un compagnon intelligent pour le bien-être mental au quotidien';

  @override
  String get onbWelcomeStoryBody =>
      'Dépistage, pratique quotidienne et accompagnement humain, dans un seul espace apaisant. Sur votre téléphone, tablette ou ordinateur.';

  @override
  String get onbStoryTitle =>
      'Quelques questions, pour que l’appli vous ressemble';

  @override
  String get onbStoryBody =>
      'Environ cinq minutes. Passez tout ce à quoi vous préférez ne pas répondre, et reprenez plus tard sur votre téléphone.';

  @override
  String get onbStoryPointPrivate => 'Vos réponses restent privées';

  @override
  String get onbStoryPointScreening =>
      'Le dépistage vous accompagne. Il ne pose jamais de diagnostic';

  @override
  String get onbStoryPointDevices =>
      'Commencez ici, terminez sur n’importe quel appareil';

  @override
  String get onbStoryPointTwoStep =>
      'Validation en deux étapes à chaque connexion';

  @override
  String get onbAccountEye => 'Compte';

  @override
  String get onbAccountTitle => 'Créer votre compte';

  @override
  String get onbAccountBody =>
      'Votre e-mail vous sert à vous connecter et à récupérer votre compte. Personne d’autre ne le voit.';

  @override
  String get onbAccountCta => 'Créer le compte';

  @override
  String get onbAccountErrorTitle => 'Impossible de créer votre compte';

  @override
  String get onbFirstNameLabel => 'Prénom';

  @override
  String get onbFirstNameHint => 'Comment devons-nous vous appeler ?';

  @override
  String get onbEmailLabel => 'Adresse e-mail';

  @override
  String get onbEmailHint => 'vous@exemple.com';

  @override
  String get onbPasswordLabel => 'Mot de passe';

  @override
  String get onbPasswordHint => 'Choisissez un mot de passe';

  @override
  String get onbPasswordHelper =>
      'Au moins 12 caractères. Une courte phrase fonctionne bien.';

  @override
  String get onbNameError => 'Dites-nous comment vous appeler';

  @override
  String get onbEmailRequired => 'Saisissez votre adresse e-mail';

  @override
  String get onbEmailInvalid =>
      'Vérifiez l’adresse e-mail. Elle doit ressembler à vous@exemple.com';

  @override
  String get onbPasswordError =>
      'Utilisez au moins 12 caractères. Une courte phrase fonctionne bien.';

  @override
  String get onbLoginEye => 'Connexion';

  @override
  String get onbLoginTitle => 'Bon retour parmi nous';

  @override
  String get onbLoginBody => 'Reprenez là où vous en étiez.';

  @override
  String get onbLoginCta => 'Se connecter';

  @override
  String get onbLoginForgot => 'Mot de passe oublié ?';

  @override
  String get onbSignInStoryBody =>
      'Reprenez là où vous en étiez : votre routine, vos bilans et tout ce que vous avez enregistré.';

  @override
  String get onbSignInEmailInvalid => 'Vérifiez l’adresse e-mail';

  @override
  String get onbPasswordRequired => 'Saisissez votre mot de passe';

  @override
  String get onbRecoveryCodeError =>
      'Saisissez le code de récupération complet';

  @override
  String get onbCodeError =>
      'Saisissez les 6 chiffres de votre appli d’authentification';

  @override
  String get onbForgotToast =>
      'Si un compte existe pour cet e-mail, un lien de réinitialisation est en route.';

  @override
  String get onbProStoryTitle =>
      'Vos client·es, avec seulement ce qu’ils et elles ont choisi de partager';

  @override
  String get onbProStoryBody =>
      'Connectez-vous à votre espace Mettafy pour voir les rendez-vous, les dépistages partagés et les plans de soins.';

  @override
  String get onbProStoryPointClients =>
      'Les client·es décident de ce que vous pouvez voir';

  @override
  String get onbProStoryPointRecorded => 'Chaque accès est enregistré';

  @override
  String get onbAdminStoryTitle => 'Gérer Mettafy en toute sécurité';

  @override
  String get onbAdminStoryBody =>
      'Contenus, outils, personnes et règles. Les admins ne voient jamais le texte des notes ni des conversations.';

  @override
  String get onbAdminStoryPointRoles =>
      'Accès selon le rôle, appliqué sur le serveur';

  @override
  String get onbAdminStoryPointAudit =>
      'Chaque action est consignée dans le journal d’audit';

  @override
  String get onbProSignInEye => 'Espace professionnel';

  @override
  String get onbProSignInTitle => 'Connectez-vous à votre espace';

  @override
  String get onbProSignInBody =>
      'Utilisez votre compte professionnel vérifié. Une seconde étape suit pour protéger vos client·es.';

  @override
  String get onbAdminSignInEye => 'Administration';

  @override
  String get onbAdminSignInTitle =>
      'Connectez-vous à la console d’administration';

  @override
  String get onbAdminSignInBody =>
      'Utilisez votre compte administrateur. Une seconde étape suit à chaque connexion.';

  @override
  String get onbSignInErrorTitle => 'Ça n’a pas fonctionné';

  @override
  String get onbWorkEmailLabel => 'E-mail professionnel';

  @override
  String get onbSignInPasswordHint => 'Votre mot de passe';

  @override
  String get onbNewToMettafy => 'Nouveau sur Mettafy ?';

  @override
  String get onbCreateAnAccount => 'Créer un compte';

  @override
  String get onbWorkspaceAccountsNote =>
      'Les comptes d’espace professionnel sont créés par Mettafy après vérification. Si vous avez besoin d’un accès, demandez à l’administrateur de votre organisation.';

  @override
  String get onbTwoStepTitle => 'Validation en deux étapes';

  @override
  String get onbVerifyAndSignIn => 'Valider et se connecter';

  @override
  String get onbUseAuthenticator =>
      'Utiliser plutôt mon appli d’authentification';

  @override
  String get onbUseRecoveryCode => 'Utiliser plutôt un code de récupération';

  @override
  String get onbSecondStepEye => 'Seconde étape';

  @override
  String get onbRecoveryTitle => 'Saisissez un code de récupération';

  @override
  String get onbCodeTitle => 'Saisissez le code de votre appli';

  @override
  String get onbRecoveryBody =>
      'Utilisez l’un des codes de récupération enregistrés lors de la configuration de la validation. Chaque code ne fonctionne qu’une fois.';

  @override
  String get onbCodeBody =>
      'Ouvrez votre appli d’authentification et saisissez le code à 6 chiffres affiché pour Mettafy.';

  @override
  String get onbRecoveryCodeLabel => 'Code de récupération';

  @override
  String get onbCodeLabel => 'Code à 6 chiffres';

  @override
  String get onbAdminTwoStepNote =>
      'Les comptes admin utilisent toujours la validation en deux étapes. Toute connexion depuis un nouvel appareil est consignée dans le journal d’audit.';

  @override
  String get onbProTwoStepNote =>
      'Les comptes professionnels utilisent toujours la validation en deux étapes, car ils donnent accès à des informations partagées par d’autres personnes.';

  @override
  String get onbAgeEye => 'Éligibilité';

  @override
  String get onbAgeTitle => 'Avez-vous 18 ans ou plus ?';

  @override
  String get onbAgeBody =>
      'Mettafy est conçu pour les adultes. Nous posons la question une seule fois et ne gardons que votre réponse.';

  @override
  String get onbAgeYes => 'Oui, j’ai 18 ans ou plus';

  @override
  String get onbAgeNo => 'Non, j’ai moins de 18 ans';

  @override
  String get onbUnderageTitle => 'Mettafy est conçu pour les adultes';

  @override
  String get onbUnderageBody =>
      'Merci de nous l’avoir dit. Mettafy est conçu pour les personnes de 18 ans et plus, nous ne pouvons donc pas vous créer de compte. Nous n’avons pas gardé les informations que vous avez saisies.';

  @override
  String get onbUnderageSupportTitle => 'Quelqu’un à qui parler, à tout moment';

  @override
  String get onbUnderageSupportBody =>
      'Si c’est lourd en ce moment, un soutien gratuit et confidentiel est disponible tout de suite.';

  @override
  String get onbGetHelp => 'Obtenir de l’aide';

  @override
  String get onbUnderageBackToStart => 'Revenir au début';

  @override
  String get onbUnderageWrongAnswer => 'Je me suis trompé·e de réponse';

  @override
  String get onbLanguageEye => 'Langue';

  @override
  String get onbLanguageTitle =>
      'Quelle langue vous semble la plus naturelle ?';

  @override
  String get onbLanguageBody =>
      'Vous pouvez la changer à tout moment dans les Paramètres.';

  @override
  String get onbAccessTitle => 'Confort et accessibilité';

  @override
  String get onbAccessBody =>
      'Réglez-les maintenant ou à tout moment dans les Paramètres.';

  @override
  String get onbAccessLargerText => 'Texte plus grand';

  @override
  String get onbAccessLargerTextBody =>
      'Des caractères plus grands dans toute l’appli';

  @override
  String get onbAccessReduceMotion => 'Réduire les animations';

  @override
  String get onbAccessReduceMotionBody =>
      'Des écrans plus calmes avec moins d’animations';

  @override
  String get onbAccessCaptions => 'Sous-titres et transcriptions';

  @override
  String get onbAccessCaptionsBody =>
      'Affichés sur chaque séance audio et vidéo';

  @override
  String get onbIntroEye => 'Comment ça marche';

  @override
  String get onbIntroTitle => 'Ce que Mettafy peut faire avec vous';

  @override
  String get onbIntroBody =>
      'Quatre types de soutien, à utiliser ensemble ou un par un.';

  @override
  String get onbIntroUnderstandTitle => 'Comprendre où vous en êtes';

  @override
  String get onbIntroUnderstandBody =>
      'De courts questionnaires de bien-être qui vous donnent un aperçu, jamais un diagnostic.';

  @override
  String get onbIntroPractiseTitle => 'Pratiquer un peu chaque jour';

  @override
  String get onbIntroPractiseBody =>
      'Yoga, respiration, méditation et aide au sommeil, adaptés à votre journée.';

  @override
  String get onbIntroThinkTitle => 'Réfléchir à voix haute';

  @override
  String get onbIntroThinkBody =>
      'Un compagnon IA pour en parler à toute heure.';

  @override
  String get onbIntroPersonTitle => 'Contacter une personne';

  @override
  String get onbIntroPersonBody =>
      'Psychiatres, psychologues et conseiller·ères quand vous voulez un accompagnement humain.';

  @override
  String get onbGoalsEye => 'Vos objectifs';

  @override
  String get onbGoalsTitle => 'De quoi aimeriez-vous davantage ?';

  @override
  String get onbGoalsBody =>
      'Choisissez-en autant que vous voulez. Cela façonne votre première routine.';

  @override
  String get onbGoalSleep => 'Mieux dormir';

  @override
  String get onbGoalCalm => 'Être plus serein·e';

  @override
  String get onbGoalStress => 'Gérer le stress';

  @override
  String get onbGoalMood => 'Retrouver le moral';

  @override
  String get onbGoalFocus => 'Mieux me concentrer';

  @override
  String get onbGoalHabit => 'Prendre une habitude quotidienne';

  @override
  String get onbConcernsEye => 'En ce moment';

  @override
  String get onbConcernsTitle => 'Quelque chose vous pèse ces derniers temps ?';

  @override
  String get onbConcernsBody => 'Facultatif. Choisissez ce qui s’applique.';

  @override
  String get onbConcernsWhy =>
      'Pourquoi nous demandons : ces réponses servent uniquement à adapter les suggestions. Ce n’est pas un diagnostic, et elles ne sont jamais partagées sauf si vous le choisissez.';

  @override
  String get onbConcernWindingDown => 'Du mal à décompresser';

  @override
  String get onbConcernWorry => 'Des inquiétudes difficiles à mettre de côté';

  @override
  String get onbConcernLowEnergy => 'Peu d’énergie ou moral en baisse';

  @override
  String get onbConcernLonely => 'Un sentiment de solitude';

  @override
  String get onbConcernPressure => 'Pression au travail ou dans les études';

  @override
  String get onbDayEye => 'Votre journée';

  @override
  String get onbDayTitle => 'À quoi ressemble une journée type ?';

  @override
  String get onbDayBody =>
      'Pour que les suggestions arrivent aux moments qui vous conviennent.';

  @override
  String get onbDayDesk => 'Surtout assis·e à un bureau';

  @override
  String get onbDayOnFeet => 'Debout la plupart de la journée';

  @override
  String get onbDayShifts => 'Travail posté ou horaires irréguliers';

  @override
  String get onbDayCaring => 'Je m’occupe de proches à la maison';

  @override
  String get onbDayStudying => 'Études';

  @override
  String get onbSleepEye => 'Sommeil';

  @override
  String get onbSleepTitle => 'Comment avez-vous dormi ce mois-ci ?';

  @override
  String get onbSleepBody =>
      'Choisissez la réponse qui vous ressemble le plus.';

  @override
  String get onbSleepWhy =>
      'Vos réponses sur le sommeil nous aident à programmer votre moment pour décompresser. Vous pouvez passer cette étape et la compléter plus tard.';

  @override
  String get onbSleepEasily => 'Je m’endors facilement';

  @override
  String get onbSleepSlow => 'Je mets du temps à m’endormir';

  @override
  String get onbSleepWakeNight => 'Je me réveille pendant la nuit';

  @override
  String get onbSleepWakeEarly => 'Je me réveille trop tôt';

  @override
  String get onbSleepVaries => 'Ça varie beaucoup';

  @override
  String get onbExperienceEye => 'Expérience';

  @override
  String get onbExperienceTitle =>
      'Avez-vous déjà essayé le yoga ou la méditation ?';

  @override
  String get onbExperienceBody =>
      'Il n’y a pas de bon niveau. Nous partons de là où vous en êtes.';

  @override
  String get onbExperienceNew => 'Débutant·e dans les deux';

  @override
  String get onbExperienceYoga => 'Un peu de yoga';

  @override
  String get onbExperienceMeditation => 'Un peu de méditation';

  @override
  String get onbExperienceRegular => 'Je pratique régulièrement';

  @override
  String get onbExperienceChair =>
      'Je préfère pratiquer assis·e ou sur une chaise';

  @override
  String get onbExperienceChairNote =>
      'Nous proposerons d’abord des options sur chaise';

  @override
  String get onbPrefsEye => 'Préférences';

  @override
  String get onbPrefsTitle => 'Qu’est-ce qui vous plairait ?';

  @override
  String get onbPrefsBody =>
      'Choisissez-en quelques-unes pour commencer. Votre routine s’appuiera dessus.';

  @override
  String get onbPrefBreathing => 'Exercices de respiration';

  @override
  String get onbPrefMeditation => 'Méditation guidée';

  @override
  String get onbPrefYoga => 'Yoga doux';

  @override
  String get onbPrefSleepAudio => 'Audios pour dormir';

  @override
  String get onbPrefJournalling => 'Pistes d’écriture';

  @override
  String get onbPrefWalks => 'Petites marches';

  @override
  String get onbCheckEye => 'Questionnaire de bien-être';

  @override
  String get onbAssessTitle => 'Un court questionnaire pour commencer';

  @override
  String get onbAssessBody =>
      'Seize questions, environ cinq minutes. Il vous donne un premier aperçu et personnalise votre programme.';

  @override
  String get onbAssessCta => 'Commencer le questionnaire';

  @override
  String get onbAssessLater => 'Le faire plus tard';

  @override
  String get onbAssessScreeningTitle => 'Un dépistage, pas un diagnostic';

  @override
  String get onbAssessScreeningBody =>
      'Seul·e un·e professionnel·le qualifié·e peut poser un diagnostic.';

  @override
  String get onbAssessPauseTitle => 'Faites une pause quand vous voulez';

  @override
  String get onbAssessPauseBody =>
      'Vos réponses sont enregistrées et vous pouvez revenir.';

  @override
  String get onbAssessPrivateTitle => 'Privé';

  @override
  String get onbAssessPrivateBody =>
      'Personne ne voit vos réponses, sauf si vous les partagez.';

  @override
  String get onbConsentEye => 'Consentement et confidentialité';

  @override
  String get onbConsentTitle => 'Vos données, vos choix';

  @override
  String get onbConsentBody =>
      'Les deux premiers sont nécessaires au fonctionnement du questionnaire. Le reste dépend de vous.';

  @override
  String get onbConsentCta => 'Accepter et continuer';

  @override
  String get onbConsentWhy =>
      'Vous pouvez modifier chacun de ces choix dans les Paramètres et supprimer vos données quand vous le souhaitez.';

  @override
  String get onbConsentProcess =>
      'Traiter mes réponses pour afficher mes résultats';

  @override
  String get onbConsentProcessNote =>
      'Nécessaire pour le questionnaire de bien-être';

  @override
  String get onbConsentPersonalise =>
      'Utiliser mes réponses pour personnaliser les suggestions';

  @override
  String get onbConsentPersonaliseNote => 'Nécessaire pour la personnalisation';

  @override
  String get onbConsentCompanion =>
      'Autoriser le compagnon IA à tenir compte de mes résultats';

  @override
  String get onbConsentResearch =>
      'Aider à améliorer Mettafy avec des données anonymisées';

  @override
  String get onbConsentNeeded =>
      'Le questionnaire de bien-être nécessite les deux premiers. Vous pouvez quand même continuer sans le questionnaire.';

  @override
  String get onbContinueWithoutCheck => 'Continuer sans le questionnaire';

  @override
  String get onbMediaConsentTitle => 'Bilans vocaux et vidéo';

  @override
  String get onbMediaConsentNote => 'Facultatif · demandé séparément';

  @override
  String get onbMediaConsentBody =>
      'Vous permet d’essayer plus tard de courts enregistrements guidés. Rien n’est enregistré tant que vous n’en commencez pas un, l’absence d’enregistrement ne bloque jamais rien, et vous pouvez retirer ce consentement à tout moment dans les Paramètres.';

  @override
  String onbQuestionOf(int number, int total) {
    return 'Question $number sur $total';
  }

  @override
  String get onbNextQuestion => 'Question suivante';

  @override
  String get onbPauseCheck => 'Faire une pause et terminer plus tard';

  @override
  String get onbSkipQuestion => 'Passer cette question';

  @override
  String get onbFinishCheck => 'Terminer le questionnaire';

  @override
  String get onbCheckPausedToast =>
      'Vos réponses sont enregistrées. Reprenez le questionnaire quand vous voulez depuis Évaluer.';

  @override
  String get onbAnalysingTitle => 'Analyse de vos réponses';

  @override
  String get onbAnalysingBody =>
      'Cela prend quelques secondes. Rien ne quitte votre compte.';

  @override
  String get onbAnalysingCta => 'Voir mon point de départ';

  @override
  String get onbAnalysingReadyLabel => 'Votre point de départ est prêt';

  @override
  String get onbAnalysingWorking => 'En cours';

  @override
  String get onbAnalysingReady => 'Prêt';

  @override
  String get onbProfileEye => 'Votre profil de bien-être';

  @override
  String get onbProfileTitle => 'Votre point de départ';

  @override
  String get onbProfileBody =>
      'D’après ce que vous nous avez dit aujourd’hui. Ceci est un dépistage, pas un diagnostic.';

  @override
  String get onbProfileUnavailable =>
      'Nous n’avons pas pu calculer le résultat de votre questionnaire pour l’instant. Vous pouvez le faire quand vous voulez depuis Évaluer.';

  @override
  String get onbRecsEye => 'Recommandé pour vous';

  @override
  String get onbRecsTitle => 'Par où nous vous suggérons de commencer';

  @override
  String get onbRecsBody =>
      'Votre plan quotidien part de ce que vous nous avez dit. Chaque suggestion y indique pourquoi elle est là.';

  @override
  String get onbRecsGoalBody =>
      'Vous l’avez choisi. Votre plan quotidien en tient compte.';

  @override
  String get onbRecsNoGoals =>
      'Vous n’avez choisi aucun objectif : votre plan commence donc par un mélange en douceur. Chaque suggestion indique quand même pourquoi elle est là.';

  @override
  String get onbRoutineEye => 'Votre première routine';

  @override
  String onbRoutineTitle(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Une journée qui tient en $minutes minutes',
      one: 'Une journée qui tient en $minutes minute',
    );
    return '$_temp0';
  }

  @override
  String get onbRoutineLighter => 'Une journée plus légère, pour l’instant';

  @override
  String get onbRoutineBody =>
      'Remplacez ou passez ce que vous voulez, n’importe quel jour. Un programme plus léger est toujours à portée de main.';

  @override
  String onbRoutineSlotBody(int minutes) {
    return 'Environ $minutes min';
  }

  @override
  String get onbRoutineCta => 'Ça me va';

  @override
  String get onbRoutineEdit => 'Modifier la routine';

  @override
  String get onbRoutineEmpty =>
      'Rien de prévu pour l’instant. Ajoutez une petite chose quand vous voulez depuis Mon bien-être.';

  @override
  String get onbEditRoutineTitle => 'Modifier votre première routine';

  @override
  String get onbEditRoutineBody =>
      'Gardez ce qui vous aide. Vous pourrez remplacer ou passer n’importe quoi plus tard, n’importe quel jour.';

  @override
  String get onbDoneEye => 'C’est prêt';

  @override
  String get onbDoneTitleShort => 'Vous êtes prêt·e';

  @override
  String onbDoneTitle(String name) {
    return 'Vous êtes prêt·e, $name';
  }

  @override
  String get onbDoneBody =>
      'Votre routine commence aujourd’hui, et le compagnon est là dès que vous voulez parler.';

  @override
  String get onbGoHome => 'Aller à l’accueil';

  @override
  String get onbChapterAccount => 'Compte';

  @override
  String get onbChapterAboutYou => 'À propos de vous';

  @override
  String get onbChapterCheck => 'Bilan';

  @override
  String get onbChapterPlan => 'Votre plan';

  @override
  String get setupCardTitle => 'Faites de Mettafy le vôtre';

  @override
  String get setupCardBody =>
      'Trois courtes parties pour des suggestions qui vous ressemblent. Dans l\'ordre que vous voulez, quand cela vous convient.';

  @override
  String get setupAboutTime => 'Environ 2 minutes';

  @override
  String get setupCheckTime => 'Environ 5 minutes';

  @override
  String get setupRoutineTime => 'Environ 1 minute';

  @override
  String setupProgress(int done, int total) {
    return '$done sur $total terminées';
  }

  @override
  String get setupNotNow => 'Pas maintenant';

  @override
  String get setupDoneTitle => 'Tout est prêt';

  @override
  String get setupDoneBody =>
      'Mettafy est maintenant adapté à ce que vous lui avez dit. Vous pouvez tout modifier dans les Réglages.';

  @override
  String get setupGotIt => 'Compris';

  @override
  String get setupSaved => 'Enregistré. Vos suggestions en tiennent compte.';

  @override
  String get profSlotMorning => 'Matin';

  @override
  String get profSlotMorningDetail => 'Étirements doux et un bilan';

  @override
  String get profSlotMidday => 'Midi';

  @override
  String get profSlotMiddayDetail => 'Une courte pause respiration';

  @override
  String get profSlotEvening => 'Soir';

  @override
  String get profSlotEveningDetail => 'Comment s’est passée la journée ?';

  @override
  String get profSlotWindDown => 'Détente';

  @override
  String get profSlotWindDownDetail => 'Scan corporel pour dormir';

  @override
  String get profTopicAppointments => 'Rappels de rendez-vous';

  @override
  String get profTopicAppointmentsDetail => 'La veille et 10 minutes avant';

  @override
  String get profTopicResults => 'Résultats prêts';

  @override
  String get profTopicResultsDetail =>
      'Quand un questionnaire ou un rapport est prêt à lire';

  @override
  String get profTopicInsights => 'Récap de la semaine';

  @override
  String get profTopicInsightsDetail =>
      'Le dimanche soir, un petit retour sur votre semaine';

  @override
  String get profTopicCompanion => 'Messages du compagnon';

  @override
  String get profTopicCompanionDetail =>
      'Un petit rappel de temps en temps pour reprendre une conversation';

  @override
  String get profConsentAccountTitle => 'Gérer mon compte';

  @override
  String get profConsentAccountBody =>
      'Conserver mon profil, mes bilans et mes résultats pour que Mettafy fonctionne pour moi.';

  @override
  String get profConsentPersonalisationTitle => 'Personnaliser les suggestions';

  @override
  String get profConsentPersonalisationBody =>
      'Utiliser mes réponses et mon activité pour adapter les routines, les suggestions et les tendances.';

  @override
  String get profConsentClinicalTitle =>
      'Partager avec mon/ma professionnel·le';

  @override
  String profConsentClinicalBody(String pro) {
    return 'Permettre à $pro de voir les résultats et résumés que je choisis, uniquement pour les consultations réservées.';
  }

  @override
  String get profConsentAiTitle => 'Traitement par l’IA';

  @override
  String get profConsentAiBody =>
      'Permettre au compagnon IA de lire mes résultats et mes bilans pour me répondre. Ce n’est pas un·e clinicien·ne.';

  @override
  String get profConsentAudioTitle => 'Enregistrement vocal';

  @override
  String get profConsentAudioBody =>
      'Enregistrer ma voix pour les bilans vocaux. Non conservé sauf si je le choisis, puis supprimé après 7 jours.';

  @override
  String get profConsentVideoTitle => 'Enregistrement vidéo';

  @override
  String get profConsentVideoBody =>
      'Enregistrer une vidéo pour un bilan. Utilisée uniquement pour cette séance, jamais analysée pour détecter des émotions.';

  @override
  String get profConsentRemindersTitle => 'Rappels';

  @override
  String get profConsentRemindersBody =>
      'M’envoyer de petits rappels pour ma routine et mes rendez-vous.';

  @override
  String get profConsentImprovementTitle => 'Aider à améliorer Mettafy';

  @override
  String get profConsentImprovementBody =>
      'Utiliser des données désidentifiées et agrégées pour la recherche et l’amélioration du produit. Jamais pour entraîner des modèles sur mes données cliniques ou mes enregistrements.';

  @override
  String get profYourProfessional => 'votre professionnel·le';

  @override
  String get profViaOnboarding => 'Inscription';

  @override
  String get profViaSettings => 'Paramètres';

  @override
  String get profViaVoiceCheckIn => 'Bilan vocal';

  @override
  String get profViaBooking => 'Réservation';

  @override
  String get profViaCompanion => 'Compagnon';

  @override
  String get profRetRecordings => 'Enregistrements vocaux et vidéo';

  @override
  String get profRetRecordingsKept =>
      'Non conservés sauf si vous le choisissez';

  @override
  String get profRetRecordingsDetail =>
      'Si vous gardez un enregistrement, il est supprimé après 7 jours.';

  @override
  String get profRetConversations => 'Conversations avec le compagnon';

  @override
  String get profRetConversationsKept => 'Jusqu’à ce que vous les supprimiez';

  @override
  String get profRetConversationsDetail =>
      'Supprimez-en une ou toutes à tout moment.';

  @override
  String get profRetCheckIns => 'Bilans et humeur';

  @override
  String get profRetWhileOpen => 'Tant que votre compte est ouvert';

  @override
  String get profRetDeletedWithAccount => 'Supprimés avec votre compte.';

  @override
  String get profRetScreening => 'Résultats de dépistage';

  @override
  String get profRetClinicalNotes => 'Notes cliniques';

  @override
  String get profRetClinicalNotesKept => 'Selon les exigences légales';

  @override
  String get profRetClinicalNotesDetail =>
      'Rédigées et conservées par votre professionnel·le selon les règles du dossier médical.';

  @override
  String get profSeeYou => 'Vous';

  @override
  String get profSeeYouSees => 'Tout ce qui se trouve dans votre compte.';

  @override
  String get profSeePro => 'Votre professionnel·le';

  @override
  String get profSeeProSees =>
      'Uniquement ce que vous partagez pour une consultation réservée. L’accès prend fin quand vous arrêtez le partage.';

  @override
  String get profSeeProNever =>
      'Vos conversations avec le compagnon, sauf si vous en partagez un résumé.';

  @override
  String get profSeeAi => 'Compagnon IA';

  @override
  String get profSeeAiSees =>
      'Vos résultats et vos bilans, tant que le traitement par l’IA est activé.';

  @override
  String get profSeeAiNever =>
      'Les notes cliniques. L\'IA peut lire un plan de soins partagé, mais jamais le modifier.';

  @override
  String get profSeeAdmins => 'Administrateurs de Mettafy';

  @override
  String get profSeeAdminsSees =>
      'Le statut du compte et les événements de sécurité, à des fins de gouvernance.';

  @override
  String get profSeeAdminsNever =>
      'Le contenu de toute note, de tout résultat ou de toute conversation.';

  @override
  String get profSeeOthers => 'Employeurs et autres';

  @override
  String get profSeeOthersSees => 'Rien vous concernant.';

  @override
  String get profSeeOthersNever => 'Aucune donnée individuelle, jamais.';

  @override
  String get profGrantNothing => 'Rien pour le moment';

  @override
  String get profGrantCatScreening => 'résultats de dépistage';

  @override
  String get profGrantCatTrends => 'tendances';

  @override
  String get profGrantCatAiSummaries => 'résumés IA';

  @override
  String get profGrantCatCheckIns => 'bilans';

  @override
  String get profGoalSleep => 'Mieux dormir';

  @override
  String get profGoalCalm => 'Être plus serein·e';

  @override
  String get profGoalStress => 'Gérer le stress';

  @override
  String get profGoalMood => 'Retrouver le moral';

  @override
  String get profGoalFocus => 'Mieux me concentrer';

  @override
  String get profGoalHabit => 'Prendre une habitude quotidienne';

  @override
  String get profDeviceBrowser => 'Ce navigateur';

  @override
  String get profDevicePhone => 'Ce téléphone';

  @override
  String get profDeviceIos => 'Cet iPhone ou iPad';

  @override
  String get profDeviceWindows => 'Cet ordinateur Windows';

  @override
  String get profDeviceMac => 'Ce Mac';

  @override
  String get profDeviceOther => 'Cet appareil';

  @override
  String get profDeviceActiveNow => 'Actif maintenant';

  @override
  String get profTopicAll => 'Tous';

  @override
  String get profTopicSleep => 'Sommeil';

  @override
  String get profTopicStress => 'Stress';

  @override
  String get profTopicMood => 'Humeur';

  @override
  String get profTopicCare => 'Se faire accompagner';

  @override
  String get profTopicPrivacy => 'Confidentialité';

  @override
  String get profGuideSleepTitle =>
      'Pourquoi il faut du temps pour décompresser';

  @override
  String get profGuideSleepSummary =>
      'Ce qui se passe dans l’heure avant le sommeil, et trois petits moyens de l’aider.';

  @override
  String get profGuideSleepBody1 =>
      'Votre corps commence à se préparer au sommeil bien avant que vous vous couchiez. Les écrans lumineux, les messages de travail et les pensées qui s’agitent peuvent retarder ce processus.';

  @override
  String get profGuideSleepBody2 =>
      'Essayez une heure fixe pour décompresser, une lumière tamisée ensuite, et un court scan corporel une fois au lit.';

  @override
  String get profGuideSleepBody3 =>
      'Si les problèmes de sommeil durent plusieurs semaines ou pèsent sur vos journées, parlez-en à un·e professionnel·le.';

  @override
  String get profGuideStressTitle => 'Le stress : ce que c’est et ce qui aide';

  @override
  String get profGuideStressSummary =>
      'Le stress est une réaction normale. Voici comment le repérer tôt et le faire redescendre.';

  @override
  String get profGuideStressBody1 =>
      'De courts pics de stress nous aident à agir. Quand il reste allumé, le sommeil, l’humeur et la concentration peuvent en souffrir.';

  @override
  String get profGuideStressBody2 =>
      'Une respiration lente avec une expiration plus longue, une petite marche ou mettre des mots sur ce que vous ressentez peuvent le faire baisser en quelques minutes.';

  @override
  String get profGuideLowTitle => 'Les jours sans, et comment les traverser';

  @override
  String get profGuideLowSummary =>
      'De petits pas pour les jours où tout semble lourd.';

  @override
  String get profGuideLowBody1 =>
      'Un jour sans, visez petit : un verre d’eau, un message à un·e ami·e, cinq minutes dehors.';

  @override
  String get profGuideLowBody2 =>
      'Si le moral reste bas la plupart des jours pendant deux semaines ou plus, un·e professionnel·le peut vous aider.';

  @override
  String get profGuideChooseTitle => 'Choisir un·e professionnel·le';

  @override
  String get profGuideChooseSummary =>
      'Psychiatre, psychologue ou conseiller·ère ? Ce que fait chacun·e et comment choisir.';

  @override
  String get profGuideChooseBody1 =>
      'Les psychiatres sont des médecins qui peuvent poser un diagnostic et prescrire. Les psychologues et les conseiller·ères proposent des thérapies par la parole.';

  @override
  String get profGuideChooseBody2 =>
      'Vous pouvez filtrer par langue, moment de la journée et mode de consultation, et changer de professionnel·le à tout moment.';

  @override
  String get profGuideScreeningTitle =>
      'Ce que signifie un résultat de dépistage';

  @override
  String get profGuideScreeningSummary =>
      'Un résultat de dépistage est le point de départ d’une conversation, pas un diagnostic.';

  @override
  String get profGuideScreeningBody1 =>
      'Les questionnaires signalent les domaines qui méritent de l’attention. Seul·e un·e professionnel·le qualifié·e peut poser un diagnostic.';

  @override
  String get profGuideScreeningBody2 =>
      'Les résultats sont présentés en zones neutres, et c’est vous qui décidez qui les voit.';

  @override
  String get profGuideDataTitle => 'Vos données, votre choix';

  @override
  String get profGuideDataSummary =>
      'Ce que Mettafy conserve, combien de temps, et comment l’emporter avec vous.';

  @override
  String get profGuideDataBody1 =>
      'Chaque utilisation de vos données a son propre consentement, et vous pouvez désactiver ceux qui sont facultatifs.';

  @override
  String get profGuideDataBody2 =>
      'Exportez une copie ou demandez la suppression dans Paramètres, Confidentialité et données.';

  @override
  String get profFaqTherapyQ => 'Mettafy remplace-t-il une thérapie ?';

  @override
  String get profFaqTherapyA =>
      'Non. Mettafy accompagne votre bien-être au quotidien et vous aide à contacter des professionnel·les qualifié·es. Il ne pose pas de diagnostic et ne soigne pas.';

  @override
  String get profFaqClinicianQ =>
      'Est-ce que le compagnon IA est un·e clinicien·ne ?';

  @override
  String get profFaqClinicianA =>
      'Non. Le compagnon est une IA, qui peut vous aider à réfléchir et à trouver des activités, et vous orienter vers des personnes quand cela pourrait aider.';

  @override
  String get profFaqWatchQ => 'Quelqu’un surveille-t-il mes conversations ?';

  @override
  String get profFaqWatchA =>
      'Personne ne surveille vos conversations en temps réel. Mettafy n’est pas un service d’urgence. Si vous avez besoin d’une aide urgente, utilisez Aide immédiate.';

  @override
  String get profFaqResultsQ => 'Qui peut voir mes résultats ?';

  @override
  String get profFaqResultsA =>
      'Vous seul·e, sauf si vous choisissez de les partager avec un·e professionnel·le pour une consultation réservée. Vous pouvez arrêter le partage à tout moment.';

  @override
  String get profFaqCrisisQ =>
      'L’aide en cas de crise fait-elle partie de Pro ?';

  @override
  String get profFaqCrisisA =>
      'Non. Aide immédiate, les lignes d’écoute de crise et les exercices d’ancrage sont gratuits pour tout le monde, toujours.';

  @override
  String get profFaqDeleteQ => 'Comment supprimer mes données ?';

  @override
  String get profFaqDeleteA =>
      'Allez dans Paramètres, Confidentialité et données. Les enregistrements, les conversations et les résultats peuvent chacun être supprimés en une étape, ou vous pouvez supprimer tout votre compte.';

  @override
  String get profProfileTitle => 'Profil';

  @override
  String get profSettingsTitle => 'Paramètres';

  @override
  String get profDisclaimer =>
      'Mettafy accompagne le bien-être. Mettafy ne pose pas de diagnostic.';

  @override
  String get profResourcesTitle => 'Ressources';

  @override
  String get profResourcesSubtitle =>
      'Guides, réponses et personnes à appeler.';

  @override
  String get profGuidesHeader => 'Guides';

  @override
  String get profCommonQuestions => 'Questions fréquentes';

  @override
  String profAccountCardLabel(String name) {
    return 'Compte, $name';
  }

  @override
  String get profGroupAccount => 'Compte';

  @override
  String get profPlanProSubtitle =>
      'Mettafy Pro. Aide immédiate est toujours gratuite';

  @override
  String get profPlanFreeSubtitle =>
      'Formule gratuite. Aide immédiate est toujours gratuite';

  @override
  String get profGroupPrivacy => 'Confidentialité';

  @override
  String get profGroupPreferences => 'Préférences';

  @override
  String get profAppearance => 'Apparence';

  @override
  String get profGroupSupport => 'Assistance';

  @override
  String get profHelpNow => 'Aide immédiate';

  @override
  String get profHelpNowSubtitle =>
      'Lignes d’écoute de crise et ancrage. Toujours gratuit.';

  @override
  String get profSecAccount => 'Compte';

  @override
  String get profSecAccountSub => 'Nom, e-mail, connexion et appareils';

  @override
  String get profSecAccountIntro =>
      'Les informations qui vous identifient, et les appareils connectés.';

  @override
  String get profSecNotifications => 'Notifications';

  @override
  String get profSecNotificationsSub =>
      'Rappels, heures calmes, tout mettre en pause';

  @override
  String get profSecNotificationsIntro =>
      'Choisissez quand Mettafy peut vous faire signe. Les notifications n’affichent jamais de résultats, de noms de professionnel·les ni de texte de conversation sur l’écran de verrouillage.';

  @override
  String get profSecPrivacy => 'Confidentialité et données';

  @override
  String get profSecPrivacySub => 'Accès, export, suppression et conservation';

  @override
  String get profSecPrivacyIntro =>
      'Vos données vous appartiennent. Voyez ce qui est conservé, récupérez-en une copie ou demandez-nous de les supprimer.';

  @override
  String get profSecConsents => 'Consentements';

  @override
  String get profSecConsentsSub =>
      'Ce que vous avez accepté, quand, et comment le modifier';

  @override
  String get profSecConsentsIntro =>
      'Chaque utilisation de vos données a son propre consentement. Les consentements facultatifs peuvent être désactivés à tout moment, et chaque changement est enregistré.';

  @override
  String get profSecAccessibility => 'Accessibilité';

  @override
  String get profSecAccessibilitySub =>
      'Taille du texte, animations, sous-titres, contraste';

  @override
  String get profSecAccessibilityIntro =>
      'Rendez Mettafy plus facile à lire, à entendre et à utiliser. Les réglages de votre appareil sont toujours respectés aussi.';

  @override
  String get profSecSubscription => 'Abonnement';

  @override
  String get profSecSubscriptionSub =>
      'Votre formule. Aide immédiate est toujours gratuite';

  @override
  String get profSecSubscriptionIntro =>
      'Choisissez la formule qui vous convient. L’aide en matière de sécurité ne fait jamais partie d’une formule.';

  @override
  String get profSecLanguage => 'Langue';

  @override
  String get profSecLanguageSub => 'La langue de Mettafy';

  @override
  String get profSecLanguageIntro =>
      'Les contenus pas encore traduits s’affichent en anglais.';

  @override
  String get profSecAppearance => 'Apparence';

  @override
  String get profSecAppearanceSub => 'Clair, sombre ou comme votre appareil';

  @override
  String get profSecAppearanceIntro =>
      'Le mode sombre est un vrai thème, pas une simple inversion des couleurs.';

  @override
  String get profSecHelp => 'Aide et mentions légales';

  @override
  String get profSecHelpSub =>
      'Assistance, conditions et avis de confidentialité';

  @override
  String get profSecHelpIntro =>
      'Des réponses, des personnes à qui parler, et les documents qui encadrent Mettafy.';

  @override
  String get profSaveIdle =>
      'Enregistré sur votre compte, sur tous vos appareils.';

  @override
  String get profSaveSaving => 'Enregistrement…';

  @override
  String get profSaveSaved => 'Enregistré sur votre compte.';

  @override
  String get profSaveFailed =>
      'Pas encore enregistré sur votre compte. Le réglage s’applique quand même sur cet appareil ; modifiez-le à nouveau quand vous serez en ligne.';

  @override
  String get profSearchGuides => 'Rechercher des guides';

  @override
  String get profA11yTextSize => 'Taille du texte';

  @override
  String profPercent(int percent) {
    return '$percent %';
  }

  @override
  String profPercentSpoken(int percent) {
    return '$percent pour cent';
  }

  @override
  String profA11yScaleNote(int percent) {
    return '$percent %. La taille de texte de votre appareil s’y ajoute.';
  }

  @override
  String profA11yScaleNoteDefault(int percent) {
    return '$percent % · par défaut. La taille de texte de votre appareil s’y ajoute.';
  }

  @override
  String get profA11yMotion => 'Animations';

  @override
  String get profA11yReduceMotion => 'Réduire les animations';

  @override
  String get profA11yReduceMotionSystem =>
      'Activé dans les réglages de votre appareil, Mettafy reste donc déjà immobile.';

  @override
  String get profA11yReduceMotionBody =>
      'Arrête les animations en boucle et remplace les glissements par des fondus doux.';

  @override
  String get profA11yBreathCount => 'Compter les respirations à l’écran';

  @override
  String get profA11yBreathCountBody =>
      'Un décompte visuel à côté du cercle de respiration.';

  @override
  String get profA11yHearing => 'Audition';

  @override
  String get profA11yCaptions => 'Sous-titres activés par défaut';

  @override
  String get profA11yCaptionsBody =>
      'Pour chaque séance vidéo et chaque enregistrement de consultation.';

  @override
  String get profA11yTranscripts => 'Afficher les transcriptions';

  @override
  String get profA11yTranscriptsBody =>
      'Une transcription lisible sous chaque séance audio.';

  @override
  String get profA11ySeeing => 'Vue et toucher';

  @override
  String get profA11yContrast => 'Contraste élevé';

  @override
  String get profA11yContrastBody =>
      'Bordures et texte plus marqués. La couleur ne porte jamais seule une information.';

  @override
  String get profA11yHaptics => 'Retour haptique';

  @override
  String get profA11yHapticsBody =>
      'Une légère vibration pour les repères de respiration et les confirmations.';

  @override
  String get profA11yScreenReaders =>
      'Mettafy fonctionne avec TalkBack, VoiceOver et la navigation au clavier. Chaque commande a un libellé et un indicateur de focus visible.';

  @override
  String profA11yPreviewLabel(int percent) {
    return 'Aperçu à $percent pour cent';
  }

  @override
  String get profA11yPreview => 'APERÇU';

  @override
  String get profA11yPreviewTitle => 'Des soirées plus sereines';

  @override
  String get profA11yPreviewBody =>
      'Vous avez fait votre bilan 5 jours sur les 7 derniers, et vous mettez moins de temps à décompresser.';

  @override
  String get profErrorGeneric => 'Un problème est survenu. Réessayez.';

  @override
  String get profYourDetails => 'Vos informations';

  @override
  String get profChangePassword => 'Changer le mot de passe';

  @override
  String get profTwoStepSetupTitle => 'Configurer la validation en deux étapes';

  @override
  String get profNameRequired => 'Dites-nous comment vous appeler';

  @override
  String get profDetailsSaved => 'Informations enregistrées';

  @override
  String get profCallYouLabel => 'Comment devons-nous vous appeler ?';

  @override
  String get profFullName => 'Nom complet';

  @override
  String get profFullNameHelper =>
      'Visible par le ou la professionnel·le avec qui vous réservez.';

  @override
  String get profChangeEmailNote =>
      'Pour changer votre e-mail, contactez l’assistance.';

  @override
  String get profSave => 'Enregistrer';

  @override
  String get profCurrentPasswordRequired =>
      'Saisissez votre mot de passe actuel';

  @override
  String get profPasswordRule =>
      'Au moins 12 caractères. Une courte phrase fonctionne bien.';

  @override
  String get profPasswordsDiffer =>
      'Les deux nouveaux mots de passe sont différents';

  @override
  String get profPasswordChanged => 'Mot de passe modifié';

  @override
  String get profCurrentPassword => 'Mot de passe actuel';

  @override
  String get profNewPassword => 'Nouveau mot de passe';

  @override
  String get profNewPasswordAgain => 'Confirmer le nouveau mot de passe';

  @override
  String get profCodeRequired => 'Saisissez le code à 6 chiffres';

  @override
  String get profTwoStepOn => 'La validation en deux étapes est activée';

  @override
  String get profTwoStepLoadError => 'Impossible de lancer la configuration';

  @override
  String get profTwoStepStep1 =>
      '1. Dans une appli d’authentification (comme Google Authenticator ou Microsoft Authenticator), ajoutez un compte et choisissez de saisir une clé de configuration.';

  @override
  String get profSetupKeyCaption => 'Clé de configuration · Mettafy';

  @override
  String profSetupKeyLabel(String key) {
    return 'Clé de configuration $key';
  }

  @override
  String get profCopySetupKey => 'Copier la clé de configuration';

  @override
  String get profKeyCopied => 'Clé copiée';

  @override
  String get profTwoStepTimeBased =>
      'Choisissez « basée sur le temps » si on vous le demande. Gardez cette clé privée.';

  @override
  String get profTwoStepStep2 =>
      '2. Saisissez le code à 6 chiffres affiché par l’appli.';

  @override
  String get profCode => 'Code';

  @override
  String get profChecking => 'Vérification…';

  @override
  String get profTurnOn => 'Activer';

  @override
  String get profConsentsLoadError => 'Impossible de charger vos consentements';

  @override
  String get profCheckConnection => 'Vérifiez votre connexion et réessayez.';

  @override
  String get profConsentsIntro =>
      'Désactiver un consentement arrête cette utilisation à partir de maintenant. Cela ne supprime pas ce qui est déjà conservé ; vous pouvez le faire dans Confidentialité et données.';

  @override
  String get profAuditTrail => 'Historique des consentements';

  @override
  String get profAuditTrailBody =>
      'Tous vos choix, du plus récent au plus ancien.';

  @override
  String get profShowFewer => 'Afficher moins';

  @override
  String profShowAllChanges(int count) {
    return 'Afficher les $count changements';
  }

  @override
  String get profConsentOffPersonalisation =>
      'Les suggestions et les routines ne s’adapteront plus à vous, et les tendances ne seront plus mises à jour. Votre routine reste telle quelle.';

  @override
  String profConsentOffClinical(String pro) {
    return '$pro ne verra plus rien de ce que vous avez partagé. Votre rendez-vous reste réservé.';
  }

  @override
  String get profConsentOffAi =>
      'Le compagnon ne lira plus vos résultats ni vos bilans, mais pourra toujours discuter avec vous de façon générale.';

  @override
  String get profConsentOffAudio =>
      'Les bilans vocaux ne seront plus disponibles. Vous pourrez toujours écrire à la place.';

  @override
  String get profConsentOffVideo =>
      'Les bilans vidéo ne seront plus disponibles. Rien d’autre ne change.';

  @override
  String get profConsentOffReminders =>
      'Mettafy cessera de vous envoyer des rappels. Les confirmations de réservation arrivent toujours par e-mail.';

  @override
  String get profConsentOffImprovement =>
      'Vos données désidentifiées ne seront plus utilisées pour la recherche ni pour améliorer Mettafy.';

  @override
  String profConsentTurnOffTitle(String consent) {
    return 'Désactiver « $consent » ?';
  }

  @override
  String get profTurnOff => 'Désactiver';

  @override
  String get profKeepOn => 'Garder activé';

  @override
  String profConsentTurnedOnToast(String consent) {
    return '« $consent » activé. Consigné dans votre historique.';
  }

  @override
  String profConsentTurnedOffToast(String consent) {
    return '« $consent » désactivé. Consigné dans votre historique.';
  }

  @override
  String get profRequired => 'Obligatoire';

  @override
  String get profStatusOn => 'Activé';

  @override
  String get profStatusOff => 'Désactivé';

  @override
  String profStatusOnSince(String stamp, String via) {
    return 'Activé depuis le $stamp · $via';
  }

  @override
  String profStatusOffSince(String stamp, String via) {
    return 'Désactivé depuis le $stamp · $via';
  }

  @override
  String profHideHistoryOf(String consent) {
    return 'Masquer l’historique de « $consent »';
  }

  @override
  String profShowHistoryOf(String consent) {
    return 'Afficher l’historique de « $consent »';
  }

  @override
  String get profHistory => 'Historique';

  @override
  String get profConsentRequiredNote =>
      'Nécessaire tant que vous avez un compte. Pour le retirer, supprimez votre compte dans Confidentialité et données.';

  @override
  String get profTurnedOn => 'Activé';

  @override
  String get profTurnedOff => 'Désactivé';

  @override
  String profConsentTurnedOn(String consent) {
    return '« $consent » activé';
  }

  @override
  String profConsentTurnedOff(String consent) {
    return '« $consent » désactivé';
  }

  @override
  String profStampVia(String stamp, String via) {
    return '$stamp · $via';
  }

  @override
  String get profPauseAll => 'Mettre tous les rappels en pause';

  @override
  String get profPauseAllOn =>
      'En pause jusqu’à ce que vous les réactiviez. Les confirmations de réservation arrivent toujours par e-mail.';

  @override
  String get profPauseAllOff =>
      'Faites une pause dans toutes les notifications. Rien n’est perdu.';

  @override
  String get profRoutineReminders => 'Rappels de routine';

  @override
  String get profRoutineRemindersBody =>
      'Un petit rappel pour chaque moment de la journée.';

  @override
  String profSlotReminder(String slot) {
    return 'Rappel : $slot';
  }

  @override
  String get profOtherNotifications => 'Autres notifications';

  @override
  String get profQuietHours => 'Heures calmes';

  @override
  String get profQuietHoursBody => 'Aucun rappel entre ces heures.';

  @override
  String get profQuietFrom => 'De';

  @override
  String get profQuietStart => 'Début des heures calmes';

  @override
  String get profQuietUntil => 'À';

  @override
  String get profQuietEnd => 'Fin des heures calmes';

  @override
  String get profLockScreenNote =>
      'Les notifications n’affichent jamais de résultats, de noms de professionnel·les ni de texte de conversation sur l’écran de verrouillage.';

  @override
  String profSlotTimeLabel(String slot, String time) {
    return 'Heure du rappel $slot, $time. Modifier';
  }

  @override
  String get profOwnDataTitle => 'Vos données vous appartiennent';

  @override
  String get profOwnDataBody =>
      'Un·e professionnel·le ne voit vos résultats qu’après que vous les avez partagés pour une consultation réservée, et perd l’accès quand vous arrêtez le partage.';

  @override
  String get profRequestsLoadError =>
      'Impossible de charger vos demandes concernant vos données';

  @override
  String get profYourData => 'Vos données';

  @override
  String get profSeeWhatWeHold => 'Voir ce que nous conservons';

  @override
  String get profSeeWhatWeHoldSub => 'Chaque type de données de votre compte';

  @override
  String get profManageConsents => 'Gérer les consentements';

  @override
  String get profManageConsentsSub =>
      'Activez ou désactivez chaque utilisation de vos données';

  @override
  String get profDeleteOneStep => 'Supprimer en une étape';

  @override
  String get profDeleteOneStepBody =>
      'Chacun de ces éléments est supprimé immédiatement, de cet appareil et de nos serveurs.';

  @override
  String get profKeptRecordings => 'Enregistrements conservés';

  @override
  String profDeleteRecordingsSub(String summary) {
    return '$summary. Les résumés des bilans restent';
  }

  @override
  String get profEverySavedConversation =>
      'Toutes les conversations enregistrées';

  @override
  String get profEveryResult => 'Tous les résultats';

  @override
  String profDeleteResultsSub(String summary) {
    return '$summary. Les copies partagées sont aussi retirées';
  }

  @override
  String get profDeletionRequested => 'Suppression demandée';

  @override
  String get profDeleteAccountData => 'Supprimer mon compte et mes données';

  @override
  String profCancelBefore(String date) {
    return 'Annulable à tout moment avant le $date';
  }

  @override
  String get profDeleteAccountDataSub =>
      'Effective 30 jours après votre demande, sauf si vous annulez';

  @override
  String get profDeleteConfirmTitle =>
      'Supprimer votre compte et vos données ?';

  @override
  String get profDeleteConfirmBody =>
      'Nous supprimerons votre compte dans 30 jours. D’ici là, vous pouvez vous connecter et annuler. Ensuite, vos données quittent Mettafy pour un stockage sécurisé : connectez-vous avec la même adresse e-mail et le même mot de passe pour les restaurer, ou demandez-nous de les effacer définitivement.';

  @override
  String get profRequestDeletion => 'Demander la suppression';

  @override
  String get profKeepMyAccount => 'Garder mon compte';

  @override
  String get profDeletionRequestedToast =>
      'Suppression demandée. Connectez-vous dans les 30 jours pour annuler.';

  @override
  String get profWhatWeHold => 'Ce que nous conservons';

  @override
  String get profLoadErrorThis => 'Impossible de charger ce contenu';

  @override
  String get profWhatWeHoldNote =>
      'Exportez une copie pour voir le contenu. Rien ici n’est utilisé pour entraîner des modèles d’IA.';

  @override
  String get profYourExport => 'Votre export';

  @override
  String profExportCopied(int kb) {
    return 'Une copie de vos données (JSON, $kb Ko) est dans votre presse-papiers. Collez-la dans un fichier pour la garder.';
  }

  @override
  String get profNotIncludedYet => 'Pas encore inclus';

  @override
  String get profDone => 'Terminé';

  @override
  String get profExportCopy => 'Exporter une copie';

  @override
  String get profExportCopySub =>
      'Un fichier avec tout le contenu de votre compte';

  @override
  String get profExportRequested => 'Export demandé';

  @override
  String get profExportPreparing => 'Préparation de votre export';

  @override
  String profExportPreparingSub(String date) {
    return 'Demandé le $date. Touchez pour vérifier s’il est prêt.';
  }

  @override
  String get profCancel => 'Annuler';

  @override
  String get profCancelExport => 'Annuler l’export';

  @override
  String get profExportCancelled => 'Export annulé';

  @override
  String get profExportReady => 'Votre export est prêt';

  @override
  String get profExportAvailable7 => 'Disponible pendant 7 jours';

  @override
  String profExportAvailableUntil(String date) {
    return 'Disponible jusqu’au $date';
  }

  @override
  String get profRemove => 'Retirer';

  @override
  String get profRemoveExport => 'Retirer cet export';

  @override
  String get profExportRemoved => 'Export retiré';

  @override
  String get profDownload => 'Télécharger';

  @override
  String profDeleteWhatTitle(String what) {
    return 'Supprimer : $what ?';
  }

  @override
  String get profDeleteWhatBody =>
      'Cette action est irréversible. Tout le reste reste inchangé.';

  @override
  String get profDelete => 'Supprimer';

  @override
  String profDeletedToast(String what) {
    return 'Supprimé : $what';
  }

  @override
  String get profDeleting => 'Suppression…';

  @override
  String profDeleteWhatLabel(String what) {
    return 'Supprimer : $what';
  }

  @override
  String get profDeletionCancelled =>
      'Suppression annulée. Rien n’a été supprimé.';

  @override
  String profDeletionPendingTitle(String date) {
    return 'Votre compte sera supprimé le $date';
  }

  @override
  String get profDeletionPendingBody =>
      'D’ici là, tout fonctionne normalement. Annulez si vous changez d’avis.';

  @override
  String get profCancelDeletion => 'Annuler la demande de suppression';

  @override
  String get profRetentionTitle =>
      'Combien de temps nous conservons les données';

  @override
  String get profWhoSeesTitle => 'Qui peut voir quoi';

  @override
  String profSees(String what) {
    return 'Voit : $what';
  }

  @override
  String profNever(String what) {
    return 'Jamais : $what';
  }

  @override
  String get profNoGrants =>
      'Pour le moment, aucun·e professionnel·le ne peut voir vos données.';

  @override
  String get profGrantPaused =>
      'En pause. Le partage avec les professionnel·les est désactivé dans Consentements';

  @override
  String profGrantSees(String categories) {
    return 'Voit : $categories';
  }

  @override
  String profGrantSeesUntil(String categories, String date) {
    return 'Voit : $categories · jusqu’au $date';
  }

  @override
  String get profGrantsError => 'Impossible de vérifier qui a accès. Réessayer';

  @override
  String get profFreePlan => 'Formule gratuite';

  @override
  String profSince(String date) {
    return 'Depuis $date';
  }

  @override
  String get profEditProfile => 'Modifier le profil';

  @override
  String get profPrivacyButton => 'Confidentialité';

  @override
  String get profYourGoals => 'Vos objectifs';

  @override
  String get profEdit => 'Modifier';

  @override
  String get profGoalsBody => 'Ils façonnent votre routine et vos suggestions.';

  @override
  String get profGoalsEmpty =>
      'Aucun objectif choisi. Les suggestions restent générales tant que vous n’en choisissez pas.';

  @override
  String get profGoalsSheetTitle => 'De quoi aimeriez-vous davantage ?';

  @override
  String get profGoalsSheetBody =>
      'Choisissez-en autant que vous voulez. Cela façonne votre routine.';

  @override
  String get profYourCare => 'Votre accompagnement';

  @override
  String get profAppointments => 'Rendez-vous';

  @override
  String get profNothingBooked => 'Aucune réservation';

  @override
  String profNextAppointment(String day, String time, String name) {
    return '$day, $time avec $name';
  }

  @override
  String get profCarePlan => 'Plan de soins';

  @override
  String get profCarePlanNone =>
      'Votre professionnel·le peut en partager un après une consultation';

  @override
  String profSharedBy(String name) {
    return 'Partagé par $name';
  }

  @override
  String get profFindProfessional => 'Trouver un·e professionnel·le';

  @override
  String get profFindProfessionalSub =>
      'Psychiatres, psychologues et conseiller·ères';

  @override
  String get profMore => 'Plus';

  @override
  String get profResourcesLinkSub =>
      'Guides, questions et lignes d’écoute de crise';

  @override
  String get profSettingsLinkSub =>
      'Compte, confidentialité, notifications, accessibilité';

  @override
  String get profSignOut => 'Se déconnecter';

  @override
  String get profSignOutTitle => 'Se déconnecter de Mettafy ?';

  @override
  String get profSignOutBody =>
      'Tout reste enregistré dans votre compte. Aide immédiate fonctionne sans connexion.';

  @override
  String get profNeedHelpNow => 'Besoin d’aide tout de suite ?';

  @override
  String get profFreeOnEveryPlan =>
      'Gratuit avec toutes les formules, toujours.';

  @override
  String profCrisisLine(String name, String number) {
    return '$name · $number';
  }

  @override
  String profCallLine(String name, String number) {
    return 'Appeler $name, $number';
  }

  @override
  String get profOpenHelpNow => 'Ouvrir Aide immédiate';

  @override
  String profGuideLabel(String title, int minutes) {
    return '$title. Lecture de $minutes minutes.';
  }

  @override
  String profMinRead(int minutes) {
    return '$minutes min de lecture';
  }

  @override
  String get profNotMedicalAdvice =>
      'Informations générales, pas un avis médical.';

  @override
  String get profClose => 'Fermer';

  @override
  String get profNoGuidesTitle => 'Aucun guide ne correspond';

  @override
  String get profNoGuidesBody =>
      'Essayez un autre mot ou sujet. Aide immédiate est toujours à portée de main.';

  @override
  String get profClearSearch => 'Effacer la recherche';

  @override
  String get profCancelProTitle => 'Résilier Mettafy Pro ?';

  @override
  String get profCancelProNoRenew => 'Votre formule ne sera pas renouvelée.';

  @override
  String profCancelProBody(String date) {
    return 'Pro reste actif jusqu’au $date, puis votre compte passe en formule gratuite. Rien n’est supprimé, et l’aide en cas de crise reste gratuite.';
  }

  @override
  String get profKeepPro => 'Garder Pro';

  @override
  String get profCancelPro => 'Résilier Pro';

  @override
  String get profProCancelled => 'Pro résilié';

  @override
  String profProCancelledUntil(String date) {
    return 'Pro résilié. Il reste actif jusqu’au $date.';
  }

  @override
  String get profCrisisFreeTitle =>
      'L’aide en cas de crise est toujours gratuite';

  @override
  String get profCrisisFreeBody =>
      'Aide immédiate, les lignes d’écoute de crise et les exercices d’ancrage ne nécessitent jamais d’abonnement, quelle que soit la formule, connecté·e ou non. Les bilans, vos rendez-vous et l’export ou la suppression de vos données ne sont jamais réservés à Pro non plus.';

  @override
  String profYearlySave(int percent) {
    return 'Annuel · économisez $percent %';
  }

  @override
  String get profYearly => 'Annuel';

  @override
  String get profMonthly => 'Mensuel';

  @override
  String get profPlanFree => 'Gratuit';

  @override
  String get profPerAlways => 'pour toujours';

  @override
  String get profPerYear => 'par an';

  @override
  String get profPerMonth => 'par mois';

  @override
  String profAboutPerMonth(String amount) {
    return 'Environ $amount par mois';
  }

  @override
  String profYouSaveVsMonthly(String amount) {
    return 'Vous économisez $amount par rapport au mensuel';
  }

  @override
  String profYouSaveVs12(String amount, String monthly) {
    return 'Vous économisez $amount par rapport à 12 × $monthly';
  }

  @override
  String get profPrepaidNote => 'Prépayé : pas de renouvellement automatique.';

  @override
  String get profPaymentsUnavailable =>
      'Les paiements ne sont pas disponibles pour le moment.';

  @override
  String profAddMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months mois',
      one: '$months mois',
    );
    return 'Ajouter $_temp0';
  }

  @override
  String get profGetProYearly => 'Passer à Pro annuel';

  @override
  String get profGetProMonthly => 'Passer à Pro mensuel';

  @override
  String get profConsultSeparate => 'Les consultations sont à part';

  @override
  String profConsultSubPro(String percent) {
    return 'Payées à chaque réservation. Pro retire $percent % ; le ou la professionnel·le reçoit quand même la totalité de ses honoraires.';
  }

  @override
  String profConsultSubFree(String percent) {
    return 'Payées à chaque réservation, quelle que soit la formule. Pro retire $percent %.';
  }

  @override
  String profEndsRenewYearly(String date) {
    return 'Se termine le $date · Renouveler à l’année';
  }

  @override
  String profEndsRenewMonthly(String date) {
    return 'Se termine le $date · Renouveler au mois';
  }

  @override
  String profPlanEndsAsChosen(String date) {
    return 'Votre formule se termine le $date, comme vous l’avez choisi.';
  }

  @override
  String profRenewingAdds(int months, String date, String percent) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months mois',
      one: '$months mois',
    );
    return 'Renouveler ajoute $_temp0 à partir du $date et conserve $percent % de réduction sur les consultations. Dans tous les cas, rien de ce que vous avez enregistré n’est perdu.';
  }

  @override
  String profRenewYearlyPrice(String price) {
    return 'Renouveler à l’année · $price';
  }

  @override
  String profRenewMonthlyPrice(String price) {
    return 'Renouveler au mois · $price';
  }

  @override
  String profProCancelledStatus(String date) {
    return 'Résilié. Pro reste actif jusqu’au $date, puis votre compte passe en formule gratuite.';
  }

  @override
  String profPaidUntilYearly(String date) {
    return 'Payé jusqu’au $date (formule annuelle). Pas de renouvellement automatique ; ajoutez du temps quand vous voulez.';
  }

  @override
  String profPaidUntilMonthly(String date) {
    return 'Payé jusqu’au $date (formule mensuelle). Pas de renouvellement automatique ; ajoutez du temps quand vous voulez.';
  }

  @override
  String get profBillingHistory => 'Historique de facturation';

  @override
  String get profNoPayments =>
      'Aucun paiement pour l’instant. Les reçus pour Pro et les consultations s’afficheront ici.';

  @override
  String profReceipt(String id) {
    return 'Reçu $id';
  }

  @override
  String get profDemoNoMoney => 'démo, aucun argent débité';

  @override
  String get profStatusPaid => 'Payé';

  @override
  String get profStatusRefunded => 'Remboursé';

  @override
  String get profStatusFailed => 'Échec';

  @override
  String get profStatusPending => 'En cours de confirmation';

  @override
  String get profYourPlan => 'Votre formule';

  @override
  String get profMoreSupport => 'Plus de soutien';

  @override
  String get profProfileWebSubtitle =>
      'Vos informations, vos objectifs et tout ce qui concerne votre accompagnement.';

  @override
  String get profResourcesWebSubtitle =>
      'Des guides relus par des clinicien·nes, des réponses aux questions fréquentes et des personnes à appeler.';

  @override
  String get profHelpNowAlwaysFree => 'Aide immédiate, toujours gratuite';

  @override
  String get profSettingsWebSubtitle =>
      'Votre compte, votre confidentialité, et la façon dont Mettafy fonctionne pour vous.';

  @override
  String get profDetailName => 'Nom';

  @override
  String get profDetailEmail => 'E-mail';

  @override
  String get profDetailPhone => 'Téléphone';

  @override
  String get profDetailAge => 'Âge';

  @override
  String get profNotAdded => 'Non renseigné';

  @override
  String get profAgeConfirmed => 'Adulte, 18 ans ou plus (confirmé)';

  @override
  String get profAgeNotConfirmed => 'Non confirmé';

  @override
  String get profMemberSince => 'Membre depuis';

  @override
  String get profSignInSecurity => 'Connexion et sécurité';

  @override
  String get profTwoStep => 'Validation en deux étapes';

  @override
  String get profTwoStepOnBody =>
      'Activée. Nous vous demandons un code de votre appli d’authentification à la connexion.';

  @override
  String get profTwoStepOffBody =>
      'Demander un code d’une appli d’authentification à la connexion.';

  @override
  String get profTwoStepOffToast =>
      'Pour désactiver la validation en deux étapes, contactez l’assistance. Elle protège mieux votre compte.';

  @override
  String get profAppLock => 'Verrouiller après inactivité';

  @override
  String get profAppLockBody =>
      'Demander votre empreinte ou votre code PIN après 5 minutes d’absence.';

  @override
  String get profBlurPreview => 'Masquer dans le sélecteur d’applis';

  @override
  String get profBlurPreviewBody =>
      'Flouter Mettafy quand vous passez d’une appli à l’autre.';

  @override
  String get profSignedInDevices => 'Appareils connectés';

  @override
  String get profThisDevice => 'Cet appareil';

  @override
  String get profDeleteAccount => 'Supprimer le compte';

  @override
  String get profDeleteAccountSub =>
      'Demander la suppression de votre compte et de vos données';

  @override
  String get profThemeLight => 'Clair';

  @override
  String get profThemeLightBody => 'Surfaces lumineuses, pour la journée';

  @override
  String get profThemeDark => 'Sombre';

  @override
  String get profThemeDarkBody =>
      'Surfaces sombres nuancées, plus agréables le soir';

  @override
  String get profThemeMatchDevice => 'Comme mon appareil';

  @override
  String get profThemeMatchDeviceBody =>
      'Suit le réglage de votre téléphone ou ordinateur';

  @override
  String get profThemeSystem => 'Système';

  @override
  String profOpensHere(String what) {
    return '$what s’ouvrira ici';
  }

  @override
  String get profGuidesAndQuestions => 'Guides et questions';

  @override
  String get profGuidesAndQuestionsSub =>
      'Articles, réponses et ressources en cas de crise';

  @override
  String get profContactSupport => 'Contacter l’assistance';

  @override
  String get profContactSupportSub =>
      'Nous répondons généralement sous un jour ouvré';

  @override
  String get profReportProblem => 'Signaler un problème';

  @override
  String get profLegal => 'Mentions légales';

  @override
  String get profTerms => 'Conditions d’utilisation';

  @override
  String get profPrivacyNotice => 'Avis de confidentialité';

  @override
  String get profClinicalSafety => 'Déclaration de sécurité clinique';

  @override
  String get profLicences => 'Licences open source';

  @override
  String profVersion(String version) {
    return 'Version $version';
  }

  @override
  String get safetyEmergencyServicesName => 'Services d’urgence';

  @override
  String get safetyEmergencyServicesDetail =>
      'Si vous êtes en danger maintenant, ou si vous risquez de passer à l’acte sur des pensées de vous faire du mal.';

  @override
  String get safetyCrisisLineDetail =>
      'Un soutien gratuit et confidentiel assuré par des conseiller·ères formé·es, géré par le gouvernement indien. Parlez dans votre propre langue.';

  @override
  String safetyCallNumber(String number) {
    return 'Appeler le $number';
  }

  @override
  String get safetyTrustedMessage =>
      'Ça ne va pas en ce moment et j’aurais bien besoin de compagnie. Tu peux m’appeler ou passer me voir ?';

  @override
  String get safetyCrisisTitle => 'Vous n’êtes pas seul·e';

  @override
  String get safetyCrisisIntro =>
      'Si c’est trop en ce moment, tournez-vous vers une personne. Vous n’avez pas besoin de trouver les bons mots, ni de tout expliquer.';

  @override
  String get safetyCrisisHeader => 'Aide immédiate';

  @override
  String get safetyCrisisClose => 'Fermer Aide immédiate';

  @override
  String safetyNumberSemantics(String digits) {
    return 'Numéro $digits';
  }

  @override
  String safetyCallSemantics(String action, String name) {
    return '$action, $name';
  }

  @override
  String get safetyTrustedTitle => 'Parlez à une personne de confiance';

  @override
  String get safetyTrustedBody =>
      'Un·e ami·e, un membre de votre famille, un·e voisin·e ou un·e collègue. Demandez-lui de vous appeler ou de rester avec vous un moment.';

  @override
  String get safetyTrustedEyebrow => 'VOUS POURRIEZ ENVOYER';

  @override
  String safetyQuoted(String text) {
    return '« $text »';
  }

  @override
  String get safetyTrustedCopy => 'Copier ce message';

  @override
  String get safetyTrustedCopied =>
      'Message copié. Collez-le dans n’importe quelle conversation.';

  @override
  String get safetyGroundTitle => 'Ancrez-vous un instant';

  @override
  String get safetyGroundBody =>
      'Cinq choses que vous voyez, quatre que vous entendez, trois que vous pouvez toucher. 3 min, les yeux ouverts.';

  @override
  String get safetyGroundSemantics =>
      'Ancrez-vous un instant. Cinq sens, 3 minutes.';

  @override
  String get safetyNoteFree =>
      'Aide immédiate est gratuite pour tout le monde, quelle que soit la formule. Aucun abonnement n’est jamais nécessaire.';

  @override
  String get safetyNoteNotEmergency =>
      'Mettafy n’est pas un service d’urgence et ne surveille pas les conversations. En dehors de l’Inde, appelez le numéro d’urgence local.';

  @override
  String get wellTagBeginner => 'Débutant';

  @override
  String get wellTagGentle => 'Doux';

  @override
  String get wellTagChair => 'Sur chaise';

  @override
  String get wellTagRestorative => 'Récupération';

  @override
  String get wellTagMobility => 'Mobilité';

  @override
  String get wellTagMorning => 'Matin';

  @override
  String get wellTagEvening => 'Soir';

  @override
  String get wellCatYoga => 'Yoga';

  @override
  String get wellCatMeditation => 'Méditation';

  @override
  String get wellCatBreathing => 'Respiration';

  @override
  String wellStageOwnPace(String step) {
    return '$step. À votre rythme.';
  }

  @override
  String wellBreathPattern(int inhale, int exhale) {
    return 'Inspirez $inhale s · expirez $exhale s';
  }

  @override
  String get wellNeedsYoga =>
      'Un tapis ou une chaise stable, et assez de place pour tendre les bras.';

  @override
  String get wellNeedsMeditation =>
      'Un endroit où vous asseoir ou vous allonger confortablement. Un casque ou des écouteurs aident.';

  @override
  String get wellNeedsBreathing =>
      'Rien. Asseyez-vous ou restez debout, comme vous êtes à l’aise.';

  @override
  String get wellNeedsReflection =>
      'De quoi écrire, ou simplement vos pensées.';

  @override
  String get wellNeedsOther =>
      'Rien de particulier. Adaptez à votre espace et à votre énergie.';

  @override
  String get wellSafetyYoga =>
      'Bougez dans une amplitude qui reste confortable. Si quelque chose fait mal, relâchez ou passez cette posture.';

  @override
  String get wellSafetyBreathing =>
      'Gardez une respiration douce et ne la retenez jamais. Si vous avez des vertiges, la tête qui tourne ou plus d’anxiété, arrêtez et respirez normalement.';

  @override
  String get wellSafetyMeditation =>
      'Vous pouvez garder les yeux ouverts, bouger ou arrêter à tout moment. Si vous tourner vers l’intérieur est inconfortable, essayez une option les yeux ouverts.';

  @override
  String get wellSafetySleep =>
      'Si les difficultés de sommeil durent des semaines ou pèsent sur vos journées, il vaut la peine d’en parler à un·e professionnel·le.';

  @override
  String get wellSafetyOther =>
      'Adaptez tout à ce que votre corps et votre énergie permettent aujourd’hui.';

  @override
  String wellSafetyFull(String lead, String stopIf) {
    return '$lead $stopIf Cette pratique accompagne le bien-être général et n’est pas un traitement.';
  }

  @override
  String get wellPracticeFallback => 'Pratique';

  @override
  String get wellOfflineNotSaved =>
      'Vous êtes hors ligne. Ce changement n’a pas été enregistré.';

  @override
  String get wellDurationAny => 'Toutes durées';

  @override
  String get wellDurationShort => 'Moins de 5 min';

  @override
  String get wellDurationMedium => '5 à 15 min';

  @override
  String get wellDurationLong => 'Plus de 15 min';

  @override
  String get wellFormatAny => 'Tous formats';

  @override
  String get wellFormatVideo => 'Vidéo';

  @override
  String get wellFormatAudio => 'Audio';

  @override
  String get wellFormatGuided => 'Guidé';

  @override
  String get wellFormatRead => 'À lire';

  @override
  String get wellFeedbackHelpful => 'Utile';

  @override
  String get wellFeedbackNotHelpful => 'Pas utile';

  @override
  String get wellFeedbackUncomfortable => 'Inconfortable';

  @override
  String get wellFeedbackWorse => 'Je me sens moins bien';

  @override
  String get wellSleepRestless => 'Agité';

  @override
  String get wellSleepOkay => 'Correct';

  @override
  String get wellSleepRested => 'Reposant';

  @override
  String get wellBreathingTitle => 'Respiration';

  @override
  String get wellForSleep => 'Pour dormir';

  @override
  String get wellDayFeelsHeavy => 'Quand la journée pèse';

  @override
  String get wellDayFeelsHeavySub =>
      'De courts outils anti-stress, la plupart les yeux ouverts.';

  @override
  String get wellSleepStressTitle => 'Sommeil et stress';

  @override
  String get wellSleepSettings => 'Réglages du sommeil';

  @override
  String get wellBack => 'Retour';

  @override
  String get wellOtherWays => 'D’autres façons de pratiquer';

  @override
  String get wellPreferDifferent => 'Envie d’autre chose ?';

  @override
  String get wellNotToday => 'Pas aujourd’hui ?';

  @override
  String get wellStartSession => 'Commencer la séance';

  @override
  String get wellExploreTitle => 'Explorer';

  @override
  String get wellSavedSessions => 'Séances enregistrées';

  @override
  String get wellSearchHint => 'Rechercher yoga, respiration, sommeil';

  @override
  String get wellSearching => 'Recherche…';

  @override
  String get wellNoSessionsFound => 'Aucune séance trouvée';

  @override
  String wellSessionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count séances',
      one: '$count séance',
    );
    return '$_temp0';
  }

  @override
  String wellNothingMatches(String query) {
    return 'Aucun résultat pour « $query »';
  }

  @override
  String get wellNothingMatchesBody =>
      'Essayez un mot plus court, ou parcourez la bibliothèque par catégorie.';

  @override
  String get wellOpenLibrary => 'Ouvrir la bibliothèque';

  @override
  String get wellLoadPracticesFailed => 'Impossible de charger les pratiques';

  @override
  String wellNothingTagged(String tag) {
    return 'Rien avec l’étiquette « $tag » pour le moment';
  }

  @override
  String get wellNothingTaggedBody =>
      'Essayez une autre étiquette, ou parcourez toute la bibliothèque.';

  @override
  String get wellBrowseLibrary => 'Parcourir toute la bibliothèque';

  @override
  String wellRoutineLinkSemantic(int done, int total) {
    return 'Routine du jour, $done sur $total faites';
  }

  @override
  String get wellTodaysRoutine => 'Routine du jour';

  @override
  String wellDoneOf(int done, int total) {
    return '$done sur $total faites';
  }

  @override
  String wellDoneOfMinLeft(int done, int total, int minutes) {
    return '$done sur $total faites · environ $minutes min restantes';
  }

  @override
  String get wellLibraryTitle => 'Yoga et méditation';

  @override
  String get wellSearchLibrary => 'Rechercher dans la bibliothèque';

  @override
  String get wellFilters => 'Filtres';

  @override
  String wellFiltersCount(int count) {
    return 'Filtres · $count';
  }

  @override
  String get wellChairFriendly => 'Adapté à la chaise';

  @override
  String get wellEyesOpen => 'Yeux ouverts';

  @override
  String get wellLoadLibraryFailed => 'Impossible de charger la bibliothèque';

  @override
  String get wellEditRoutine => 'Modifier la routine';

  @override
  String get wellDone => 'Terminé';

  @override
  String get wellEditRoutineIntro =>
      'Choisissez ce qui convient à chaque moment de la journée. Laisser un créneau libre, c’est très bien.';

  @override
  String get wellSaveRoutine => 'Enregistrer la routine';

  @override
  String get wellNothingPlanned => 'Rien de prévu aujourd’hui';

  @override
  String get wellNothingPlannedBody =>
      'Une journée libre, c’est très bien. Ajoutez une petite chose si vous en avez envie.';

  @override
  String get wellPlanSomething => 'Prévoir quelque chose';

  @override
  String get wellNotTodaySwapSkip => 'Pas aujourd’hui ? Remplacez ou passez';

  @override
  String get wellMyWellness => 'Mon bien-être';

  @override
  String get wellBreathingSubtitle =>
      'Des rythmes courts et doux, modifiables à tout moment. Rien à retenir, rien à réussir.';

  @override
  String get wellExercises => 'Exercices';

  @override
  String get wellSleepStressSubtitle =>
      'Une détente du soir régulière, un regard sur votre semaine, et de courts outils pour les moments plus lourds.';

  @override
  String get wellWindDownTime => 'Heure de détente';

  @override
  String get wellExploreWebSubtitle =>
      'Votre programme du jour, et des pratiques à explorer quand vous le souhaitez.';

  @override
  String get wellSaved => 'Enregistrées';

  @override
  String get wellExploreByNeed => 'Explorer selon vos besoins';

  @override
  String get wellSessions => 'Séances';

  @override
  String get wellSeeAll => 'Tout voir';

  @override
  String get wellTodaysPlan => 'Programme du jour';

  @override
  String get wellOpenRoutine => 'Ouvrir la routine';

  @override
  String get wellNothingPlannedShort =>
      'Rien de prévu aujourd’hui. Une journée libre, c’est très bien.';

  @override
  String get wellForThisEvening => 'Pour ce soir';

  @override
  String get wellGentleClose => 'Une façon douce de terminer la journée.';

  @override
  String get wellStart => 'Commencer';

  @override
  String wellStartNamed(String title) {
    return 'Commencer $title';
  }

  @override
  String get wellDetails => 'Détails';

  @override
  String wellDetailsFor(String title) {
    return 'Détails de $title';
  }

  @override
  String get wellClear => 'Effacer';

  @override
  String get wellLibrary => 'Bibliothèque';

  @override
  String get wellLibrarySubtitle =>
      'Accessible aux débutant·es par défaut, avec des versions sur chaise et les yeux ouverts partout.';

  @override
  String get wellEditEachPart => 'Modifier chaque moment de la journée';

  @override
  String get wellYourDay => 'Votre journée';

  @override
  String get wellDailyRoutine => 'Routine du jour';

  @override
  String get wellDailyRoutineSubtitle =>
      'Un court programme pour aujourd’hui, adapté à votre temps et à votre énergie. Remplacez ou passez ce que vous voulez.';

  @override
  String wellEyebrow(String category, String detail) {
    return '$category · $detail';
  }

  @override
  String wellMinutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String get wellYouWillNeed => 'Il vous faudra';

  @override
  String get wellThePoses => 'Les postures';

  @override
  String get wellWhatHappens => 'Déroulement';

  @override
  String get wellComfortSafety => 'Confort et sécurité';

  @override
  String get wellRemoveFromSaved => 'Retirer des enregistrements';

  @override
  String get wellSaveForLater => 'Enregistrer pour plus tard';

  @override
  String get wellSavedForLater => 'Enregistrée pour plus tard';

  @override
  String get wellRemovedFromSaved => 'Retirée des enregistrements';

  @override
  String get wellLoadPracticeFailed => 'Impossible de charger cette pratique';

  @override
  String get wellPracticeUnavailable => 'Cette pratique n’est pas disponible';

  @override
  String get wellPracticeUnavailableBody =>
      'Elle a peut-être été mise à jour ou retirée après relecture. La bibliothèque propose des séances similaires.';

  @override
  String get wellOneMinute => 'Une minute';

  @override
  String get wellPauseAnywhere => 'Une pause à faire n’importe où';

  @override
  String get wellSixBreaths =>
      'Six respirations lentes. Les yeux ouverts ou fermés, assis·e ou debout.';

  @override
  String get wellStartOneMinuteReset => 'Commencer la pause d’une minute';

  @override
  String wellBreathCardSemantic(String title, String pattern, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutes',
      one: '$minutes minute',
    );
    return '$title, $pattern, $_temp0';
  }

  @override
  String wellPatternMinutes(String pattern, int minutes) {
    return '$pattern · $minutes min';
  }

  @override
  String get wellGentleByDesign => 'Douce par nature';

  @override
  String get wellGentleByDesignBody =>
      'Aucune rétention de souffle et rien de forcé. Si vous avez des vertiges, la tête qui tourne ou plus d’anxiété, arrêtez et respirez normalement.';

  @override
  String get wellPreferNotBreath =>
      'Vous préférez ne pas vous concentrer sur la respiration ?';

  @override
  String get wellPreferNotBreathBody =>
      'C’est fréquent. L’ancrage par les sens garde l’attention à l’extérieur du corps.';

  @override
  String get wellAll => 'Tout';

  @override
  String get wellLength => 'Durée';

  @override
  String get wellFormat => 'Format';

  @override
  String get wellComfort => 'Confort';

  @override
  String get wellChairFriendlyDesc => 'Chaque mouvement a une version assise.';

  @override
  String get wellEyesOpenDesc =>
      'Rien ne vous demande de fermer les yeux ni de vous tourner vers l’intérieur.';

  @override
  String wellShowSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Afficher $count séances',
      one: 'Afficher $count séance',
    );
    return '$_temp0';
  }

  @override
  String get wellNoFilterMatches => 'Aucun résultat avec ces filtres';

  @override
  String get wellNoFilterMatchesBody =>
      'Essayez moins de filtres ou un autre mot. Des versions sur chaise et les yeux ouverts existent pour la plupart des séances.';

  @override
  String get wellClearFilters => 'Effacer les filtres';

  @override
  String get wellLoading => 'Chargement';

  @override
  String get wellOffline => 'Vous êtes hors ligne';

  @override
  String get wellLoadFailed => 'Impossible de charger ce contenu';

  @override
  String get wellCheckConnection => 'Vérifiez votre connexion et réessayez.';

  @override
  String get wellLoadRoutineFailed =>
      'Impossible de charger la routine du jour';

  @override
  String get wellMetaAudioTranscript => 'audio avec transcription';

  @override
  String get wellMetaChairOption => 'option sur chaise';

  @override
  String get wellMetaEyesOpen => 'yeux ouverts';

  @override
  String get wellFormatReadShort => 'Lecture';

  @override
  String get wellBadgeChairOption => 'Option sur chaise';

  @override
  String get wellBadgeEyesOpen => 'Yeux ouverts';

  @override
  String get wellBadgeEyesOpenOption => 'Option yeux ouverts';

  @override
  String get wellBadgeCaptions => 'Sous-titres';

  @override
  String get wellBadgeTranscript => 'Transcription';

  @override
  String wellTileSemantic(String label, String caption) {
    return '$label. $caption';
  }

  @override
  String get wellTileYogaCaption => 'Mouvements doux, options sur chaise';

  @override
  String get wellTileMeditationCaption => 'Options yeux ouverts partout';

  @override
  String get wellTileBreathingCaption => 'Rythme doux, sans rétention';

  @override
  String get wellTileSleepCaption => 'Détente et ancrage';

  @override
  String wellSuggestedBecause(String reason) {
    return 'Suggéré parce que : $reason';
  }

  @override
  String get wellFootnote =>
      'Les pratiques de bien-être accompagnent le bien-être général. Elles ne soignent aucune maladie et ne remplacent pas un suivi professionnel.';

  @override
  String get wellNothingSaved => 'Rien d’enregistré pour l’instant';

  @override
  String get wellNothingSavedBody =>
      'Touchez le marque-page sur n’importe quelle séance pour la garder ici.';

  @override
  String get wellPause => 'Pause';

  @override
  String get wellPlay => 'Lecture';

  @override
  String wellTimeOf(String position, String total) {
    return '$position sur $total';
  }

  @override
  String get wellStopWhenever => 'Arrêtez quand vous en avez besoin';

  @override
  String get wellUnsafeHelp =>
      'Si vous ne vous sentez pas en sécurité ou êtes submergé·e, vous pouvez obtenir de l’aide tout de suite. C’est toujours gratuit.';

  @override
  String get wellStopSession => 'Arrêter la séance';

  @override
  String get wellGetHelpNow => 'Obtenir de l’aide';

  @override
  String get wellClose => 'Fermer';

  @override
  String get wellOpenPracticeFailed => 'Impossible d’ouvrir cette pratique';

  @override
  String get wellLoadingPractice => 'Chargement de la pratique';

  @override
  String get wellAllDoneToday => 'Tout est fait pour aujourd’hui';

  @override
  String wellMinLeftToday(int minutes) {
    return 'Environ $minutes min restantes aujourd’hui';
  }

  @override
  String get wellNothingElsePlanned => 'Rien d’autre de prévu aujourd’hui';

  @override
  String get wellMinimumDay => 'Journée minimum';

  @override
  String get wellMinimumDayDesc =>
      'Garde une seule activité courte. Votre semaine reste intacte.';

  @override
  String get wellMinimumDayOn =>
      'Aujourd’hui, il ne reste qu’une courte activité';

  @override
  String get wellMinimumDayOff => 'Votre programme complet est de retour';

  @override
  String get wellMetaAudio => 'audio';

  @override
  String wellMarkDone(String title) {
    return 'Marquer comme faite : $title';
  }

  @override
  String wellMarkNotDone(String title) {
    return 'Marquer comme non faite : $title';
  }

  @override
  String wellItemSemantic(String title, String meta) {
    return '$title, $meta';
  }

  @override
  String wellItemSemanticSkipped(String title, String meta) {
    return '$title, $meta, passée pour aujourd’hui';
  }

  @override
  String get wellSkippedTomorrowFresh =>
      'Passée pour aujourd’hui · demain, on repart de zéro';

  @override
  String get wellUndo => 'Annuler';

  @override
  String wellUndoSkip(String title) {
    return 'Ne plus passer : $title';
  }

  @override
  String get wellReplaceOrSkip => 'Remplacer ou passer';

  @override
  String get wellSwapAudioOnly => 'audio seul';

  @override
  String get wellSwapSimilar => 'effet apaisant similaire';

  @override
  String wellSwapSheetIntro(String slot, int minutes) {
    return '$slot · $minutes min. Pas l’envie aujourd’hui ?';
  }

  @override
  String wellSwapFor(String title) {
    return 'Remplacer par $title';
  }

  @override
  String wellSwappedFor(String title) {
    return 'Remplacée par $title';
  }

  @override
  String get wellSkipForToday => 'Passer pour aujourd’hui';

  @override
  String get wellSkipForTodayDesc =>
      'Pas de série à briser. Demain, on repart de zéro.';

  @override
  String get wellSkippedToast => 'Passée pour aujourd’hui. Rien n’est perdu.';

  @override
  String get wellEditWholeRoutine => 'Modifier toute la routine';

  @override
  String wellChooseFor(String slot) {
    return 'Choisir pour ce moment : $slot';
  }

  @override
  String get wellLoadOptionsFailed => 'Impossible de charger les options';

  @override
  String get wellNothingSuitsSlot =>
      'Rien ne convient à ce créneau pour le moment';

  @override
  String get wellLeavingFreeFine => 'Le laisser libre, c’est très bien.';

  @override
  String wellLeaveSlotFree(String slot) {
    return 'Laisser libre : $slot';
  }

  @override
  String get wellSlotIntentMorning =>
      'Matin · 3 à 10 min. Un début réaliste avec un peu de mouvement.';

  @override
  String get wellSlotIntentMidday =>
      'Midi · 2 à 5 min. Une pause qui s’intègre au travail.';

  @override
  String get wellSlotIntentAfternoon =>
      'Après-midi · 5 à 15 min. Quelque chose d’actif ou qui a du sens.';

  @override
  String get wellSlotIntentEvening =>
      'Soir · 5 à 15 min. Une transition douce pour sortir de la journée.';

  @override
  String get wellSlotIntentBeforeSleep =>
      'Avant de dormir · 3 à 10 min. Pour un coucher régulier.';

  @override
  String wellAddSomethingFor(String slot) {
    return 'Ajouter quelque chose : $slot';
  }

  @override
  String get wellFreeSlotFine =>
      'Facultatif. Un créneau libre, c’est très bien.';

  @override
  String get wellChange => 'Modifier';

  @override
  String wellChangeSlotActivity(String slot) {
    return 'Modifier l’activité : $slot';
  }

  @override
  String wellRemoveFromSlot(String slot) {
    return 'Retirer de ce créneau : $slot';
  }

  @override
  String wellSlotNowFree(String slot) {
    return 'Créneau libéré : $slot';
  }

  @override
  String get wellLighterDay => 'Une journée plus légère';

  @override
  String get wellLighterDayBody =>
      'Le reste du programme du jour est en pause, pas perdu. Désactivez cette option quand vous voulez.';

  @override
  String get wellTodayDone => 'Et voilà pour aujourd’hui';

  @override
  String get wellRestIsPlan => 'Le repos fait aussi partie du programme.';

  @override
  String get wellHowPlanned => 'Comment la journée a été prévue';

  @override
  String get wellHowPlannedGoals =>
      'D’après vos objectifs : des soirées plus sereines et moins de stress au quotidien.';

  @override
  String get wellHowPlannedTime =>
      'Adapté au temps dont vous disposez en semaine, selon vos réponses.';

  @override
  String get wellHowPlannedRatings =>
      'Façonné par ce que vous avez trouvé utile, avec moins de ce qui ne l’était pas.';

  @override
  String get wellHowPlannedNoStreak =>
      'Passer une activité ne compte jamais contre vous. Il n’y a pas de série à briser.';

  @override
  String get wellTonight => 'Ce soir';

  @override
  String get wellTonightWindDownOn => 'Ce soir · détente activée';

  @override
  String get wellTakeItSlowly => 'Prenez votre temps';

  @override
  String wellWindDownStartsAt(String time) {
    return 'La détente commence à $time';
  }

  @override
  String get wellWindDownOnBody =>
      'Lumière tamisée, téléphone en silence. Commencez le scan corporel quand vous êtes prêt·e, ou reposez-vous simplement.';

  @override
  String wellWindDownPlanBody(int minutes, String time) {
    return 'Environ $minutes minutes, pour éteindre la lumière à $time.';
  }

  @override
  String get wellBeginBodyScan => 'Commencer le scan corporel';

  @override
  String get wellEndWindDown => 'Terminer la détente';

  @override
  String get wellStartWindDownNow => 'Commencer la détente maintenant';

  @override
  String get wellWindDownChecklist => 'Liste pour la détente';

  @override
  String get wellHowDidYouSleep => 'Comment avez-vous dormi ?';

  @override
  String get wellLastNight => 'La nuit dernière';

  @override
  String wellHoursMinutes(int hours, String minutes) {
    return '$hours h $minutes';
  }

  @override
  String get wellLoadSleepWeekFailed =>
      'Impossible de charger votre semaine de sommeil';

  @override
  String get wellRateFewNights =>
      'Notez quelques nuits et votre semaine s’affichera ici.';

  @override
  String wellSleepWeekSemantic(String low, String high) {
    return 'Sommeil cette semaine, entre $low et $high par nuit';
  }

  @override
  String wellSleepAverage(String average) {
    return 'Moyenne cette semaine : $average, d’après vos propres bilans.';
  }

  @override
  String get wellSteadyBedtimeFallback => 'Pourquoi un coucher régulier aide';

  @override
  String wellMinRead(int minutes) {
    return '$minutes min de lecture';
  }

  @override
  String get wellPoorSleepTitle => 'Si le mauvais sommeil persiste';

  @override
  String get wellPoorSleepBody =>
      'Quand les difficultés de sommeil durent des semaines ou pèsent sur vos journées, un·e professionnel·le peut vous aider à en comprendre la cause. Ces pratiques soutiennent une routine ; elles ne soignent pas l’insomnie.';

  @override
  String get wellFindHelp => 'Trouver de l’aide';

  @override
  String get wellWindDownReminder =>
      'Un petit rappel 20 minutes avant d’éteindre la lumière. Il reste discret et ne se répète jamais.';

  @override
  String wellStartAt(String time) {
    return 'Début à $time';
  }

  @override
  String wellLightsOutAt(String time) {
    return 'Extinction à $time';
  }

  @override
  String get wellBreatheIn => 'Inspirez';

  @override
  String get wellBreatheOut => 'Expirez';

  @override
  String get wellBreatheRest => 'Pause';

  @override
  String get wellPaused => 'En pause';

  @override
  String get wellSlower => 'Plus lent';

  @override
  String get wellFaster => 'Plus rapide';

  @override
  String wellPaceSemantic(int inhale, int exhale) {
    return 'Votre rythme : inspiration $inhale secondes, expiration $exhale secondes';
  }

  @override
  String get wellYourPace => 'Votre rythme';

  @override
  String get wellResume => 'Reprendre';

  @override
  String get wellFinish => 'Terminer';

  @override
  String get wellLightHeaded =>
      'La tête vous tourne ? Arrêtez et respirez normalement.';

  @override
  String get wellTryGrounding => 'Essayer plutôt l’ancrage';

  @override
  String get wellStopAndClose => 'Arrêter et fermer';

  @override
  String get wellSafetyInfo => 'Informations de sécurité';

  @override
  String get wellBreathStopInfo =>
      'Gardez une respiration douce et ne la retenez jamais. Si vous avez des vertiges, la tête qui tourne, le souffle court, un sentiment de panique ou plus de détresse, arrêtez et respirez normalement.';

  @override
  String wellBreathHowReduced(String inCue, String outCue) {
    return 'Inspirez pendant le décompte « $inCue », et expirez sur « $outCue ». Par le nez si c’est confortable.';
  }

  @override
  String get wellBreathHow =>
      'Inspirez quand le cercle grandit, expirez quand il rétrécit. Respirez par le nez si c’est confortable.';

  @override
  String get wellTranscript => 'Transcription';

  @override
  String get wellSleepTimer => 'Minuteur de sommeil';

  @override
  String get wellSleepTimerOff => 'Désactivé · lecture jusqu’à la fin';

  @override
  String wellPauseAfter(int minutes) {
    return 'Pause après $minutes min';
  }

  @override
  String get wellCloseSession => 'Fermer la séance';

  @override
  String get wellCaptionsOn => 'Sous-titres activés';

  @override
  String get wellCaptionsOff => 'Sous-titres désactivés';

  @override
  String get wellClosePlayer => 'Fermer le lecteur';

  @override
  String wellSleepTimerSet(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Minuteur de sommeil, $minutes minutes',
      one: 'Minuteur de sommeil, $minutes minute',
    );
    return '$_temp0';
  }

  @override
  String wellPoseOf(int current, int total) {
    return 'Posture $current sur $total';
  }

  @override
  String wellStageOf(int current, int total) {
    return 'Étape $current sur $total';
  }

  @override
  String wellSeated(String line) {
    return 'Assis·e : $line';
  }

  @override
  String get wellBack10 => 'Reculer de 10 secondes';

  @override
  String get wellForward10 => 'Avancer de 10 secondes';

  @override
  String get wellStandingVersion => 'Version debout';

  @override
  String get wellChairVersion => 'Version sur chaise';

  @override
  String get wellNextPose => 'Posture suivante';

  @override
  String get wellBackgroundSound => 'Son d’ambiance';

  @override
  String get wellBackgroundSoundOn => 'Son d’ambiance activé';

  @override
  String get wellBackgroundSoundOff => 'Son d’ambiance désactivé';

  @override
  String wellPlaybackSpeed(String speed) {
    return 'Vitesse de lecture $speed';
  }

  @override
  String get wellSafetyWhenStop => 'Sécurité : quand arrêter';

  @override
  String get wellPainDizziness => 'Douleur, vertiges ou détresse ?';

  @override
  String get wellStopAnyTime => 'Arrêtez à tout moment';

  @override
  String get wellHideTranscript => 'Masquer la transcription';

  @override
  String wellVideoSemantic(String title) {
    return 'Vidéo : $title';
  }

  @override
  String wellVideoChairSemantic(String title) {
    return 'Vidéo : $title, version sur chaise';
  }

  @override
  String wellTranscriptLineSemantic(String time, String title, String line) {
    return '$time, $title. $line';
  }

  @override
  String get wellRestWell => 'Reposez-vous bien';

  @override
  String get wellNicelyDone => 'Bien joué';

  @override
  String get wellAnyPracticeCounts => 'Chaque pratique compte.';

  @override
  String get wellEverythingToday => 'C’est tout pour aujourd’hui.';

  @override
  String wellProgressToday(String done, String total) {
    return 'Cela fait $done sur $total pour aujourd’hui.';
  }

  @override
  String wellNumberWord(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'aucune',
      '1': 'une',
      '2': 'deux',
      '3': 'trois',
      '4': 'quatre',
      '5': 'cinq',
      '6': 'six',
      '7': 'sept',
      '8': 'huit',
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
    return '$title · $minutes min. $progress Rien d’autre à faire ce soir.';
  }

  @override
  String get wellStoppingFine => 'Arrêter, c’est toujours bien';

  @override
  String wellPractisedFor(int minutes) {
    return 'Vous avez pratiqué $minutes min. Ça compte quand même, si vous le souhaitez.';
  }

  @override
  String get wellListeningIsPractice =>
      'Écouter ce dont vous avez besoin fait partie de la pratique.';

  @override
  String get wellCountItToday => 'La compter pour aujourd’hui';

  @override
  String get wellBackToToday => 'Retour à aujourd’hui';

  @override
  String get wellTalkWithCompanion => 'En parler avec le compagnon';

  @override
  String get wellFeedbackPrompt =>
      'Votre réponse oriente nos prochaines suggestions.';

  @override
  String get wellFeedbackHelpfulReply =>
      'Merci. Nous vous en proposerons d’autres comme celle-ci.';

  @override
  String get wellFeedbackNotHelpfulReply =>
      'Merci de nous le dire. Nous la proposerons moins souvent et essaierons autre chose.';

  @override
  String get wellFeedbackUncomfortableReply =>
      'Merci de nous l’avoir dit. Nous ne vous la proposerons plus. Vous n’avez jamais à forcer malgré l’inconfort.';

  @override
  String get wellGentlerOption => 'Une option plus douce';

  @override
  String get wellHowDidThatFeel => 'Comment vous êtes-vous senti·e ?';

  @override
  String get wellFeedbackNotSaved =>
      'Votre réponse n’a pas été enregistrée. Réessayez dans un instant.';

  @override
  String get wellWorseReply =>
      'Nous sommes désolés que cela ait rendu les choses plus difficiles. Nous ne vous la proposerons plus. Si ce ressenti persiste, en parler à quelqu’un peut aider.';

  @override
  String get wellTalkItThrough => 'En parler';

  @override
  String get wellTalkItThroughSub => 'Compagnon IA · pas un·e clinicien·ne';

  @override
  String get wellFindProfessional => 'Trouver un·e professionnel·le';

  @override
  String get wellFindProfessionalSub =>
      'Conseiller·ères et psychologues disponibles cette semaine';

  @override
  String get wellNeedHelpNow => 'Besoin d’aide tout de suite ?';

  @override
  String get wellNeedHelpNowSub =>
      'Un soutien gratuit et immédiat, à tout moment';

  @override
  String get wellMettafyDisclaimer =>
      'Mettafy accompagne le bien-être. Mettafy ne pose pas de diagnostic et ne soigne pas.';

  @override
  String get wellFeelNow => 'Comment vous sentez-vous maintenant ?';

  @override
  String wellFeelBefore(String mood) {
    return 'Avant, vous aviez dit : $mood.';
  }

  @override
  String wellFeelUp(String before, String after) {
    return 'De $before à $after.';
  }

  @override
  String get wellFeelUpBody =>
      'Quelques minutes ont fait une différence aujourd’hui. Ça vous appartient.';

  @override
  String get wellFeelSame =>
      'Votre humeur est restée stable. Prendre ce temps compte, quel que soit le ressenti.';

  @override
  String get wellFeelLow =>
      'Merci pour votre sincérité. Certains jours sont lourds, et vous n’avez pas à les traverser sans soutien.';

  @override
  String get wellFeelThanks =>
      'Merci. Cela aide Mettafy à comprendre ce qui vous fait du bien.';

  @override
  String get wellNewStar => 'Une nouvelle étoile dans votre ciel';
}
