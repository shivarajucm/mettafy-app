// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for Swahili (`sw`).
class L10nSw extends L10n {
  L10nSw([String locale = 'sw']) : super(locale);

  @override
  String get accountRestoreTitle => 'Ungependa kurejesha akaunti yako?';

  @override
  String get accountRestoreBody =>
      'Akaunti hii ilifutwa. Kila kitu ndani yake kimehifadhiwa salama na kinaweza kurudi sasa, kama ulivyokiacha.';

  @override
  String get accountRestoreAction => 'Rejesha akaunti yangu';

  @override
  String get accountRestoreNotNow => 'Si sasa';

  @override
  String get accountRestoreDeclined =>
      'Akaunti yako itabaki imefutwa. Ili ifutwe kabisa, wasiliana nasi.';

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
  String get assessScaleOftenNotAtAll => 'Hata kidogo';

  @override
  String get assessScaleOftenRarely => 'Mara chache';

  @override
  String get assessScaleOftenSometimes => 'Wakati mwingine';

  @override
  String get assessScaleOftenOften => 'Mara nyingi';

  @override
  String get assessScaleOftenMostOfTheTime => 'Karibu kila wakati';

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
      'Hisia huweka mwelekeo wa siku nyingi. Kuuliza kuhusu nyakati nzuri na ngumu pamoja kunatoa picha ya haki zaidi kuliko moja peke yake.';

  @override
  String get assessWbWhySleep =>
      'Usingizi huathiri nguvu, hisia na umakini. Majibu yako yanatusaidia kupendekeza shughuli sahihi za kupumzika jioni.';

  @override
  String get assessWbWhyStress =>
      'Msongo usioisha huelekea kujitokeza kwenye usingizi na hisia. Hili linatusaidia kuona kama unaongezeka.';

  @override
  String get assessWbWhyConnection =>
      'Kujisikia kuwa karibu na wengine ni mojawapo ya kinga kubwa zaidi za ustawi.';

  @override
  String get assessInsWellbeingTitle => 'Tathmini ya ustawi';

  @override
  String get assessStemTwoWeeks => 'Katika wiki mbili zilizopita';

  @override
  String get assessInsWellbeingSummary =>
      'Mtazamo mpana wa maeneo manne ya kila siku: hisia, usingizi, msongo na uhusiano na wengine. Inaonyesha maeneo yanayoenda vizuri na yale yanayoweza kustahili kuangaliwa, pamoja na mapendekezo kwa kila moja.';

  @override
  String get assessInsWellbeingConcern => 'eneo moja au zaidi';

  @override
  String get assessInsWellbeingWhy =>
      'Tathmini hii inaangalia maeneo ya kila siku ili mpango wako uzingatie kile kilicho muhimu zaidi kwako sasa hivi.';

  @override
  String get assessWbQ1 =>
      'Ni mara ngapi umejisikia mchangamfu na mwenye furaha?';

  @override
  String get assessWbQ2 =>
      'Ni mara ngapi umejisikia chini, bila hisia au mwenye huzuni?';

  @override
  String get assessWbQ3 =>
      'Ni mara ngapi umefurahia mambo unayopenda kufanya kwa kawaida?';

  @override
  String get assessWbQ4 =>
      'Ni mara ngapi umejisikia na matumaini kuhusu siku zijazo?';

  @override
  String get assessWbQ5 => 'Ni mara ngapi umeamka ukijisikia umepumzika?';

  @override
  String get assessWbQ6 =>
      'Ni mara ngapi imekuwa vigumu kupata usingizi au kuendelea kulala?';

  @override
  String get assessWbQ7 =>
      'Ni mara ngapi umejisikia usingizi au kuchoka sana wakati wa mchana?';

  @override
  String get assessWbQ8 =>
      'Ni mara ngapi umeshika muda wa kulala ulio wa kawaida kiasi?';

  @override
  String get assessWbQ9 =>
      'Ni mara ngapi umejisikia mwenye wasiwasi au usiyeweza kutuliza akili?';

  @override
  String get assessWbQ10 =>
      'Ni mara ngapi umejisikia unaweza kukabiliana na yale siku ilikudai?';

  @override
  String get assessWbQ11 =>
      'Ni mara ngapi umejisikia mwenye kukereka au hasira za haraka?';

  @override
  String get assessWbQ12 =>
      'Ni mara ngapi umekuwa na muda uliohisi kuwa wako mwenyewe?';

  @override
  String get assessWbQ13 =>
      'Ni mara ngapi umejisikia karibu na watu wanaokuzunguka?';

  @override
  String get assessWbQ14 => 'Ni mara ngapi umejisikia mpweke au umetengwa?';

  @override
  String get assessWbQ15 =>
      'Ni mara ngapi umekuwa na mtu wa kuzungumza naye ulipohitaji?';

  @override
  String get assessWbQ16 =>
      'Ni mara ngapi umetaka kujitenga zaidi kuliko kawaida?';

  @override
  String get assessInsPhq9Title => 'Tathmini ya hisia';

  @override
  String get assessInsPhq9Summary =>
      'Inaangalia ni mara ngapi hisia za chini, uchovu na kupoteza hamu vimekuwa vikikuzuia. Inakupa kiwango, pamoja na maelezo, na mapendekezo ya hatua zinazofuata.';

  @override
  String get assessInsPhq9Concern => 'hisia za chini';

  @override
  String get assessInsPhq9Why =>
      'Maswali haya ni sehemu ya uchunguzi wa hisia unaotumika sana. Kwa pamoja yanaonyesha jinsi hisia za chini zimekuwa zikiathiri maisha ya kila siku.';

  @override
  String get assessInsPhq9Topic1 => 'Hamu au furaha katika kufanya mambo';

  @override
  String get assessInsPhq9Topic2 => 'Kujisikia chini au bila matumaini';

  @override
  String get assessInsPhq9Topic3 => 'Usingizi: kidogo mno au mwingi mno';

  @override
  String get assessInsPhq9Topic4 => 'Uchovu au kuwa na nguvu kidogo';

  @override
  String get assessInsPhq9Topic5 => 'Hamu ya kula: kidogo mno au nyingi mno';

  @override
  String get assessInsPhq9Topic6 => 'Jinsi umekuwa ukijiona mwenyewe';

  @override
  String get assessInsPhq9Topic7 => 'Kuzingatia mambo ya kila siku';

  @override
  String get assessInsPhq9Topic8 =>
      'Kusogea au kuzungumza polepole zaidi, au kujisikia kutotulia';

  @override
  String get assessInsPhq9Topic9 =>
      'Mawazo kwamba ingekuwa bora usingekuwepo, au ya kujiumiza';

  @override
  String get assessInsGad7Title => 'Tathmini ya wasiwasi';

  @override
  String get assessInsGad7Summary =>
      'Inaangalia ni mara ngapi wasiwasi, woga na kutotulia vimekuwa vikikuzuia. Inakupa kiwango, pamoja na maelezo, na mapendekezo ya hatua zinazofuata.';

  @override
  String get assessInsGad7Concern => 'wasiwasi na woga';

  @override
  String get assessInsGad7Why =>
      'Maswali haya ni sehemu ya uchunguzi wa wasiwasi unaotumika sana. Yanaonyesha jinsi wasiwasi umekuwa ukiathiri maisha ya kila siku.';

  @override
  String get assessInsGad7Topic1 => 'Kujisikia na woga au kutotulia';

  @override
  String get assessInsGad7Topic2 => 'Kuweza kuacha au kudhibiti wasiwasi';

  @override
  String get assessInsGad7Topic3 =>
      'Kuwa na wasiwasi kuhusu mambo mengi tofauti';

  @override
  String get assessInsGad7Topic4 => 'Shida ya kupumzika';

  @override
  String get assessInsGad7Topic5 =>
      'Kutotulia kiasi kwamba ni vigumu kukaa kimya';

  @override
  String get assessInsGad7Topic6 => 'Kukasirika au kukereka kwa urahisi';

  @override
  String get assessInsGad7Topic7 =>
      'Kuhisi kana kwamba jambo baya sana linaweza kutokea';

  @override
  String get assessInsPss10Title => 'Tathmini ya msongo';

  @override
  String get assessStemLastMonth => 'Katika mwezi uliopita';

  @override
  String get assessInsPss10Summary =>
      'Inaangalia jinsi maisha yamekuwa yakionekana yasiyotabirika, yasiyodhibitika na yenye mzigo mkubwa hivi karibuni. Inapima msongo unaouhisi, si ugonjwa.';

  @override
  String get assessInsPss10Concern => 'msongo';

  @override
  String get assessInsPss10Why =>
      'Maswali haya yanapima jinsi maisha yamekuwa yakikuletea msongo, jambo ambalo ni tofauti na wingi wa mambo yanayoendelea.';

  @override
  String get assessInsPss10Topic1 => 'Kusumbuliwa na jambo lisilotarajiwa';

  @override
  String get assessInsPss10Topic2 => 'Kujisikia huwezi kudhibiti mambo muhimu';

  @override
  String get assessInsPss10Topic3 => 'Kujisikia na woga na msongo';

  @override
  String get assessInsPss10Topic4 =>
      'Kujiamini katika kushughulikia matatizo binafsi';

  @override
  String get assessInsPss10Topic5 => 'Kuhisi mambo yanaenda unavyotaka';

  @override
  String get assessInsPss10Topic6 =>
      'Kujisikia huwezi kukabiliana na kila kitu';

  @override
  String get assessInsPss10Topic7 => 'Kuweza kudhibiti kero';

  @override
  String get assessInsPss10Topic8 => 'Kuhisi una udhibiti wa mambo';

  @override
  String get assessInsPss10Topic9 =>
      'Kukasirishwa na mambo yaliyo nje ya uwezo wako';

  @override
  String get assessInsPss10Topic10 => 'Magumu kurundikana kupita kiasi';

  @override
  String get assessInsIsiTitle => 'Tathmini ya usingizi';

  @override
  String get assessInsIsiSummary =>
      'Inaangalia kupata usingizi, kuendelea kulala, kuamka mapema na jinsi usingizi unavyoathiri siku zako. Inakupa kiwango na mapendekezo kwa usiku bora zaidi.';

  @override
  String get assessInsIsiConcern => 'ugumu wa kulala';

  @override
  String get assessInsIsiWhy =>
      'Maswali haya ni sehemu ya uchunguzi wa usingizi unaotumika sana. Yanaonyesha jinsi usingizi umekuwa ukiathiri siku zako.';

  @override
  String get assessInsIsiTopic1 => 'Ugumu wa kupata usingizi';

  @override
  String get assessInsIsiTopic2 => 'Ugumu wa kuendelea kulala';

  @override
  String get assessInsIsiTopic3 => 'Kuamka mapema mno';

  @override
  String get assessInsIsiTopic4 => 'Kuridhika na usingizi wako wa sasa';

  @override
  String get assessInsIsiTopic5 =>
      'Jinsi matatizo ya usingizi yanavyoonekana kwa wengine';

  @override
  String get assessInsIsiTopic6 => 'Wasiwasi au dhiki kuhusu usingizi wako';

  @override
  String get assessInsIsiTopic7 =>
      'Jinsi usingizi unavyoathiri shughuli zako za kila siku';

  @override
  String get assessInsBrsTitle => 'Tathmini ya ustahimilivu';

  @override
  String get assessStemInGeneral => 'Ukijifikiria kwa ujumla';

  @override
  String get assessInsBrsSummary =>
      'Inaangalia jinsi unavyoelekea kurudi katika hali baada ya nyakati ngumu. Inaeleza nguvu unayoweza kujenga, si udhaifu.';

  @override
  String get assessInsBrsConcern => 'kurudi katika hali baada ya nyakati ngumu';

  @override
  String get assessInsBrsWhy =>
      'Kujua jinsi unavyopona kwa kawaida baada ya vikwazo kunatusaidia kupendekeza mazoezi yanayojenga juu ya kile kinachofanya kazi tayari.';

  @override
  String get assessInsBrsTopic1 =>
      'Kurudi katika hali haraka baada ya nyakati ngumu';

  @override
  String get assessInsBrsTopic2 => 'Kupata ugumu kupitia matukio yenye msongo';

  @override
  String get assessInsBrsTopic3 => 'Kupona baada ya tukio lenye msongo';

  @override
  String get assessInsBrsTopic4 =>
      'Kupata ugumu kurudi katika hali jambo baya linapotokea';

  @override
  String get assessInsBrsTopic5 => 'Kuvuka nyakati ngumu';

  @override
  String get assessInsBrsTopic6 => 'Kuchukua muda mrefu kushinda vikwazo';

  @override
  String get assessInsUcla3Title => 'Tathmini ya upweke';

  @override
  String get assessStemHowOftenFeel => 'How often do you feel';

  @override
  String get assessInsUcla3Summary =>
      'Maswali matatu mafupi kuhusu kujisikia kuwa karibu na wengine. Upweke ni wa kawaida na unaweza kubadilika.';

  @override
  String get assessInsUcla3Concern => 'kujisikia kutengana na wengine';

  @override
  String get assessInsUcla3Why =>
      'Kujisikia kutengana na wengine huathiri usingizi, hisia na msongo. Maswali matatu yanatosha kuona kama linastahili kuangaliwa.';

  @override
  String get assessInsUcla3Topic1 => 'Kukosa urafiki';

  @override
  String get assessInsUcla3Topic2 => 'Kujisikia umetengwa';

  @override
  String get assessInsUcla3Topic3 => 'Kujisikia mbali na wengine';

  @override
  String get assessInsWho5Title => 'Kipimo cha ustawi';

  @override
  String get assessInsWho5ShortTitle => 'Kipimo cha ustawi';

  @override
  String get assessInsWho5Summary =>
      'Maswali matano mafupi kuhusu ustawi chanya: hisia, utulivu, nguvu, mapumziko na hamu. Majibu ya juu yanamaanisha ustawi bora.';

  @override
  String get assessInsWho5Concern => 'ustawi wa chini';

  @override
  String get assessInsWho5Why =>
      'Hiki ni kipimo kifupi cha ustawi chanya kinachotumika sana.';

  @override
  String get assessInsWho5Topic1 => 'Kujisikia mchangamfu na mwenye furaha';

  @override
  String get assessInsWho5Topic2 => 'Kujisikia mtulivu na mwenye amani';

  @override
  String get assessInsWho5Topic3 => 'Kujisikia mwenye bidii na nguvu';

  @override
  String get assessInsWho5Topic4 => 'Kuamka ukiwa mchangamfu na umepumzika';

  @override
  String get assessInsWho5Topic5 =>
      'Maisha ya kila siku yaliyojaa mambo yanayokuvutia';

  @override
  String get assessInsAsrsTitle => 'Tathmini ya umakini';

  @override
  String get assessInsAsrsSummary =>
      'Inaangalia umakini na kutotulia katika maisha ya kila siku.';

  @override
  String get assessInsAsrsConcern => 'umakini';

  @override
  String get assessInsPcptsd5Title => 'Tathmini inayohusiana na kiwewe';

  @override
  String get assessInsPcptsd5Summary =>
      'Inaangalia jinsi tukio gumu la zamani linavyoweza bado kukuathiri.';

  @override
  String get assessInsPcptsd5Concern => 'tukio gumu';

  @override
  String get assessInsMdqTitle => 'Tathmini ya mabadiliko ya hisia';

  @override
  String get assessInsMdqSummary =>
      'Inaangalia vipindi vya nguvu au hisia za juu isivyo kawaida.';

  @override
  String get assessInsMdqConcern => 'mabadiliko ya hisia';

  @override
  String get assessAreaWellbeing => 'Ustawi';

  @override
  String get assessAreaMood => 'Hisia';

  @override
  String get assessAreaAnxiety => 'Wasiwasi';

  @override
  String get assessAreaStress => 'Msongo';

  @override
  String get assessAreaSleep => 'Usingizi';

  @override
  String get assessAreaResilience => 'Ustahimilivu';

  @override
  String get assessAreaLoneliness => 'Upweke';

  @override
  String get assessAreaFocused => 'Maalum';

  @override
  String get assessDomainMood => 'Hisia';

  @override
  String get assessDomainSleep => 'Usingizi';

  @override
  String get assessDomainStress => 'Msongo';

  @override
  String get assessDomainConnection => 'Uhusiano';

  @override
  String get assessTimeframeTwoWeeks => 'Wiki mbili zilizopita';

  @override
  String get assessTimeframeMonth => 'Mwezi uliopita';

  @override
  String get assessTimeframeSixMonths => 'Miezi sita iliyopita';

  @override
  String get assessTimeframeGeneral => 'Kwa ujumla';

  @override
  String get assessTimeframeEver => 'Wakati wowote maishani';

  @override
  String get assessBandTypical => 'Kawaida';

  @override
  String get assessBandSomewhatElevated => 'Juu kiasi';

  @override
  String get assessBandElevated => 'Juu';

  @override
  String get assessBandTypicalLower => 'kawaida';

  @override
  String get assessBandSomewhatElevatedLower => 'juu kiasi';

  @override
  String get assessBandElevatedLower => 'juu';

  @override
  String assessBandSentence(String band) {
    return 'Matokeo yako yako katika sehemu ya $band ya kiwango';
  }

  @override
  String get assessWhenTwoWeeks => 'wiki mbili zilizopita';

  @override
  String get assessWhenMonth => 'mwezi uliopita';

  @override
  String get assessWhenGeneral => 'hali ilivyo kwa ujumla';

  @override
  String assessNotDiagnosisNote(String when) {
    return 'Haya ni matokeo ya uchunguzi, si utambuzi wa ugonjwa. Yanaakisi majibu yako kuhusu $when na yanaweza kubadilika.';
  }

  @override
  String get assessStepTalkTitle => 'Zungumza kuhusu hilo';

  @override
  String get assessStepTalkDetail => 'Na mwenzako wa AI, sasa';

  @override
  String get assessStepProTitle => 'Fikiria kuzungumza na mtaalamu';

  @override
  String get assessStepProDetail => 'Ona nani ana nafasi wiki hii';

  @override
  String get assessStepRemindTitle => 'Jitathmini tena baada ya wiki mbili';

  @override
  String get assessStepRemindDetail => 'Tutakukumbusha mara moja, kimyakimya';

  @override
  String get assessStepGentlerTitle => 'Utaratibu laini zaidi wiki hii';

  @override
  String get assessStepGentlerDetail =>
      'Vipindi vifupi zaidi, vilivyochaguliwa kwa siku za nguvu kidogo';

  @override
  String get assessStepRoutineTitle => 'Endelea na utaratibu wako';

  @override
  String get assessStepRoutineReady => 'Mpango wako wa leo uko tayari';

  @override
  String assessStepRoutineProgress(int done, int total) {
    return 'Leo: $done kati ya $total zimekamilika';
  }

  @override
  String get assessIncompleteHeadline => 'Tathmini hii bado haijakamilika';

  @override
  String assessIncompleteBody(int answered, int total) {
    return 'Umejibu maswali $answered kati ya $total. Hatuonyeshi matokeo kutokana na majibu yasiyokamilika, kwa sababu yanaweza kupotosha.';
  }

  @override
  String get assessIncompleteNextLabel => 'Chaguo zako';

  @override
  String assessResumeFromQuestion(int number) {
    return 'Endelea kutoka swali la $number';
  }

  @override
  String assessMinutesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zimebaki takriban dakika $count',
      one: 'Imebaki takriban dakika moja',
    );
    return '$_temp0';
  }

  @override
  String get assessStartAgain => 'Anza upya';

  @override
  String get assessStartAgainFresh => 'Anza kutoka swali la kwanza';

  @override
  String assessStartAgainClears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Inafuta majibu yako $count yaliyohifadhiwa',
      one: 'Inafuta jibu lako moja lililohifadhiwa',
    );
    return '$_temp0';
  }

  @override
  String get assessTypicalHeadline =>
      'Majibu yako yako katika kiwango cha kawaida';

  @override
  String get assessTypicalBody =>
      'Ikilinganishwa na watu wengi wanaofanya tathmini hii, majibu yako hayaonyeshi wasiwasi maalum kwa sasa. Mambo yakibadilika, unaweza kuifanya tena wakati wowote.';

  @override
  String get assessNextKeepGoing => 'Endelea hivyo';

  @override
  String get assessMildHeadline =>
      'Majibu yako yako katika kiwango cha juu kiasi';

  @override
  String assessMildBody(String concern, String when) {
    return 'Baadhi ya majibu yanaonyesha kwamba suala la $concern limekuwa likikuzuia mara kwa mara katika $when. Inafaa kulifuatilia, na mabadiliko madogo mara nyingi husaidia. Uchunguzi hauwezi kukuambia sababu.';
  }

  @override
  String get assessNextWhatYouCanDo => 'Unachoweza kufanya baadaye';

  @override
  String get assessElevatedHeadline =>
      'Majibu yako yako katika kiwango cha juu';

  @override
  String assessElevatedBody(String concern, String when) {
    return 'Majibu kadhaa yanaonyesha kwamba suala la $concern limekuwa likikuzuia katika $when. Hilo linastahili kuzingatiwa, na ni jambo la kawaida. Uchunguzi hauwezi kukuambia sababu.';
  }

  @override
  String get assessReviewHeadline => 'Inapendekezwa uonane na mtaalamu';

  @override
  String get assessReviewBody =>
      'Baadhi ya majibu yako yanaonyesha ingesaidia kuzungumza na mtaalamu aliyehitimu hivi karibuni. Huu si utambuzi wa ugonjwa. Ni mwaliko wa kuwa na mazungumzo ya kina na mtu aliyefunzwa kusaidia.';

  @override
  String get assessNextMeantime => 'Kwa sasa';

  @override
  String get assessStepBreathingResetTitle => 'Zoezi la kupumua la dakika tatu';

  @override
  String get assessStepBreathingResetDetail => 'Kwa sasa hivi';

  @override
  String get assessStepSleepTitle => 'Msaada wa usingizi';

  @override
  String get assessStepSleepDetail =>
      'Sauti za kupumzika na taratibu laini za usingizi';

  @override
  String get assessStepStressTitle => 'Kupumua kwa ajili ya msongo';

  @override
  String get assessStepStressDetail =>
      'Mazoezi mafupi yanayokusaidia kutuliza akili';

  @override
  String get assessStepTakeMoodCheck => 'Fanya tathmini ya hisia';

  @override
  String get assessStepTakeSleepCheck => 'Fanya tathmini ya usingizi';

  @override
  String get assessStepTakeStressCheck => 'Fanya tathmini ya msongo';

  @override
  String get assessStepTakeLonelinessCheck => 'Fanya tathmini ya upweke';

  @override
  String assessStepTakeCheckWhy(String area) {
    return 'Imependekezwa kwa sababu eneo la $area lilijitokeza';
  }

  @override
  String get assessAreasReviewBody =>
      'Maeneo kadhaa yanajitokeza kwa wakati mmoja. Mtaalamu aliyehitimu anaweza kukusaidia kuyaelewa. Huu si utambuzi wa ugonjwa. Ni mwaliko wa kuwa na mazungumzo ya kina na mtu aliyefunzwa kusaidia.';

  @override
  String get assessAreasTypicalBody =>
      'Katika hisia, usingizi, msongo na uhusiano, majibu yako hayaonyeshi wasiwasi maalum kwa sasa. Mambo yakibadilika, unaweza kuifanya tena wakati wowote.';

  @override
  String get assessAreasOneHeadline =>
      'Maeneo mengi yako katika kiwango cha kawaida';

  @override
  String assessAreasOneBody(String area) {
    return 'Eneo la $area linajitokeza kama eneo linalostahili kuangaliwa kidogo. Uchunguzi hauwezi kukuambia sababu, na mambo kama haya mara nyingi hubadilika.';
  }

  @override
  String get assessAreasSomeHeadline =>
      'Maeneo machache yanaweza kuhitaji kuangaliwa';

  @override
  String assessAreasSomeBody(String areas) {
    return 'Maeneo ya $areas yanajitokeza. Hilo ni la kawaida, na mabadiliko madogo katika moja mara nyingi husaidia mengine. Uchunguzi hauwezi kukuambia sababu.';
  }

  @override
  String assessListTwo(String first, String last) {
    return '$first na $last';
  }

  @override
  String get assessListSeparator => ', ';

  @override
  String get assessBadgeCompleted => 'Imekamilika';

  @override
  String get assessBadgeIncomplete => 'Haijakamilika';

  @override
  String get assessBadgeReview => 'Inapendekezwa kuonana na mtaalamu';

  @override
  String get assessErrorOffline => 'Huko nje ya mtandao au seva haipatikani.';

  @override
  String get assessErrorNoSession => 'Tathmini hii haiendelei tena.';

  @override
  String get assessToday => 'Leo';

  @override
  String get assessYesterday => 'Jana';

  @override
  String assessDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Siku $count zilizopita',
      one: 'Siku 1 iliyopita',
    );
    return '$_temp0';
  }

  @override
  String assessWeeksAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wiki $count zilizopita',
      one: 'Wiki 1 iliyopita',
    );
    return '$_temp0';
  }

  @override
  String assessMonthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Miezi $count iliyopita',
      one: 'Mwezi 1 uliopita',
    );
    return '$_temp0';
  }

  @override
  String assessQuestionsMeta(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Maswali $count',
      one: 'Swali 1',
    );
    return '$_temp0 · dak $minutes';
  }

  @override
  String assessQuestionsAboutMeta(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Maswali $count',
      one: 'Swali 1',
    );
    return '$_temp0 · takriban dak $minutes';
  }

  @override
  String assessQuestionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Maswali $count',
      one: 'Swali 1',
    );
    return '$_temp0';
  }

  @override
  String get assessStatusInProgress => 'Inaendelea';

  @override
  String get assessStatusNotStarted => 'Haijaanza';

  @override
  String get assessNotDiagnosisShort =>
      'Matokeo ya uchunguzi, si utambuzi wa ugonjwa.';

  @override
  String get assessOfflineTitle => 'Huko nje ya mtandao';

  @override
  String get assessOfflineBody =>
      'Majibu yako yamehifadhiwa kwenye kifaa hiki na yatasawazishwa utakaporudi mtandaoni.';

  @override
  String get assessRetry => 'Jaribu tena';

  @override
  String assessAnsweredOf(int done, int total) {
    return 'Umejibu $done kati ya $total';
  }

  @override
  String assessAnsweredOfSaved(int done, int total) {
    return 'Umejibu $done kati ya $total · majibu yako yamehifadhiwa kwa siku 7';
  }

  @override
  String get assessResume => 'Endelea';

  @override
  String assessResumeCheck(String check) {
    return 'Endelea na $check';
  }

  @override
  String assessSuggestedSemantic(String check, String reason) {
    return 'Imependekezwa: $check. $reason';
  }

  @override
  String get assessSuggestedNext => 'INAPENDEKEZWA IFUATAYO';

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
      'Uchunguzi wa umakini, unaohusiana na kiwewe na mwingine maalum hufunguka baada ya mazungumzo ya kwanza na mtaalamu.';

  @override
  String assessDomainNotEnoughSemantic(String area) {
    return '$area: hakuna majibu ya kutosha kusema';
  }

  @override
  String assessDomainBandSemantic(String area, String band) {
    return '$area: $band';
  }

  @override
  String get assessDomainNotEnough => 'Hakuna majibu ya kutosha';

  @override
  String get assessScreeningResultEyebrow => 'MATOKEO YA UCHUNGUZI';

  @override
  String get assessReviewCardTitle => 'Zungumza na mtaalamu hivi karibuni';

  @override
  String get assessReviewCardBody =>
      'Unaweza kushiriki matokeo haya unapoweka miadi, ili usilazimike kuyaeleza kuanzia mwanzo.';

  @override
  String get assessFindProfessional => 'Tafuta mtaalamu';

  @override
  String assessReviewCardCrisis(String crisisLine) {
    return 'Ikiwa hujisikii salama sasa hivi, wasiliana na huduma za dharura za eneo lako (112) au $crisisLine.';
  }

  @override
  String get assessGetHelpNow => 'Pata msaada sasa';

  @override
  String get assessRemindToast =>
      'Tutakukumbusha mara moja, baada ya wiki mbili';

  @override
  String get assessStartAgainTitle => 'Uanze upya?';

  @override
  String assessStartAgainBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Majibu yako $count yaliyohifadhiwa yatafutwa. Hili haliwezi kutenduliwa.',
      one:
          'Jibu lako moja lililohifadhiwa litafutwa. Hili haliwezi kutenduliwa.',
    );
    return '$_temp0';
  }

  @override
  String get assessKeepMyAnswers => 'Hifadhi majibu yangu';

  @override
  String assessSharedWith(String name) {
    return 'Imeshirikiwa na $name';
  }

  @override
  String get assessSharedBody =>
      'Wanaona matokeo haya, tarehe yake na toleo lake. Si majibu yako halisi.';

  @override
  String get assessStop => 'Acha';

  @override
  String get assessStopSharing => 'Acha kushiriki';

  @override
  String get assessSharingStopped => 'Kushiriki kumesitishwa';

  @override
  String get assessHowWorkedOut => 'Jinsi hili linavyokokotolewa';

  @override
  String get assessHowWorkedOutBody =>
      'Kila jibu lina thamani maalum. Tunazijumlisha kwa kutumia kanuni za alama zilizojaribiwa, kamwe si AI, na kuweka jumla katika mojawapo ya viwango vitatu. Majibu yaleyale hutoa matokeo yaleyale kila wakati.';

  @override
  String get assessHowCheck => 'Tathmini';

  @override
  String assessHowCheckValue(String check, String code) {
    return '$check ($code)';
  }

  @override
  String get assessHowInstrumentVersion => 'Toleo la kifaa';

  @override
  String get assessHowScoringVersion => 'Toleo la alama';

  @override
  String get assessHowWordingVersion => 'Toleo la maneno';

  @override
  String get assessHowYourTotal => 'Jumla yako';

  @override
  String assessHowTotalValue(int score, int min, int max) {
    return '$score (inawezekana $min hadi $max)';
  }

  @override
  String get assessHowYourScore => 'Alama yako';

  @override
  String assessHowAverageValue(String score, String min, String max) {
    return 'Wastani $score (inawezekana $min hadi $max)';
  }

  @override
  String assessHowPercentValue(String percent, int score, int max) {
    return '$percent% (jumla $score kati ya $max)';
  }

  @override
  String assessHowCountValue(int score, int max) {
    return 'Maswali $score kati ya $max ya uchunguzi yametimizwa';
  }

  @override
  String get assessHowSource => 'Chanzo';

  @override
  String get assessHowSkipped => 'Yaliyorukwa';

  @override
  String get assessHowCompleted => 'Ilikamilika';

  @override
  String get assessHowWorkedOutNote =>
      'Jumla peke yake haitumiki kamwe kutambua ugonjwa au kuamua matibabu. Ni mtaalamu aliyehitimu pekee anayeweza kufanya hivyo, kupitia mazungumzo ya kina.';

  @override
  String get assessShareTitle => 'Shiriki au pakua';

  @override
  String assessShareWith(String name) {
    return 'Shiriki na $name';
  }

  @override
  String get assessYourProfessional => 'mtaalamu wako';

  @override
  String get assessShareBeforeConsultation => 'Kabla ya ushauri wako unaofuata';

  @override
  String assessShareAgreeSemantic(String name) {
    return 'Ninakubali kushiriki matokeo haya, tarehe yake na toleo lake na $name';
  }

  @override
  String assessShareAgree(String name) {
    return 'Ninakubali kushiriki matokeo haya, tarehe yake na toleo lake na $name. Ninaweza kuacha kushiriki wakati wowote.';
  }

  @override
  String get assessShareResult => 'Shiriki matokeo';

  @override
  String assessShareAlready(String name) {
    return 'Matokeo haya yameshirikiwa na $name.';
  }

  @override
  String get assessDownloadSummary => 'Pakua muhtasari (PDF)';

  @override
  String get assessSummarySaved =>
      'Muhtasari umehifadhiwa kwenye vipakuliwa vyako';

  @override
  String get assessShareNote =>
      'Majibu yako halisi hayashirikiwi kamwe. Muhtasari unajumuisha tathmini, tarehe, toleo na kiwango, pamoja na maelezo ya uchunguzi.';

  @override
  String get assessWhyTitle => 'Kwa nini tunauliza hili';

  @override
  String assessWhyTopic(String topic) {
    return 'Swali hili linahusu $topic.';
  }

  @override
  String get assessWhyPrivacy =>
      'Majibu yako ni siri yako isipokuwa ukichagua kuyashiriki. Unaweza kusimama wakati wowote.';

  @override
  String get assessGotIt => 'Nimeelewa';

  @override
  String get assessLockedTitle => 'Hiki bado hakipatikani kwako';

  @override
  String get assessLockedBody =>
      'Uchunguzi maalum hufunguka baada ya mazungumzo ya kwanza na mtaalamu, ili mtu aweze kupitia matokeo pamoja nawe.';

  @override
  String get assessBackToAssessments => 'Rudi kwenye tathmini';

  @override
  String get assessNotFoundTitle => 'Hatukuweza kupata tathmini hii';

  @override
  String get assessNotFoundBody =>
      'Huenda imepewa jina jipya au imestaafishwa. Majibu na matokeo yako yaliyohifadhiwa yako salama.';

  @override
  String get assessFirstResult => 'Matokeo yako ya kwanza ya tathmini hii.';

  @override
  String assessLastTime(String date, String band) {
    return 'Mara ya mwisho, $date: $band.';
  }

  @override
  String get assessHistoryLink => 'Historia';

  @override
  String get assessConsentScreening =>
      'Ninaelewa kuwa huu ni uchunguzi, si utambuzi wa ugonjwa';

  @override
  String get assessConsentRequired => 'Inahitajika ili kuendelea';

  @override
  String get assessConsentProcess =>
      'Chakata majibu yangu ili kuonyesha matokeo yangu';

  @override
  String assessConsentShare(String name) {
    return 'Shiriki matokeo haya na $name';
  }

  @override
  String get assessConsentShareDetail =>
      'Hiari · kabla ya ushauri wako unaofuata';

  @override
  String get assessScreeningEyebrow => 'UCHUNGUZI';

  @override
  String assessAboutMinutes(int minutes) {
    return 'Takriban dak $minutes';
  }

  @override
  String get assessSkipAnyQuestion => 'Ruka swali lolote';

  @override
  String get assessBoundaryNote =>
      'Matokeo ya uchunguzi si utambuzi wa ugonjwa. Ni mtaalamu aliyehitimu pekee anayeweza kutambua ugonjwa au kupendekeza matibabu.';

  @override
  String get assessExpectPrivate =>
      'Siri yako. Hakuna anayeona majibu yako isipokuwa ukichagua kushiriki matokeo.';

  @override
  String get assessExpectPause =>
      'Simama wakati wowote. Majibu yanahifadhiwa kwa siku 7, kwenye kifaa chochote.';

  @override
  String get assessExpectOnScreen =>
      'Matokeo yako yanaonekana kwenye skrini, kamwe si kwenye arifa.';

  @override
  String get assessBeforeYouStart => 'Kabla hujaanza';

  @override
  String assessConsentSemantic(String title, String detail) {
    return '$title. $detail';
  }

  @override
  String assessSourceLicensed(String code) {
    return 'Maswali yanatoka $code, yanatumika kwa leseni na yamepitiwa na timu yetu ya kitabibu.';
  }

  @override
  String get assessSourceOwn =>
      'Maswali yaliandikwa kwa lugha rahisi na timu ya kitabibu ya Mettafy.';

  @override
  String get assessStartCheck => 'Anza tathmini';

  @override
  String get assessTickToContinue =>
      'Weka alama kwenye visanduku viwili vya kwanza ili kuendelea.';

  @override
  String get assessHistoryNote =>
      'Matokeo yanalinganishwa tu na matokeo yako ya awali ya tathmini hiyo hiyo. Unaweza kufuta yoyote kati yake.';

  @override
  String assessRecordMeta(String date, String code, String version) {
    return '$date · $code · toleo $version';
  }

  @override
  String get assessDeleteTitle => 'Ufute matokeo haya?';

  @override
  String assessDeleteBody(String check, String date) {
    return 'Matokeo ya $check ya $date yataondolewa kwenye historia yako na kwenye chochote ulichoshiriki. Hili haliwezi kutenduliwa.';
  }

  @override
  String get assessKeepIt => 'Yahifadhi';

  @override
  String get assessDelete => 'Futa';

  @override
  String get assessResultDeleted => 'Matokeo yamefutwa';

  @override
  String get assessFilterAll => 'Yote';

  @override
  String assessHistoryRowSemantic(String check, String date, String badge) {
    return '$check, $date, $badge. Bonyeza kwa muda mrefu ili kufuta.';
  }

  @override
  String assessDeleteRecordLabel(String check, String date) {
    return 'Futa $check ya $date';
  }

  @override
  String get assessNoResultsTitle => 'Bado hakuna matokeo';

  @override
  String get assessNoResultsBody =>
      'Baada ya tathmini yako ya kwanza, matokeo yataonekana hapa ili uone jinsi mambo yanavyobadilika kadiri muda unavyopita.';

  @override
  String get assessTakeWellbeingCheck => 'Fanya tathmini ya ustawi';

  @override
  String assessNoResultYetBody(String check) {
    return 'Baada ya kufanya $check kwa mara ya kwanza, matokeo yako yataonekana hapa ili uone jinsi mambo yanavyobadilika kadiri muda unavyopita.';
  }

  @override
  String assessTakeCheck(String check) {
    return 'Fanya $check';
  }

  @override
  String get assessNewerInProgress => 'Tathmini mpya zaidi inaendelea';

  @override
  String assessQuestionOf(int number, int total) {
    return 'Swali $number kati ya $total';
  }

  @override
  String get assessPause => 'Simama';

  @override
  String assessQuestionAbout(String topic) {
    return 'Kuhusu: $topic';
  }

  @override
  String get assessAnswerGroup => 'Jibu';

  @override
  String get assessSkipQuestion => 'Ruka swali hili';

  @override
  String get assessWhyAsked => 'Kwa nini naulizwa hili?';

  @override
  String get assessPreviousQuestion => 'Swali lililotangulia';

  @override
  String get assessPauseTitle => 'Usimame hapa?';

  @override
  String get assessPauseNothingSaved =>
      'Bado hakuna kilichohifadhiwa. Unaweza kuanza wakati wowote unapotaka.';

  @override
  String assessPauseSaved(int count, int question) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Majibu yako $count yamehifadhiwa kwa siku 7. Unaweza kuendelea kutoka swali la $question kwenye kifaa chochote.',
      one:
          'Jibu lako moja limehifadhiwa kwa siku 7. Unaweza kuendelea kutoka swali la $question kwenye kifaa chochote.',
    );
    return '$_temp0';
  }

  @override
  String get assessKeepGoing => 'Endelea';

  @override
  String get assessLeave => 'Ondoka';

  @override
  String get assessSaveAndExit => 'Hifadhi na utoke';

  @override
  String get assessDiscardAnswers => 'Tupa majibu yangu';

  @override
  String get assessExpiredTitle => 'Umetolewa ili kulinda faragha';

  @override
  String assessExpiredBody(int count, int question) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Ulikuwa mbali kwa muda. Majibu yako $count yamehifadhiwa, na utarudi moja kwa moja kwenye swali la $question.',
      one:
          'Ulikuwa mbali kwa muda. Jibu lako moja limehifadhiwa, na utarudi moja kwa moja kwenye swali la $question.',
    );
    return '$_temp0';
  }

  @override
  String get assessLogInAgain => 'Ingia tena';

  @override
  String get assessNotNow => 'Si sasa';

  @override
  String get assessSafetyTitle => 'Asante kwa kutuambia';

  @override
  String get assessSafetyBody =>
      'Mojawapo ya majibu yako linasema umekuwa na mawazo ya kutokuwepo, au ya kujiumiza. Huo ni mzigo mzito, na huhitaji kuubeba peke yako. Kuzungumza na mtu kunaweza kusaidia, sasa hivi.';

  @override
  String get assessSafetyTalkNow => 'Zungumza na mtu sasa';

  @override
  String assessSafetyTalkNowDetail(String crisisLine) {
    return 'Bure na kwa siri · $crisisLine';
  }

  @override
  String get assessSafetyBookPro => 'Weka miadi na mtaalamu';

  @override
  String get assessSafetyDanger =>
      'Ikiwa uko katika hatari ya haraka, wasiliana na huduma za dharura za eneo lako (112).';

  @override
  String get assessSafetyPrivacy =>
      'Jibu lako linabaki na tathmini hii ili matokeo yako yaweze kupendekeza hatua sahihi inayofuata. Halishirikiwi isipokuwa ukichagua.';

  @override
  String get assessSafetyGetSupport => 'Pata msaada sasa';

  @override
  String get assessSafetyContinue => 'Endelea na tathmini';

  @override
  String get assessProcessingLabel => 'Tunakokotoa matokeo yako';

  @override
  String get assessProcessingOfflineTitle => 'Majibu yako yamehifadhiwa';

  @override
  String get assessProcessingTitle => 'Tunaangalia majibu yako';

  @override
  String get assessProcessingOfflineBody =>
      'Huko nje ya mtandao. Tutakokotoa matokeo yako mara tu utakaporudi mtandaoni. Yanaonekana hapa na kamwe si kwenye arifa.';

  @override
  String get assessProcessingBody =>
      'Sekunde chache. Matokeo yako yanaonekana hapa na kamwe si kwenye arifa.';

  @override
  String get assessTryAgain => 'Jaribu tena';

  @override
  String get assessShowResult => 'Onyesha matokeo';

  @override
  String get assessPreviewTitle => 'Onyesha hali za tathmini';

  @override
  String get assessPreviewTypical => 'Matokeo · kiwango cha kawaida';

  @override
  String get assessPreviewMild => 'Matokeo · juu kiasi';

  @override
  String get assessPreviewElevated => 'Matokeo · juu';

  @override
  String get assessPreviewIncomplete => 'Matokeo · hayajakamilika';

  @override
  String get assessPreviewReview => 'Matokeo · kuonana na mtaalamu';

  @override
  String get assessPreviewSafety => 'Swali · jibu la usalama';

  @override
  String get assessPreviewSafetyDetail => 'Kidirisha cha kusaidia';

  @override
  String get assessPreviewExpired => 'Swali · kipindi kimeisha';

  @override
  String get assessPreviewProcessing => 'Inachakata';

  @override
  String get assessPreviewLocked => 'Uchunguzi maalum · umefungwa';

  @override
  String get assessPreviewLockedDetail => 'Ruhusa imekataliwa';

  @override
  String get assessCentreIntro =>
      'Uchunguzi mfupi unaoonyesha ulipo leo. Kamwe si utambuzi wa ugonjwa.';

  @override
  String get assessByArea => 'KWA ENEO';

  @override
  String get assessTitle => 'Tathmini';

  @override
  String get assessHistoryTitle => 'Historia ya tathmini';

  @override
  String assessSavedToast(int question) {
    return 'Imehifadhiwa. Endelea kutoka swali la $question wakati wowote.';
  }

  @override
  String get assessLeaveTitle => 'Uondoke bila kuhifadhi?';

  @override
  String get assessLeaveBody =>
      'Majibu yako ya tathmini hii yatafutwa. Hili haliwezi kutenduliwa.';

  @override
  String get assessDiscardAndLeave => 'Tupa na uondoke';

  @override
  String assessSignedInToast(int question) {
    return 'Umeingia. Umerudi kwenye swali la $question.';
  }

  @override
  String get assessSeeMyResult => 'Tazama matokeo yangu';

  @override
  String get assessNext => 'Endelea';

  @override
  String get assessByAreaHeader => 'Kwa eneo';

  @override
  String get assessAssessments => 'Tathmini';

  @override
  String get assessLatestResults => 'Matokeo ya karibuni';

  @override
  String get assessSeeAll => 'Tazama yote';

  @override
  String assessLatestRowSemantic(String check, String date, String badge) {
    return '$check, $date, $badge';
  }

  @override
  String get assessBoundaryTitle => 'Uchunguzi, si utambuzi wa ugonjwa';

  @override
  String get assessBoundaryScoring =>
      'Matokeo yanakokotolewa kwa kanuni maalum za alama zilizojaribiwa, kamwe si kwa AI, na yanalinganishwa tu na matokeo yako ya awali.';

  @override
  String get assessFocusedScreenings => 'Uchunguzi maalum';

  @override
  String get assessAfterFirstConversation => 'Baada ya mazungumzo ya kwanza';

  @override
  String get assessTakeItAgain => 'Ifanye tena';

  @override
  String get assessHistoryVersionsNote =>
      'Matokeo ya uchunguzi, si utambuzi wa ugonjwa. Matoleo yanaonyesha maneno na alama zilizoidhinishwa zilizotumika.';

  @override
  String get assessResultCrumb => 'Matokeo';

  @override
  String assessResultEyebrow(String date) {
    return 'Matokeo ya uchunguzi · $date';
  }

  @override
  String get assessResultFooter =>
      'Mettafy inasaidia ustawi. Haitambui magonjwa.';

  @override
  String get assessMeansTitle => 'Inamaanisha nini';

  @override
  String get assessMeans1 =>
      'Majibu yako yalipo ukilinganisha na watu wengi wanaofanya tathmini hii.';

  @override
  String assessMeans2(String when) {
    return 'Jinsi mambo yamekuwa katika $when.';
  }

  @override
  String get assessMeans3 => 'Mahali pa kuanzia kuchagua kinachoweza kusaidia.';

  @override
  String get assessNotMeansTitle => 'Isichomaanisha';

  @override
  String get assessNotMeans1 =>
      'Si utambuzi wa ugonjwa. Ni mtaalamu aliyehitimu pekee anayeweza kutambua ugonjwa.';

  @override
  String get assessNotMeans2 => 'Haiwezi kukuambia kwa nini unajisikia hivi.';

  @override
  String get assessNotMeans3 =>
      'Haijawekwa milele. Matokeo mara nyingi hubadilika, na unaweza kuifanya tena.';

  @override
  String get assessShareCardBody =>
      'Ili usilazimike kuyaeleza kuanzia mwanzo. Ni kwa ridhaa yako tu, na unaweza kuacha wakati wowote.';

  @override
  String assessChangeBetter(String date) {
    return 'Bora kuliko $date: mabadiliko makubwa ya kutosha kuwa na maana.';
  }

  @override
  String assessChangeWorse(String date) {
    return 'Ngumu zaidi kuliko $date: mabadiliko makubwa ya kutosha kuwa na maana.';
  }

  @override
  String assessChangeSame(String date) {
    return 'Karibu sawa na $date. Kupanda na kushuka kidogo ni kawaida.';
  }

  @override
  String assessRecheckOn(String date) {
    return 'Wakati mzuri wa kupima tena: $date.';
  }

  @override
  String get assessSuggestStart =>
      'Imependekezwa kwa sababu ndiyo njia ya haraka zaidi ya kuona pa kuanzia.';

  @override
  String assessSuggestAreaStoodOut(String area, String date) {
    return 'Imependekezwa kwa sababu $area ilijitokeza katika upimaji wako wa ustawi wa $date.';
  }

  @override
  String assessSuggestRecheck(String date) {
    return 'Imependekezwa kwa sababu ni wakati wa kuona jinsi mambo yalivyobadilika tangu upimaji wako wa $date.';
  }

  @override
  String get assessInsDailyLifeTopic =>
      'Matatizo haya yamefanya kazi, maisha ya nyumbani au kuelewana na wengine kuwa magumu kiasi gani';

  @override
  String get assessHowDailyLife => 'Athari kwa maisha ya kila siku';

  @override
  String get assessTrendTitle => 'Matokeo yako kwa muda';

  @override
  String get assessTrendHigherBetter => 'Juu zaidi ni bora.';

  @override
  String get assessTrendHigherHarder =>
      'Juu zaidi inamaanisha mambo yamekuwa magumu zaidi.';

  @override
  String assessTrendSemantic(int count, String from, String to, String value) {
    return 'Matokeo $count kutoka $from hadi $to. Ya karibuni: $value.';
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
  String get billPayOnWeb => 'Kwa sasa lipa kupitia wavuti.';

  @override
  String get billCheckoutLoadFailed =>
      'Ukurasa wa malipo wa Razorpay haukuweza kufunguka. Angalia muunganisho wako na ujaribu tena.';

  @override
  String get billCrisisAlwaysFree => 'Msaada wa dharura ni bure kila wakati.';

  @override
  String get billFewerThan20 => 'chini ya 20';

  @override
  String get billDemoPaymentLabel =>
      'Malipo ya majaribio — hakuna pesa inayotolewa';

  @override
  String billDemoBody(String amount) {
    return 'Malipo yako katika hali ya majaribio, kwa hivyo hakuna kinachotozwa. Chagua jinsi malipo haya ya $amount yanavyopaswa kuishia.';
  }

  @override
  String billDemoBodyFor(String amount, String description) {
    return 'Malipo yako katika hali ya majaribio, kwa hivyo hakuna kinachotozwa. Chagua jinsi malipo haya ya $amount kwa $description yanavyopaswa kuishia.';
  }

  @override
  String get billDemoSucceeds => 'Malipo yanafaulu';

  @override
  String get billDemoPending => 'Malipo bado yanathibitishwa';

  @override
  String get billDemoFails => 'Malipo yanashindwa';

  @override
  String get billWelcomePro => 'Karibu Mettafy Pro. Asante.';

  @override
  String get billPendingTitle => 'Malipo yanathibitishwa';

  @override
  String get billPendingBody =>
      'Hii inaweza kuchukua hadi dakika moja. Mpango wako unaanza mara malipo yanapothibitishwa. Ikiwa pesa zimetoka kwenye akaunti yako na hakuna kinachobadilika ndani ya saa moja, zitarudishwa kiotomatiki.';

  @override
  String get billLater => 'Baadaye';

  @override
  String get billCheckAgain => 'Angalia tena';

  @override
  String get billPaymentFailed => 'Malipo hayakufaulu. Hujatozwa chochote.';

  @override
  String get billProBadge => 'Pro';

  @override
  String get billUpgradeTitle =>
      'Maarifa ya muda mrefu yanapatikana na Mettafy Pro';

  @override
  String get billUpgradeBody =>
      'Mwonekano wa miezi 3 na ripoti ya robo mwaka zinapatikana na Mettafy Pro. Wiki na mwezi vinabaki bure.';

  @override
  String get billUpgradeBack => 'Onyesha mwezi uliopita';

  @override
  String get billSeeMettafyPro => 'Tazama Mettafy Pro';

  @override
  String billSaveWithPro(String amount) {
    return 'Okoa $amount ukiwa na Pro';
  }

  @override
  String billPlanCardPro(int pct) {
    return 'Punguzo la $pct% kwa kila ushauri';
  }

  @override
  String billPlanCardProUntil(int pct, String date) {
    return 'Punguzo la $pct% kwa kila ushauri · Imelipiwa hadi $date';
  }

  @override
  String get billGetMettafyPro => 'Pata Mettafy Pro';

  @override
  String billPlanCardFree(int pct) {
    return 'Punguzo la $pct% kwa ushauri na maarifa ya miezi 3';
  }

  @override
  String billPlanCardFreeFrom(int pct, String price) {
    return 'Punguzo la $pct% kwa ushauri na maarifa ya miezi 3 · kuanzia $price/mwezi';
  }

  @override
  String billConsultNote(int pct) {
    return 'Wanachama wa Pro huokoa $pct% kwa kila ushauri.';
  }

  @override
  String get billSeePro => 'Tazama Pro';

  @override
  String billSavingsNote(String amount) {
    return 'Ukiwa na Pro ungeokoa $amount kwenye ushauri wako mwaka huu.';
  }

  @override
  String get billOfferOptedOut =>
      'Hatutaonyesha ofa tena. Pro inapatikana kila wakati kwenye Mipangilio → Usajili.';

  @override
  String billOfferTitle(int pct) {
    return 'Okoa $pct% kwa kila ushauri';
  }

  @override
  String billOfferBody(int pct) {
    return 'Mettafy Pro hupunguza $pct% kwa kila miadi na kufungua maarifa ya miezi 3. Mtaalamu wako bado anapata ada yake yote.';
  }

  @override
  String get billMonthly => 'Kila mwezi';

  @override
  String get billAnnual => 'Kila mwaka';

  @override
  String billPriceMonth(String price) {
    return '$price kwa mwezi';
  }

  @override
  String billPriceYear(String price) {
    return '$price kwa mwaka';
  }

  @override
  String billPriceYearMonthly(String price, String monthly) {
    return '$price kwa mwaka · $monthly/mwezi';
  }

  @override
  String billSavePercent(int pct) {
    return 'Okoa $pct%';
  }

  @override
  String get billGetPro => 'Pata Pro';

  @override
  String get billNotNow => 'Si sasa';

  @override
  String get billDontShowOffers => 'Usionyeshe ofa';

  @override
  String get billCrisisFreeAnyPlan =>
      'Msaada wa dharura ni bure kila wakati, kwa mpango wowote.';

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
  String get capQuestionToday => 'Leo imekuwaje kwako?';

  @override
  String get capQuestionLookingForward =>
      'Ni jambo gani moja unalolisubiri kwa hamu?';

  @override
  String get capVoiceCheckInTitle => 'Kujiangalia kwa sauti';

  @override
  String get capVideoConfirmTitle => 'Urekodi video pia?';

  @override
  String get capVideoConfirmBody =>
      'Video inatumika kwa kipindi hiki tu na kamwe haichambuliwi kutambua hisia. Inafutwa baada ya kuchakatwa isipokuwa ulichagua kuhifadhi rekodi. Unaweza kuzima kamera wakati wowote.';

  @override
  String get capVideoConfirmTurnOn => 'Washa video';

  @override
  String get capNotNow => 'Si sasa';

  @override
  String get capMicrophone => 'Maikrofoni';

  @override
  String get capMicrophoneHint => 'Sema maneno machache';

  @override
  String get capMicGood => 'Tunakusikia';

  @override
  String get capMicCheck => 'Sauti ni ndogo mno';

  @override
  String get capCamera => 'Kamera';

  @override
  String get capCameraHint => 'Hiari kwa kujiangalia huku';

  @override
  String get capCameraGood => 'Inafanya kazi';

  @override
  String get capCameraCheck => 'Haikupatikana';

  @override
  String get capQualityChecks => 'Ukaguzi wa ubora';

  @override
  String get capCheckAgain => 'Angalia tena';

  @override
  String get capQualityNote =>
      'Chumba kimya na mwanga thabiti vinasaidia. Hakuna kinachorekodiwa wakati wa ukaguzi huu, na hakuna kati ya haya kitakachokuzuia kuendelea.';

  @override
  String get capStartWithVoice => 'Anza kwa sauti';

  @override
  String get capUseVideo => 'Tumia video pia';

  @override
  String get capStepDeviceCheck => 'Ukaguzi wa kifaa';

  @override
  String get capDeviceCheckTitle => 'Tuangalie maikrofoni na kamera yako';

  @override
  String get capDiscardTitle => 'Usimamishe na kutupa?';

  @override
  String get capDiscardBody =>
      'Hakuna chochote cha kujiangalia huku kinachohifadhiwa. Unaweza kujaribu tena wakati wowote unapotaka, au kutumia dodoso.';

  @override
  String get capDiscardConfirm => 'Simamisha na utupe';

  @override
  String get capKeepRecording => 'Endelea kurekodi';

  @override
  String get capRecordingDiscarded => 'Rekodi imetupwa';

  @override
  String get capNoiseHint =>
      'Kuna kelele kidogo. Endelea, au hamia mahali penye utulivu zaidi.';

  @override
  String get capFramingHint =>
      'Songea katikati kidogo ili uso wako uwe ndani ya mstari.';

  @override
  String get capCameraOff => 'Zima kamera na uendelee kwa sauti';

  @override
  String get capStartAgain => 'Anza upya';

  @override
  String get capFinishRecording => 'Maliza kurekodi';

  @override
  String get capFinishQuestion => 'Maliza swali hili';

  @override
  String get capResumeRecording => 'Endelea kurekodi';

  @override
  String get capPauseRecording => 'Simamisha kurekodi kwa muda';

  @override
  String capQuestionOf(int index, int total) {
    return 'Swali $index kati ya $total';
  }

  @override
  String get capRecordingTime => 'Muda wa kurekodi';

  @override
  String get capCameraPreviewCaption =>
      'Onyesho la kamera. Weka uso wako ndani ya mstari';

  @override
  String get capTalkHint =>
      'Zungumza kwa takriban dakika moja. Hakuna jibu sahihi.';

  @override
  String get capProcessing => 'Inachakata';

  @override
  String get capListeningBack => 'Tunasikiliza tena';

  @override
  String get capProcessingKeep =>
      'Takriban sekunde 20. Ulichagua kuhifadhi rekodi, kwa hivyo itabaki kwa siku 7.';

  @override
  String get capProcessingDelete =>
      'Takriban sekunde 20. Rekodi yako inafutwa mara hii itakapokamilika.';

  @override
  String get capSaveFailed => 'Hatukuweza kuhifadhi kujiangalia huku';

  @override
  String get capSimulatedNote =>
      'Kurekodi ni kwa kuigiza katika toleo hili: bado hakuna sauti wala video inayotoka kwenye kifaa chako.';

  @override
  String get capBackToAssessments => 'Rudi kwenye tathmini';

  @override
  String get capBadgeOptional => 'Hiari';

  @override
  String get capBadgeExperimental => 'Ya majaribio';

  @override
  String get capExplainLooksAtLead => 'Inachoangalia.';

  @override
  String get capExplainLooksAtBody =>
      'Kasi, vituo na nguvu ya sauti yako, ikilinganishwa tu na rekodi zako za awali.';

  @override
  String get capExplainNeverLead => 'Isichofanya kamwe.';

  @override
  String get capExplainNeverBody =>
      'Haisomi hisia kutoka kwenye uso wako, na kamwe haitoi uwezekano wala utambuzi wa ugonjwa wowote.';

  @override
  String get capExplainRecordingLead => 'Kinachotokea kwa rekodi.';

  @override
  String get capExplainRecordingBody =>
      'Inafutwa mara tu baada ya kuchakatwa, isipokuwa ukichagua kuihifadhi.';

  @override
  String get capConsentVoice => 'Rekodi sauti yangu kwa kujiangalia huku';

  @override
  String get capConsentVoiceHint => 'Inahitajika ili kuendelea';

  @override
  String get capConsentVideo => 'Rekodi video pia';

  @override
  String get capConsentVideoHint =>
      'Hiari. Inatumika kwa kipindi tu, kamwe haichambuliwi kutambua hisia.';

  @override
  String get capConsentKeep => 'Hifadhi rekodi baadaye';

  @override
  String get capConsentKeepOn =>
      'Imewashwa: inahifadhiwa kwa siku 7, kisha inafutwa. Ifute mapema zaidi wakati wowote.';

  @override
  String get capConsentKeepOff => 'Imezimwa: inafutwa mara tu inapochakatwa';

  @override
  String capConsentShare(String name) {
    return 'Shiriki muhtasari na $name';
  }

  @override
  String get capConsentShareGeneric => 'Shiriki muhtasari na mtaalamu wako';

  @override
  String get capConsentShareOn =>
      'Imewashwa: wanaona muhtasari, kamwe si rekodi';

  @override
  String get capConsentShareOff => 'Imezimwa: ni wewe tu unayeweza kuuona';

  @override
  String capNotSaved(String error) {
    return 'Haijahifadhiwa: $error';
  }

  @override
  String get capPrivacyNote =>
      'Rekodi zimesimbwa kwa njia fiche, kamwe hazitumiki kwa matangazo, na kamwe hazishirikiwi na mtaalamu isipokuwa ukiwasha hilo.';

  @override
  String capStepTitle(int step, int total, String label) {
    return 'Hatua $step kati ya $total · $label';
  }

  @override
  String capStepOf(int step, int total) {
    return 'Hatua $step kati ya $total';
  }

  @override
  String get capChecking => 'Inaangalia…';

  @override
  String get capCameraPreview => 'Onyesho la kamera';

  @override
  String capQualitySemantics(String title, String status) {
    return '$title: $status';
  }

  @override
  String get capLight => 'Mwanga';

  @override
  String get capLightGood => 'Mwanga thabiti usoni mwako';

  @override
  String get capLightFix => 'Kuna giza kidogo. Elekea dirisha au taa ukiweza.';

  @override
  String get capNoise => 'Kelele za mazingira';

  @override
  String get capNoiseGood => 'Kimya cha kutosha';

  @override
  String get capNoiseFix =>
      'Kuna kelele kidogo. Mahali tulivu zaidi panasaidia, lakini unaweza kuendelea.';

  @override
  String get capFraming => 'Mkao kwenye kamera';

  @override
  String get capFramingGood => 'Uso uko ndani ya mstari';

  @override
  String get capFramingFix => 'Songea katikati kidogo.';

  @override
  String capRecordingClock(String time) {
    return 'Inarekodi · $time';
  }

  @override
  String capPausedClock(String time) {
    return 'Imesimamishwa · $time';
  }

  @override
  String get capDismiss => 'Ondoa';

  @override
  String get capLoadFailed => 'Hatukuweza kupakia kujiangalia huku';

  @override
  String get capCheckConnection => 'Angalia muunganisho wako na ujaribu tena.';

  @override
  String get capEmptyTitle => 'Bado hujajiangalia';

  @override
  String get capEmptyBody =>
      'Kujiangalia kwa sauti ni hiari. Ukifanya, muhtasari wake utaonekana hapa.';

  @override
  String get capEmptyAction => 'Anza kujiangalia';

  @override
  String get capNoticedEyebrow => 'Tulichogundua';

  @override
  String capFeatureSemantics(String label, String value, String explain) {
    return '$label: $value. $explain';
  }

  @override
  String get capMeaningEyebrow => 'Hilo linaweza kumaanisha nini';

  @override
  String get capCertaintyEyebrow => 'Hili lina uhakika kiasi gani';

  @override
  String get capLimitsTitle => 'Mipaka ya kujiangalia huku';

  @override
  String get capLimitExperimental =>
      'Ni ya majaribio, na haijathibitishwa kama kifaa cha kitabibu.';

  @override
  String get capLimitAffectedBy =>
      'Huathiriwa na kelele za mazingira, mafua, na lugha unayozungumza.';

  @override
  String get capLimitNoScore =>
      'Kamwe haionyeshwi kama alama au uwezekano, na kamwe haitumiki peke yake kupendekeza matokeo.';

  @override
  String get capNotADiagnosis =>
      'Huu si utambuzi wa ugonjwa. Ni mtaalamu aliyehitimu pekee anayeweza kutambua ugonjwa au kupendekeza matibabu.';

  @override
  String get capTalkSemantics => 'Zungumza kuhusu hilo na mwenzako wa AI';

  @override
  String get capAiCompanion => 'Mwenzako wa AI';

  @override
  String get capTalkTitle => 'Zungumza kuhusu hilo';

  @override
  String get capTalkSubtitle => 'Na mwenzako wa AI';

  @override
  String capRetentionNote(String note) {
    return '$note Muhtasari huu unabaki hadi uufute.';
  }

  @override
  String get capKeptTitle => 'Rekodi imehifadhiwa kwa siku 7';

  @override
  String get capKeptBodyAfter7Days =>
      'Ulichagua kuihifadhi. Itafutwa kiotomatiki baada ya siku 7.';

  @override
  String capKeptBodyOn(String date) {
    return 'Ulichagua kuihifadhi. Itafutwa kiotomatiki tarehe $date.';
  }

  @override
  String get capDeleteNow => 'Futa sasa';

  @override
  String get capDeleteRecordingTitle => 'Ufute rekodi?';

  @override
  String get capDeleteRecordingBody =>
      'Muhtasari unabaki. Sauti na video yoyote vinaondolewa mara moja.';

  @override
  String get capDeleteRecordingConfirm => 'Futa rekodi';

  @override
  String get capRecordingDeleted => 'Rekodi imefutwa';

  @override
  String get capStopSharing => 'Acha kushiriki';

  @override
  String get capShareWithPro => 'Shiriki na mtaalamu';

  @override
  String get capSharingStopped => 'Kushiriki kumesitishwa';

  @override
  String get capSummaryShared =>
      'Muhtasari umeshirikiwa na mtaalamu wako. Rekodi haishirikiwi kamwe.';

  @override
  String get capDeleteCheckIn => 'Futa kujiangalia huku';

  @override
  String get capDelete => 'Futa';

  @override
  String get capDeleteCheckInTitle => 'Ufute kujiangalia huku?';

  @override
  String get capDeleteCheckInBody =>
      'Muhtasari unaondolewa kwenye akaunti yako mara moja na kwenye nakala zetu za akiba ndani ya siku 30. Hili haliwezi kutenduliwa.';

  @override
  String get capDeletePermanently => 'Futa kabisa';

  @override
  String get capKeepIt => 'Ihifadhi';

  @override
  String get capDeletedTitle => 'Kujiangalia kumefutwa';

  @override
  String get capDeletedBody =>
      'Muhtasari umeondoka kwenye akaunti yako, na utaondoka kwenye nakala zetu za akiba ndani ya siku 30. Hakuna kingine kinachobadilika: utaratibu wako na matokeo yako yako kama yalivyokuwa.';

  @override
  String get capContinue => 'Endelea';

  @override
  String get capUseQuestionnaire => 'Tumia dodoso badala yake';

  @override
  String get capIntroTitle => 'Kujiangalia kwa sauti na video';

  @override
  String get capIntroBody =>
      'Zungumza kwa dakika moja badala ya kugusa majibu. Baadhi ya watu huona ni rahisi zaidi kusema hali ilivyo.';

  @override
  String get capStepConsent => 'Ridhaa';

  @override
  String get capVoiceNeeded =>
      'Kurekodi sauti kunahitajika kwa kujiangalia huku. Dodoso linafaa vilevile.';

  @override
  String get capAgreeContinue => 'Kubali na uendelee';

  @override
  String get capConsentTitle => 'Wewe unaamua kinachorekodiwa';

  @override
  String get capConsentBody =>
      'Chaguo la kwanza pekee ndilo linalohitajika. Badilisha yoyote kati yake baadaye kwenye Mipangilio.';

  @override
  String get capHowItWorks => 'Jinsi inavyofanya kazi';

  @override
  String get capHowStep1 => 'Toa ridhaa kwa kinachorekodiwa';

  @override
  String get capHowStep2 => 'Ukaguzi wa haraka wa maikrofoni na kamera';

  @override
  String get capHowStep3 =>
      'Jibu maswali mawili kwa sauti, takriban dakika moja kila moja';

  @override
  String get capHowStep4 => 'Soma muhtasari mfupi, kisha uuhifadhi au uufute';

  @override
  String get capAssessmentsLink => 'Tathmini';

  @override
  String get capWhatNext => 'Nini kinafuata';

  @override
  String get careNoTimesSoon => 'Hakuna nafasi karibuni';

  @override
  String get careScopeCardPsychiatrist =>
      'Anaweza kutathmini, kutambua tatizo na kuandika dawa.';

  @override
  String get careScopeCardClinical =>
      'Tathmini na tiba ya kisaikolojia. Haandiki dawa.';

  @override
  String get careScopeCardCounsellingPsych =>
      'Tiba ya mazungumzo kwa msongo wa maisha na mahusiano. Haandiki dawa.';

  @override
  String get careScopeCardCounsellor =>
      'Ushauri wa kusaidia. Hatambui tatizo wala haandiki dawa.';

  @override
  String get careExplainerPsychiatrist =>
      'Daktari anayeweza kutathmini, kutambua tatizo na kuandika dawa, na pia anaweza kutoa tiba.';

  @override
  String get careExplainerClinical =>
      'Mwanasaikolojia aliyefunzwa kutathmini na kutoa tiba ya kisaikolojia yenye mpangilio, kama CBT. Haandiki dawa.';

  @override
  String get careExplainerCounsellingPsych =>
      'Mwanasaikolojia anayetoa tiba ya mazungumzo kwa msongo wa maisha, mahusiano, msiba na mabadiliko ya maisha. Haandiki dawa, na hukuelekeza kwa wengine kwa tathmini ya kitabibu.';

  @override
  String get careExplainerCounsellor =>
      'Hutoa nafasi tulivu na ya vitendo ya kuzungumza. Si mtaalamu wa afya: hatambui tatizo wala haandiki dawa, na hukuelekeza kwa wengine tathmini ya kitabibu inapohitajika.';

  @override
  String get careCanDoPsychiatrist =>
      'Kutathmini, kutambua tatizo na kuandika dawa. Pia anaweza kutoa tiba.';

  @override
  String get careCanDoClinical =>
      'Kutathmini na kutoa tiba ya kisaikolojia yenye mpangilio.';

  @override
  String get careCanDoCounsellingPsych =>
      'Tiba ya mazungumzo kwa msongo wa maisha, mahusiano na msiba.';

  @override
  String get careCanDoCounsellor =>
      'Kusikiliza, kusaidia na kukusaidia kufikiri mambo.';

  @override
  String get careCannotDoPsychiatrist =>
      'Kwa kawaida hutoa vipindi vya ufuatiliaji vichache na vifupi kuliko mtaalamu wa tiba.';

  @override
  String get careCannotDoClinical => 'Haandiki dawa.';

  @override
  String get careCannotDoCounsellingPsych =>
      'Haandiki dawa. Hukuelekeza kwa wengine kwa tathmini ya kitabibu.';

  @override
  String get careCannotDoCounsellor =>
      'Si mtaalamu wa afya. Hatambui tatizo wala haandiki dawa.';

  @override
  String get careGoodWhenPsychiatrist =>
      'Usingizi, hisia au wasiwasi vinaathiri maisha ya kila siku, au unataka kuzungumza kuhusu dawa.';

  @override
  String get careGoodWhenClinical =>
      'Unataka kuelewa mienendo na kujifunza ujuzi katika vipindi kadhaa.';

  @override
  String get careGoodWhenCounsellingPsych =>
      'Kitu fulani maishani kinaonekana kizito na unataka nafasi yenye mpangilio ya kuzungumza.';

  @override
  String get careGoodWhenCounsellor =>
      'Ungependa mtu akusikilize huku ukijipanga.';

  @override
  String get carePluralPsychiatrists => 'Madaktari wa akili';

  @override
  String get carePluralClinical => 'Wanasaikolojia wa kitabibu';

  @override
  String get carePluralCounsellingPsych => 'Wanasaikolojia washauri';

  @override
  String get carePluralCounsellors => 'Washauri';

  @override
  String get careQualificationMdPsychiatry => 'MD (Psychiatry)';

  @override
  String get careVerifiedRecently => 'hivi karibuni';

  @override
  String careTimeRange(String start, String end) {
    return '$start hadi $end';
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
  String get careToday => 'Leo';

  @override
  String get careTomorrow => 'Kesho';

  @override
  String careInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Baada ya siku $count',
      one: 'Baada ya siku 1',
    );
    return '$_temp0';
  }

  @override
  String get careFreeWindowLabel => 'saa 24';

  @override
  String get careRefundPeriod => 'siku 5 hadi 7 za kazi';

  @override
  String get careWhenToday => 'Leo';

  @override
  String get careWhenThisWeek => 'Wiki hii';

  @override
  String get careWhenEvenings => 'Jioni';

  @override
  String get careWhenWeekends => 'Wikendi';

  @override
  String get careFeeAny => 'Ada yoyote';

  @override
  String careFeeUpTo(String amount) {
    return 'Hadi $amount';
  }

  @override
  String get careGenderWoman => 'Mwanamke';

  @override
  String get careGenderMan => 'Mwanamume';

  @override
  String get careShareResultsLabel => 'Matokeo yangu ya karibuni ya uchunguzi';

  @override
  String get careShareResultsDescription =>
      'Alama na viwango kutoka kwenye tathmini zilizokamilika. Matokeo ya uchunguzi, si utambuzi wa ugonjwa.';

  @override
  String get careShareTrendsLabel => 'Mienendo yangu ya wiki nne';

  @override
  String get careShareTrendsDescription =>
      'Hisia, usingizi na mazoezi katika siku 28 zilizopita.';

  @override
  String get careShareAiSummaryLabel => 'Muhtasari kutoka kwa mwenzako wa AI';

  @override
  String get careShareAiSummaryDescription =>
      'Muhtasari mfupi unaoweza kusoma kwanza. Kamwe si mazungumzo yenyewe.';

  @override
  String get careShareNothing => 'Hakuna kilichoshirikiwa';

  @override
  String get careShareResultsShort => 'matokeo ya karibuni ya uchunguzi';

  @override
  String get careShareTrendsShort => 'mienendo ya wiki nne';

  @override
  String get careShareAiSummaryShort => 'muhtasari wa mwenzako wa AI';

  @override
  String get careListSeparator => ', ';

  @override
  String get careTabUpcoming => 'Zijazo';

  @override
  String get careTabPast => 'Zilizopita';

  @override
  String get careTabCancelled => 'Zilizoghairiwa';

  @override
  String get careRatingHelpful => 'Imesaidia';

  @override
  String get careRatingMixed => 'Kiasi';

  @override
  String get careRatingNotHelpful => 'Haijasaidia';

  @override
  String careReviewWeekOf(String date) {
    return 'Mapitio · wiki ya $date';
  }

  @override
  String get careYourProfessional => 'Mtaalamu wako';

  @override
  String get careProNotFoundTitle => 'Hatukuweza kumpata mtaalamu huyu';

  @override
  String get careProNotFoundBody =>
      'Huenda hapokei tena miadi mipya. Kila mtu aliyeorodheshwa kwenye utafutaji amethibitishwa na anapatikana.';

  @override
  String get careFindAProfessional => 'Tafuta mtaalamu';

  @override
  String get careAppointmentsTitle => 'Miadi';

  @override
  String get careRemindersPrivacyNote =>
      'Vikumbusho havionyeshi kamwe jina la mtaalamu kwenye skrini iliyofungwa.';

  @override
  String get careAppointmentTitle => 'Miadi';

  @override
  String get careAppointmentNotFoundTitle => 'Hatukuweza kupata miadi hii';

  @override
  String get careAppointmentNotFoundBody => 'Huenda imehamishwa au kuondolewa.';

  @override
  String get careAllAppointments => 'Miadi yote';

  @override
  String get careBookingTitle => 'Kuweka miadi';

  @override
  String get careBookingClosePending => 'Funga, miadi inabaki ikisubiri';

  @override
  String get careBookingBackToReview => 'Rudi kwenye mapitio';

  @override
  String get careViewAppointment => 'Tazama miadi';

  @override
  String get careBackToHome => 'Rudi Nyumbani';

  @override
  String get careYourAppointments => 'Miadi yako';

  @override
  String get careFilters => 'Vichujio';

  @override
  String careFiltersOn(int count) {
    return 'Vichujio, $count vimewashwa';
  }

  @override
  String get careNoMatches => 'Hakuna vinavyolingana';

  @override
  String careVerifiedProCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wataalamu $count waliothibitishwa',
      one: 'Mtaalamu 1 aliyethibitishwa',
    );
    return '$_temp0';
  }

  @override
  String get careRegistrationCheckedNote =>
      'Usajili wa kila mtaalamu hukaguliwa na Mettafy kabla ya kuweza kuwekewa miadi.';

  @override
  String get careRemoveFromSaved => 'Ondoa kwenye vilivyohifadhiwa';

  @override
  String get careSaveProfile => 'Hifadhi wasifu';

  @override
  String get careSavedToList => 'Imehifadhiwa kwenye orodha yako';

  @override
  String get careRemovedFromSaved => 'Imeondolewa kwenye vilivyohifadhiwa';

  @override
  String get careSeeAllAvailability => 'Tazama nafasi zote';

  @override
  String careTabWithCount(String label, int count) {
    return '$label · $count';
  }

  @override
  String careCarePlanLinkSemantics(String name, String date) {
    return 'Mpango wako wa matunzo, ulioandikwa na $name. Ulisasishwa $date';
  }

  @override
  String get careYourCarePlan => 'Mpango wako wa matunzo';

  @override
  String careWrittenByUpdated(String name, String date) {
    return 'Umeandikwa na $name · umesasishwa $date';
  }

  @override
  String get careOfflineTitle => 'Huko nje ya mtandao';

  @override
  String get careLoadFailedTitle => 'Hatukuweza kupakia hiki';

  @override
  String get careCheckConnection => 'Angalia muunganisho wako na ujaribu tena.';

  @override
  String get careAppointmentMissingTitle => 'Hatukuweza kupata miadi hiyo';

  @override
  String get careAppointmentMissingBody => 'Huenda imeghairiwa au kuhamishwa.';

  @override
  String get careSearchHint => 'Jina, lugha au tatizo';

  @override
  String get careSearchLabel => 'Tafuta kwa jina, lugha au tatizo';

  @override
  String get careTypeOfProfessional => 'Aina ya mtaalamu';

  @override
  String get careKindAll => 'Wote';

  @override
  String get careClearFilters => 'Futa vichujio';

  @override
  String get careClear => 'Futa';

  @override
  String get careCredentialsVerified => 'Sifa zimethibitishwa';

  @override
  String careProCardSemantics(
    String name,
    String kind,
    String scope,
    String next,
    String languages,
    String fee,
  ) {
    return '$name, $kind. $scope Inayofuata: $next. $languages. $fee';
  }

  @override
  String careKindQualification(String kind, String qualification) {
    return '$kind · $qualification';
  }

  @override
  String careNextSlot(String time) {
    return 'Inayofuata: $time';
  }

  @override
  String get careKindGuideCardSemantics =>
      'Huna uhakika umwone nani? Kile ambacho kila aina ya mtaalamu anaweza na asichoweza kufanya';

  @override
  String get careNotSureWhoToSee => 'Huna uhakika umwone nani?';

  @override
  String get careKindGuideCardBody =>
      'Kile ambacho kila aina ya mtaalamu anaweza na asichoweza kufanya';

  @override
  String get careKindGuideTitle => 'Ni mtaalamu gani ananifaa?';

  @override
  String get careKindGuideIntro =>
      'Yeyote kati yao ni hatua nzuri ya kwanza. Ukiwa huna uhakika, mshauri au mwanasaikolojia anaweza kukusaidia kuamua na kukuelekeza kwa wengine.';

  @override
  String get careClinician => 'Mtaalamu wa afya';

  @override
  String get careNotAClinician => 'Si mtaalamu wa afya';

  @override
  String careSeeKind(String kinds) {
    return 'Tazama $kinds';
  }

  @override
  String get careNeedHelpNowLead => 'Unahitaji msaada sasa hivi? ';

  @override
  String careNeedHelpNowBody(String crisisLine) {
    return 'Tumia Msaada sasa, au piga $crisisLine. Ni bure na unapatikana kila wakati.';
  }

  @override
  String get careFilterProfessional => 'Mtaalamu';

  @override
  String get careFilterConsultationType => 'Aina ya ushauri';

  @override
  String get careFilterLanguage => 'Lugha';

  @override
  String get careFilterWhen => 'Lini';

  @override
  String get careFilterFee => 'Ada kwa kipindi';

  @override
  String get careFilterPreferToSee => 'Ningependa kumwona';

  @override
  String get careNoPreference => 'Sina upendeleo';

  @override
  String get careClearAll => 'Futa vyote';

  @override
  String get careNoMatchesYet => 'Bado hakuna vinavyolingana';

  @override
  String careShowProfessionals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Onyesha wataalamu $count',
      one: 'Onyesha mtaalamu 1',
    );
    return '$_temp0';
  }

  @override
  String careNoResultsQuery(String query) {
    return 'Hakuna kinacholingana na “$query”. Jaribu jina, lugha au tatizo kama usingizi.';
  }

  @override
  String careNoResultsFilters(String filters) {
    return '$filters kwa pamoja havikupata mtu yeyote wiki hii. Kupanua kichujio kimoja kwa kawaida husaidia.';
  }

  @override
  String get careNoResultsTitle => 'Hakuna anayelingana na vichujio vyote hivi';

  @override
  String get careClearSearch => 'Futa utafutaji';

  @override
  String careRemoveFilter(String filter) {
    return 'Ondoa “$filter”';
  }

  @override
  String get careClearAllFilters => 'Futa vichujio vyote';

  @override
  String careListAnd(String items, String last) {
    return '$items na $last';
  }

  @override
  String careRatingSummary(String rating, int count, int years) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'tathmini $count',
      one: 'tathmini 1',
    );
    String _temp1 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: 'miaka $years',
      one: 'mwaka 1',
    );
    return '$rating kutoka $_temp0 · $_temp1 ya kazi';
  }

  @override
  String careWhatKindDoes(String kind) {
    return 'Kazi ya $kind';
  }

  @override
  String get careCompareKinds => 'Linganisha aina za wataalamu';

  @override
  String get careCredentials => 'Sifa';

  @override
  String get careQualification => 'Kiwango cha elimu';

  @override
  String get careRegistration => 'Usajili';

  @override
  String get careVerifiedByMettafy => 'Imethibitishwa na Mettafy';

  @override
  String get careExperience => 'Uzoefu';

  @override
  String careYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Miaka $count',
      one: 'Mwaka 1',
    );
    return '$_temp0';
  }

  @override
  String get careLanguages => 'Lugha';

  @override
  String get careBasedIn => 'Mahali';

  @override
  String careBasedInValue(String city) {
    return '$city · huhudumia watu kote India mtandaoni';
  }

  @override
  String get careConsultations => 'Ushauri';

  @override
  String careModeMinutes(String mode, int minutes) {
    return '$mode · dak $minutes';
  }

  @override
  String careFreeCancelBefore(String window) {
    return 'Unaweza kughairi au kubadilisha muda bure hadi $window kabla ya kuanza.';
  }

  @override
  String get careAbout => 'Kuhusu';

  @override
  String get careNextAvailable => 'Nafasi inayofuata';

  @override
  String get careNoOpenTimesThreeWeeks =>
      'Hakuna nafasi wazi katika wiki tatu zijazo.';

  @override
  String get careWhatPeopleSay => 'Watu wanasema nini';

  @override
  String careRatedSemantics(String rating, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'tathmini $count',
      one: 'tathmini 1',
    );
    return 'Amepewa $rating kati ya 5 kutoka $_temp0';
  }

  @override
  String careRatingShort(String rating, int count) {
    return '$rating · $count';
  }

  @override
  String get careReviewsNote =>
      'Tathmini zinatoka kwa watu waliokamilisha kipindi. Majina hayaonyeshwi kamwe.';

  @override
  String careQuoted(String text) {
    return '“$text”';
  }

  @override
  String careBookingStepOf(int step, int total) {
    return 'Kuweka miadi · hatua $step kati ya $total';
  }

  @override
  String careStepOf(int step, int total) {
    return 'Hatua $step kati ya $total';
  }

  @override
  String get careMorning => 'Asubuhi';

  @override
  String get careAfternoon => 'Alasiri';

  @override
  String get careEvening => 'Jioni';

  @override
  String get carePreviousWeek => 'Wiki iliyopita';

  @override
  String get careNextWeek => 'Wiki ijayo';

  @override
  String get careDotMeansOpen =>
      'Kitone kinamaanisha kuna nafasi wazi siku hiyo.';

  @override
  String careSlotJustBooked(String time) {
    return '$time imechukuliwa sasa hivi na mtu mwingine';
  }

  @override
  String get careSlotJustBookedBody =>
      'Hujatozwa chochote. Chagua muda mwingine hapa chini.';

  @override
  String get careDismiss => 'Ondoa';

  @override
  String get careThatDidntWork => 'Hilo halikufanikiwa';

  @override
  String careNoTimesLeftOn(String weekday) {
    return 'Hakuna nafasi zilizobaki $weekday';
  }

  @override
  String get carePickDayWithDot =>
      'Chagua siku yenye kitone, au jaribu wiki ijayo.';

  @override
  String get careTimesInIst =>
      'Saa zinaonyeshwa kwa saa za eneo lako, Saa za India (IST).';

  @override
  String careSlotBookedSemantics(String time) {
    return '$time, imechukuliwa';
  }

  @override
  String get careShareBeforeSession => 'Shiriki kabla ya kipindi';

  @override
  String careShareConsentNote(String name) {
    return 'Wewe unachagua kile $name anachoweza kuona, na unaweza kuacha kushiriki wakati wowote. Hakuna kingine kutoka Mettafy kinachoshirikiwa.';
  }

  @override
  String careNameKind(String name, String kind) {
    return '$name · $kind';
  }

  @override
  String get careConsultationFee => 'Ada ya ushauri';

  @override
  String get careProSaving => 'Punguzo la Pro';

  @override
  String careMinusAmount(String amount) {
    return '−$amount';
  }

  @override
  String get careTaxesAndCharges => 'Kodi na ada';

  @override
  String get careIncluded => 'Imejumuishwa';

  @override
  String get careYouPay => 'Unalipa';

  @override
  String get careProSavingNote =>
      'Mettafy inalipia punguzo: mtaalamu wako bado anapata ada yake yote.';

  @override
  String get carePaymentPending => 'Malipo yanasubiri';

  @override
  String get careStatusCancelled => 'Imeghairiwa';

  @override
  String get careStatusCompleted => 'Imekamilika';

  @override
  String careModeMinutesName(String mode, int minutes, String name) {
    return '$mode · dak $minutes · $name';
  }

  @override
  String get careCheckPayment => 'Angalia malipo';

  @override
  String get careJoinNow => 'Jiunge sasa';

  @override
  String careJoinOpensBefore(int minutes) {
    return 'Kujiunga kunafunguka dak $minutes kabla';
  }

  @override
  String get careDetails => 'Maelezo';

  @override
  String get careBookAgain => 'Weka miadi tena';

  @override
  String get careGiveFeedback => 'Toa maoni';

  @override
  String get careBookAnotherTime => 'Weka muda mwingine';

  @override
  String get careEmptyUpcomingTitle => 'Bado hakuna miadi';

  @override
  String get careEmptyUpcomingBody =>
      'Ukiweka miadi ya ushauri itaonekana hapa, pamoja na kikumbusho kabla haijaanza.';

  @override
  String get careEmptyPastTitle => 'Hakuna ushauri uliopita';

  @override
  String get careEmptyPastBody => 'Vipindi ulivyohudhuria vitaorodheshwa hapa.';

  @override
  String get careEmptyCancelledTitle => 'Hakuna kilichoghairiwa';

  @override
  String get careEmptyCancelledBody =>
      'Miadi iliyoghairiwa na marejesho yake yanaonekana hapa.';

  @override
  String get careChooseTimeToContinue => 'Chagua muda ili kuendelea';

  @override
  String get careConfirmNewTime => 'Thibitisha muda mpya';

  @override
  String carePayAndConfirm(String amount) {
    return 'Lipa $amount na uthibitishe';
  }

  @override
  String get careContinue => 'Endelea';

  @override
  String get carePayOnWeb => 'Kwa sasa lipa kupitia wavuti.';

  @override
  String get carePaymentsUnavailable =>
      'Malipo hayapatikani kwa sasa. Hakuna kilichotozwa.';

  @override
  String careMoveAppointmentWith(String name) {
    return 'Hamisha miadi yako na $name';
  }

  @override
  String careChooseTimeWith(String name) {
    return 'Chagua muda na $name';
  }

  @override
  String careCurrently(String when) {
    return 'Kwa sasa $when';
  }

  @override
  String careMovingFreeUntil(String window) {
    return 'Kuhamisha ni bure hadi $window kabla ya kuanza.';
  }

  @override
  String careWhatShouldSee(String name) {
    return 'Ungependa $name aone nini?';
  }

  @override
  String careShareStepIntro(String name) {
    return '$name anaona tu kile unachowasha hapa, na kwa ushauri huu pekee. Kushiriki ni hiari; kipindi kinafanyika vyovyote vile.';
  }

  @override
  String get careNeverShared => 'Hakishirikiwi kamwe';

  @override
  String get careNeverSharedAi => 'Mazungumzo yako na mwenzako wa AI';

  @override
  String get careNeverSharedJournal =>
      'Maandishi ya shajara na rekodi za sauti';

  @override
  String get careNeverSharedOther => 'Chochote kutoka miadi mingine';

  @override
  String get careNoteLabel => 'Kuna kitu ungependa kuzungumzia? (hiari)';

  @override
  String get careNoteHint =>
      'Kwa mfano: kulala kumekuwa kugumu zaidi tangu tarehe ya mwisho ya kazi fulani';

  @override
  String get careNoteHelper =>
      'Siri yako. Inaonyeshwa kwenye miadi yako ili ukumbuke.';

  @override
  String get careCheckNewTime => 'Angalia muda mpya';

  @override
  String get careReviewAndPay => 'Pitia na ulipe';

  @override
  String careSlotModeMinutes(String when, String mode, int minutes) {
    return '$when · $mode · dak $minutes';
  }

  @override
  String careMovingFrom(String when) {
    return 'Inahamishwa kutoka $when';
  }

  @override
  String careSharingWith(String name) {
    return 'Unashiriki na $name';
  }

  @override
  String get careChange => 'Badilisha';

  @override
  String careProEndsBeforeSession(String date) {
    return 'Mpango wako wa Pro unaisha tarehe $date, kabla ya kipindi hiki. Punguzo linatumika kwa sababu unalipa sasa.';
  }

  @override
  String get carePayWith => 'Lipa kwa';

  @override
  String get careRazorpayCheckout => 'Malipo salama ya Razorpay';

  @override
  String get carePayDemoNote =>
      'Malipo yako katika hali ya majaribio. Wewe unachagua jinsi malipo yanavyoishia; hakuna kinachotozwa.';

  @override
  String get carePayWebOnlyNote =>
      'Kwa sasa lipa kupitia wavuti. Ukurasa wa malipo wa Razorpay unafunguka kwenye toleo la kivinjari la Mettafy.';

  @override
  String get carePayRazorpayNote =>
      'Kadi, UPI, benki ya mtandaoni au pochi ya kidijitali. Unaweka maelezo ya malipo kwenye Razorpay, kamwe si kwenye Mettafy.';

  @override
  String careSlotHeldWhilePay(int minutes) {
    return 'Nafasi yako imeshikiliwa kwa dakika $minutes unapolipa.';
  }

  @override
  String get careAddedToCalendar =>
      'Imeongezwa kwenye kalenda yako. Tukio limepewa jina “Miadi” tu.';

  @override
  String get careTryAnotherMethod => 'Jaribu njia nyingine';

  @override
  String get careTryAgain => 'Jaribu tena';

  @override
  String get carePaymentFailedTitle => 'Malipo hayakufaulu';

  @override
  String carePaymentFailedBody(String name, int minutes) {
    return 'Hujatozwa chochote. Nafasi yako na $name imeshikiliwa kwa dakika $minutes zaidi.';
  }

  @override
  String get carePaymentConfirmingTitle => 'Malipo yanathibitishwa';

  @override
  String get carePaymentConfirmingBody =>
      'Hii inaweza kuchukua hadi dakika moja. Tafadhali acha skrini hii wazi; nafasi yako imeshikiliwa.';

  @override
  String get careCheckStatus => 'Angalia hali';

  @override
  String get careNeedHelpWithPayment => 'Unahitaji msaada kuhusu malipo?';

  @override
  String get careHelpWithPayment => 'Msaada kuhusu malipo';

  @override
  String get careHelpWithPaymentBody =>
      'Ikiwa pesa zimetoka kwenye akaunti yako lakini miadi haijathibitishwa ndani ya saa moja, zitarudishwa kiotomatiki. Unaweza pia kuandikia timu ya msaada kutoka Mipangilio, ukitaja muda ulipolipa.';

  @override
  String careMovedTo(String weekday, String time) {
    return 'Imehamishwa hadi $weekday, $time';
  }

  @override
  String careMovedBody(String when, String name) {
    return '$when. $name ameambiwa. Kila kitu ulichochagua kushiriki kinabaki vilevile.';
  }

  @override
  String get careAddToCalendar => 'Ongeza kwenye kalenda';

  @override
  String get careYouAreBooked => 'Miadi yako imewekwa';

  @override
  String get careBookedBody =>
      'Tumetuma maelezo kwenye barua pepe yako. Hakuna chochote kuhusu miadi kitakachoonekana kwenye skrini iliyofungwa.';

  @override
  String careKindModeMinutes(String kind, String mode, int minutes) {
    return '$kind · $mode · dak $minutes';
  }

  @override
  String careSharingSummary(String items) {
    return 'Unashiriki: $items';
  }

  @override
  String get careStatusConfirmed => 'Imethibitishwa';

  @override
  String get carePaymentHeldBody =>
      'Nafasi yako imeshikiliwa. Hii inaweza kuchukua hadi dakika moja; tutakujulisha itakapothibitishwa.';

  @override
  String get carePaymentReceived => 'Malipo yamepokelewa. Miadi yako imewekwa.';

  @override
  String get carePaymentStillConfirming =>
      'Bado yanathibitishwa. Tutakujulisha.';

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
      'Kujiunga kunafunguka malipo yakithibitishwa';

  @override
  String get careJoinConsultation => 'Jiunge na ushauri';

  @override
  String careJoinOpensAt(String time) {
    return 'Kujiunga kunafunguka saa $time';
  }

  @override
  String get careTestCameraMic => 'Jaribu kamera na maikrofoni';

  @override
  String get careBeforeYouJoin => 'Kabla hujajiunga';

  @override
  String get careNoteWhatToTalkAbout => 'Andika unachotaka kuzungumzia';

  @override
  String careYourNoteValue(String note) {
    return 'Maelezo yako: $note';
  }

  @override
  String get careHowToPrepare => 'Jinsi ya kujiandaa';

  @override
  String get careReschedule => 'Badilisha muda';

  @override
  String get careCancel => 'Ghairi';

  @override
  String get careCancelAppointment => 'Ghairi miadi';

  @override
  String careFreeCancelUntil(String when) {
    return 'Unaweza kughairi au kubadilisha muda bure hadi $when. Baada ya hapo ada hairudishwi.';
  }

  @override
  String careWithinWindowNoRefund(String window) {
    return 'Huu ni ndani ya $window kabla ya kuanza, kwa hivyo ada hairudishwi ukighairi. Bado unaweza kubadilisha muda mara moja.';
  }

  @override
  String get careLockScreenNote =>
      'Hakuna chochote kuhusu miadi hii kinachoonekana kwenye skrini iliyofungwa. Vikumbusho husema tu “Una miadi”.';

  @override
  String careTimeModeMinutes(String time, String mode, int minutes) {
    return '$time · $mode · dak $minutes';
  }

  @override
  String get careHowWasIt => 'Ilikuwaje?';

  @override
  String get careThanksForFeedback => 'Asante kwa maoni yako';

  @override
  String get careBookFollowUp => 'Weka miadi ya ufuatiliaji';

  @override
  String get careWhatYouShared => 'Ulichoshiriki';

  @override
  String get careNothingIsShared => 'Hakuna kinachoshirikiwa';

  @override
  String careStillShared(String items) {
    return 'Bado inashirikiwa: $items';
  }

  @override
  String get careStop => 'Acha';

  @override
  String careNoLongerSees(String name) {
    return '$name hawezi tena kuona ulichoshiriki.';
  }

  @override
  String careYourCarePlanFrom(String name) {
    return 'Mpango wako wa matunzo kutoka kwa $name';
  }

  @override
  String get careCancelledTitle => 'Miadi yako imeghairiwa';

  @override
  String careCancelledBody(
    String when,
    String name,
    String amount,
    String period,
  ) {
    return '$when na $name. Marejesho yako ya $amount yatafika kwenye njia yako ya awali ya malipo ndani ya $period.';
  }

  @override
  String get careTipQuietPlace =>
      'Tafuta mahali tulivu na pa faragha na utumie vipokea sauti vya masikioni ukiweza.';

  @override
  String get careTipWifi =>
      'Jiunge kupitia Wi-Fi ikiwezekana. Sauti pekee inafanya kazi kwenye muunganisho dhaifu.';

  @override
  String get careTipJotDown =>
      'Andika mambo mawili au matatu unayotaka zaidi kuzungumzia.';

  @override
  String get careTipMedicines =>
      'Kuwa na orodha ya dawa zozote unazotumia, ikiwa inahusika.';

  @override
  String careNothingPreparedOk(String name) {
    return 'Ni sawa kufika bila kuandaa chochote. $name ataongoza mazungumzo.';
  }

  @override
  String careActionRowSemantics(String text, String action) {
    return '$text. $action';
  }

  @override
  String careWhatCanSee(String name) {
    return 'Kile $name anachoweza kuona';
  }

  @override
  String careManageSharingBody(String name) {
    return '$name anapoteza ufikiaji mara tu unapozima kipengele. Maelezo ya kitabibu anayoandika ni yake; unachoshiriki kinabaki chako.';
  }

  @override
  String get careDone => 'Imekamilika';

  @override
  String get careStopSharingEverything => 'Acha kushiriki kila kitu';

  @override
  String get careStarterSleep => 'Kulala kumekuwa kugumu zaidi siku hizi';

  @override
  String get careStarterWorry => 'Wasiwasi baada ya kazi';

  @override
  String get careStarterMedication => 'Maswali kuhusu dawa';

  @override
  String get careStarterScreening => 'Maana ya matokeo ya uchunguzi';

  @override
  String get careWhatToTalkAbout => 'Ungependa kuzungumzia nini?';

  @override
  String get careNotePrivate =>
      'Maelezo haya ni siri yako. Yataje kwenye kipindi ukitaka.';

  @override
  String get careYourNote => 'Maelezo yako';

  @override
  String get careNoteFewWords => 'Maneno machache yanatosha';

  @override
  String get careSaveNote => 'Hifadhi maelezo';

  @override
  String get careNoteSaved => 'Maelezo yamehifadhiwa';

  @override
  String get careCancelThisTitle => 'Ughairi miadi hii?';

  @override
  String careCancelRefundBody(String amount) {
    return 'Uko ndani ya kipindi cha kughairi bure, kwa hivyo $amount itarudishwa kwenye njia yako ya awali ya malipo.';
  }

  @override
  String careCancelNoRefundBody(String window) {
    return 'Hii ni chini ya $window kabla ya kuanza, kwa hivyo ada hairudishwi. Kubadilisha muda mara moja bado ni bure.';
  }

  @override
  String get careKeepAppointment => 'Baki na miadi yangu';

  @override
  String get careRescheduleInstead => 'Badilisha muda badala yake';

  @override
  String get careCancelFailed =>
      'Hatukuweza kughairi hii. Jaribu tena baada ya muda mfupi.';

  @override
  String careCancelDone(String name) {
    return 'Miadi imeghairiwa. $name ameambiwa.';
  }

  @override
  String careAppointmentsWebSubtitle(int minutes) {
    return 'Kujiunga kunafunguka dakika $minutes kabla ya kila ushauri. Wewe unaamua kile kila mtaalamu anachoweza kuona.';
  }

  @override
  String get careCarePlan => 'Mpango wa matunzo';

  @override
  String get careAppointmentNotFoundBodyWeb =>
      'Huenda imehamishwa au kuondolewa. Miadi yako mingine iko hapa chini.';

  @override
  String get careBook => 'Weka miadi';

  @override
  String get careBackToProfile => 'Rudi kwenye wasifu';

  @override
  String get careBack => 'Rudi';

  @override
  String get careYourBooking => 'Miadi yako';

  @override
  String get careSummaryWhen => 'Lini';

  @override
  String get careNotChosenYet => 'Bado haijachaguliwa';

  @override
  String get careSummaryConsultation => 'Ushauri';

  @override
  String get careSummarySharing => 'Kushiriki';

  @override
  String get careFindWebSubtitle =>
      'Madaktari wa akili, wanasaikolojia na washauri, kila mmoja amethibitishwa. Kila wasifu unaeleza kile mtaalamu huyo anachoweza na asichoweza kufanya.';

  @override
  String careFiltersCount(int count) {
    return 'Vichujio · $count';
  }

  @override
  String carePreviewOf(String name) {
    return 'Onyesho la $name';
  }

  @override
  String careFeeMinutes(String fee, int minutes) {
    return '$fee · dak $minutes';
  }

  @override
  String get careViewFullProfile => 'Tazama wasifu kamili';

  @override
  String get careNoPlanTitle => 'Bado hakuna mpango wa matunzo';

  @override
  String get careNoPlanBody =>
      'Baada ya ushauri, daktari wa akili au mwanasaikolojia anaweza kushiriki mpango nawe hapa.';

  @override
  String carePlanWebSubtitle(String name) {
    return 'Umeandikwa na $name. Wa kusoma tu: Mettafy inakusaidia kuufuata, na kamwe haiubadilishi.';
  }

  @override
  String get careWrittenByClinician => 'Umeandikwa na mtaalamu wako wa afya';

  @override
  String get careReadOnly => 'Wa kusoma tu';

  @override
  String careKindUpdated(String kind, String date) {
    return '$kind · umesasishwa $date';
  }

  @override
  String careOnlyAuthorCanChange(String name) {
    return 'Ni $name pekee anayeweza kubadilisha mpango huu. Mettafy na mwenzako wa AI wanaweza kukukumbusha kuuhusu, lakini kamwe hawaubadilishi.';
  }

  @override
  String get careThePlan => 'Mpango';

  @override
  String careInAuthorsWords(String name) {
    return 'Kwa maneno ya $name';
  }

  @override
  String get careGoalsFourWeeks => 'Malengo ya wiki nne zijazo';

  @override
  String get careFollowUpTasks => 'Kazi za ufuatiliaji';

  @override
  String careTasksDoneOf(int done, int total) {
    return '$done kati ya $total zako zimekamilika';
  }

  @override
  String careTaskMineSemantics(String title, String due, String done) {
    String _temp0 = intl.Intl.selectLogic(done, {
      'true': ', imekamilika',
      'other': '',
    });
    return '$title, kwa ajili yako, $due$_temp0';
  }

  @override
  String careTaskYouDue(String due) {
    return 'Wewe · $due';
  }

  @override
  String careOpenTask(String title) {
    return 'Fungua $title';
  }

  @override
  String careTaskTheirsSemantics(String title, String name, String due) {
    return '$title, kwa ajili ya $name, $due';
  }

  @override
  String careTaskNameDue(String name, String due) {
    return '$name · $due';
  }

  @override
  String get careTickingNote =>
      'Kuweka alama kwenye kazi kunafuatilia maendeleo yako. Hakubadilishi mpango.';

  @override
  String get careNextReview => 'Mapitio yajayo';

  @override
  String careReviewNotBooked(String when) {
    return '$when · bado haijawekwa';
  }

  @override
  String careBookedFor(String when) {
    return 'Imewekwa kwa $when';
  }

  @override
  String get careFindATime => 'Tafuta muda';

  @override
  String get careBetweenSessions => 'Kati ya vipindi';

  @override
  String get careHelpNow => 'Msaada sasa';

  @override
  String get careQuestionsAboutPlan =>
      'Una maswali kuhusu mpango? Yalete kwenye ushauri wako ujao.';

  @override
  String get careLeaveConsultationTitle => 'Uondoke kwenye ushauri?';

  @override
  String careLeaveConsultationBody(String time) {
    return 'Unaweza kujiunga tena kutoka kwenye miadi yako hadi saa $time.';
  }

  @override
  String get careStay => 'Baki';

  @override
  String get careLeave => 'Ondoka';

  @override
  String get careYourCameraPreview => 'Onyesho la kamera yako';

  @override
  String get careCameraNotAvailable => 'Kamera haipatikani';

  @override
  String get careStartingCamera => 'Tunawasha kamera yako…';

  @override
  String get careCameraIsOff => 'Kamera imezimwa';

  @override
  String get careCouldntConnect => 'Hatukuweza kukuunganisha';

  @override
  String get careCameraNotWorkingTitle => 'Kamera yako haifanyi kazi';

  @override
  String careCameraNotWorkingBody(String name) {
    return 'Unaweza kujiunga kwa sauti pekee huku ukiirekebisha. $name ataambiwa kuwa uko kwa sauti.';
  }

  @override
  String get careCheckCameraMic => 'Angalia kamera na maikrofoni yako';

  @override
  String get careReadyToJoin => 'Uko tayari kujiunga?';

  @override
  String get careDeviceCheckNote =>
      'Hakuna kinachorekodiwa wala kutumwa. Hii inaangalia vifaa vyako tu.';

  @override
  String careReadyToJoinBody(String when, String name) {
    return '$when na $name. Vipindi havirekodiwi kamwe.';
  }

  @override
  String get careMicPickingUp => 'Maikrofoni inapokea sauti';

  @override
  String get careMicIsOff => 'Maikrofoni imezimwa';

  @override
  String get careMuteMic => 'Zima maikrofoni';

  @override
  String get careUnmuteMic => 'Washa maikrofoni';

  @override
  String get careTurnCameraOff => 'Zima kamera';

  @override
  String get careTurnCameraOn => 'Washa kamera';

  @override
  String get careJoinWithAudio => 'Jiunge kwa sauti';

  @override
  String get careTestCameraAgain => 'Jaribu kamera tena';

  @override
  String get careEverythingWorks => 'Kila kitu kinafanya kazi';

  @override
  String get careMyCameraNotWorking => 'Kamera yangu haifanyi kazi';

  @override
  String get careClose => 'Funga';

  @override
  String get careDeviceCheck => 'Ukaguzi wa kifaa';

  @override
  String get careVideoConsultation => 'Ushauri kwa video';

  @override
  String get careNetGood => 'Muunganisho mzuri';

  @override
  String get careNetWeak => 'Muunganisho dhaifu';

  @override
  String get careNetReconnecting => 'Inaunganisha tena';

  @override
  String carePrivateSessionElapsed(String clock) {
    return 'Kipindi cha faragha, $clock zimepita';
  }

  @override
  String get carePrivateSession => 'Kipindi cha faragha';

  @override
  String carePrivateClock(String clock) {
    return 'Faragha · $clock';
  }

  @override
  String get carePrivate => 'Faragha';

  @override
  String careNetSemantics(String status) {
    return '$status. Maelezo ya muunganisho';
  }

  @override
  String careVideoOf(String name) {
    return 'Video ya $name';
  }

  @override
  String carePeerLeft(String name) {
    return '$name ameondoka kwenye simu';
  }

  @override
  String carePeerTold(String name) {
    return '$name ameambiwa kuwa uko hapa';
  }

  @override
  String get careConnecting => 'Inaunganisha…';

  @override
  String carePeerMutedCamOff(String name) {
    return 'Maikrofoni ya $name imezimwa · kamera imezimwa';
  }

  @override
  String get careCameraOff => 'Kamera imezimwa';

  @override
  String careStayHereRejoin(String name, String time) {
    return 'Baki hapa: $name anaweza kujiunga tena hadi saa $time.';
  }

  @override
  String careWaitingRoom(String name, String time) {
    return 'Uko kwenye chumba cha kusubiri. $name atakuruhusu kuingia saa $time.';
  }

  @override
  String get careYourCameraIsOff => 'Kamera yako imezimwa';

  @override
  String get careYou => 'Wewe';

  @override
  String get careYouAreMuted => 'Maikrofoni yako imezimwa';

  @override
  String get careCloseChat => 'Funga gumzo';

  @override
  String get careOpenChat => 'Fungua gumzo';

  @override
  String get careLeaveConsultation => 'Ondoka kwenye ushauri';

  @override
  String get careLeaveWaitingRoom => 'Ondoka kwenye chumba cha kusubiri';

  @override
  String get careSlowConnectionTitle => 'Muunganisho ni wa polepole';

  @override
  String get careSlowConnectionBody =>
      'Video inaweza kusimama. Sauti pekee inafanya kazi vizuri kwenye muunganisho dhaifu.';

  @override
  String get careAudioOnly => 'Sauti pekee';

  @override
  String get careOnAudio => 'Kwa sauti';

  @override
  String get careConnectionProblem => 'Tatizo la muunganisho';

  @override
  String careChatNotReady(String name) {
    return 'Gumzo linaunganika muda mfupi baada ya $name kujiunga. Jaribu tena baada ya muda mfupi.';
  }

  @override
  String get careConnection => 'Muunganisho';

  @override
  String get careNetGoodBody =>
      'Muunganisho wako ni mzuri. Video na sauti zinapaswa kuwa wazi.';

  @override
  String get careNetWeakBody =>
      'Muunganisho wako ni wa polepole. Video inaweza kusimama; kubadili kwenda sauti pekee kwa kawaida husaidia.';

  @override
  String get careNetReconnectingBody =>
      'Tulipoteza muunganisho kwa muda mfupi na tunaunganisha tena.';

  @override
  String get careSwitchToAudio => 'Badili kwenda sauti pekee';

  @override
  String get careTurnVideoOn => 'Washa video tena';

  @override
  String get careReconnectingEllipsis => 'Inaunganisha tena…';

  @override
  String get careReconnectingBody =>
      'Bado uko kwenye kipindi. Kwa kawaida hii inachukua sekunde chache; muda unaopoteza hauhesabiwi.';

  @override
  String get careLeaveInstead => 'Ondoka badala yake';

  @override
  String careFeedbackTitle(String name) {
    return 'Kipindi chako na $name kilikuwaje?';
  }

  @override
  String careFeedbackIntro(String name) {
    return 'Jibu lako linaenda kwa Mettafy, si kwa $name kwa jina.';
  }

  @override
  String get careFeedbackRatingGroup => 'Kipindi kilikuwaje';

  @override
  String get careFeedbackCommentLabel => 'Kuna kitu ungependa tujue?';

  @override
  String get careOptional => 'Hiari';

  @override
  String careFollowUpSuggested(String name) {
    return '$name amependekeza ufuatiliaji baada ya wiki mbili';
  }

  @override
  String get careCarePlanUnderAppointments =>
      'Mpango wako wa matunzo uko chini ya Miadi';

  @override
  String get careConcernSemantics =>
      'Kuna kitu hakikuwa sawa. Iombe timu ya matunzo iwasiliane nami';

  @override
  String get careConcernTitle => 'Kuna kitu hakikuwa sawa';

  @override
  String careConcernBody(String name) {
    return 'Timu ya matunzo ya Mettafy itawasiliana nawe kwa faragha. $name haambiwi nani aliyeliibua.';
  }

  @override
  String get careSendFeedback => 'Tuma maoni';

  @override
  String get careThankYou => 'Asante';

  @override
  String get careFeedbackThanksConcern =>
      'Tumepokea maoni yako. Mtu kutoka timu ya matunzo atawasiliana nawe ndani ya siku moja ya kazi.';

  @override
  String get careFeedbackThanks =>
      'Maoni yako yanasaidia kuweka huduma kwenye Mettafy salama na yenye manufaa.';

  @override
  String get careViewCarePlan => 'Tazama mpango wa matunzo';

  @override
  String get careSkip => 'Ruka';

  @override
  String get careSkipFeedback => 'Ruka maoni';

  @override
  String get commonLoading => 'Inapakia';

  @override
  String get commonLoadFailedTitle => 'Hatukuweza kupakia hiki';

  @override
  String get commonLoadFailedBody =>
      'Angalia muunganisho wako na ujaribu tena.';

  @override
  String get commonRetry => 'Jaribu tena';

  @override
  String get commonClose => 'Funga';

  @override
  String get commonCancel => 'Ghairi';

  @override
  String get commonConfirm => 'Thibitisha';

  @override
  String get commonCompanionTyping => 'Mwenzako anaandika';

  @override
  String get commonScreenBeingBuilt => 'Skrini hii bado inajengwa.';

  @override
  String commonNumberCopied(String number) {
    return '$number imenakiliwa. Piga kutoka kwenye simu yako.';
  }

  @override
  String commonNamedNumberCopied(String name, String number) {
    return '$name · $number imenakiliwa. Piga kutoka kwenye simu yako.';
  }

  @override
  String get commonMoodPrompt => 'Unajisikiaje sasa hivi?';

  @override
  String get commonGetHelpNow => 'Pata msaada sasa';

  @override
  String get shellNotFoundGoStart => 'Nenda mwanzo';

  @override
  String get shellNotFoundBackWorkspace => 'Rudi kwenye eneo lako la kazi';

  @override
  String get shellNotFoundBackAdmin => 'Rudi kwenye muhtasari wa msimamizi';

  @override
  String get shellNotFoundBackHome => 'Rudi nyumbani';

  @override
  String get shellNotFoundTitle => 'Hatukuweza kupata ukurasa huo';

  @override
  String get shellNotFoundBody =>
      'Kiungo kinaweza kuwa cha zamani au kimeandikwa vibaya. Hakuna ulichohifadhi kilichoathirika.';

  @override
  String get shellOpenCompanion => 'Fungua mwenzako wa AI';

  @override
  String get commonCategoryYoga => 'Yoga';

  @override
  String get commonCategoryYogaLong => 'Yoga na mazoezi mepesi';

  @override
  String get commonCategoryMeditation => 'Kutafakari';

  @override
  String get commonCategoryBreathing => 'Kupumua';

  @override
  String get commonCategorySleep => 'Usingizi';

  @override
  String get commonCategorySleepLong => 'Msaada wa usingizi';

  @override
  String get commonCategoryStress => 'Msongo';

  @override
  String get commonCategoryStressLong => 'Kudhibiti msongo';

  @override
  String get commonCategoryActivation => 'Kuchangamka';

  @override
  String get commonCategoryActivationLong => 'Kuchangamsha tabia';

  @override
  String get commonCategoryReflection => 'Kutafakari kwa kina';

  @override
  String get commonCategoryReflectionLong => 'Kutafakari na kuandika shajara';

  @override
  String get commonCategoryLearning => 'Kujifunza';

  @override
  String get commonCategoryLearningLong => 'Elimu ya mtindo wa maisha';

  @override
  String get commonSlotMorning => 'Asubuhi';

  @override
  String get commonSlotMidday => 'Mchana';

  @override
  String get commonSlotAfternoon => 'Alasiri';

  @override
  String get commonSlotEvening => 'Jioni';

  @override
  String get commonSlotBeforeSleep => 'Kabla ya kulala';

  @override
  String get commonFormatVideo => 'Video';

  @override
  String get commonFormatAudioTranscript => 'Sauti pamoja na maandishi';

  @override
  String get commonFormatGuided => 'Kwa mwongozo';

  @override
  String commonActivityMeta(int minutes, String format) {
    return 'Dak $minutes · $format';
  }

  @override
  String get commonProPsychiatrist => 'Daktari wa akili';

  @override
  String get commonProPsychiatristScope =>
      'Anaweza kutathmini, kutambua tatizo na kuandika dawa.';

  @override
  String get commonProClinicalPsychologist => 'Mwanasaikolojia wa kitabibu';

  @override
  String get commonProClinicalPsychologistScope =>
      'Anaweza kutathmini na kutoa tiba ya kisaikolojia.';

  @override
  String get commonProCounsellingPsychologist => 'Mwanasaikolojia mshauri';

  @override
  String get commonProCounsellingPsychologistScope =>
      'Tiba ya mazungumzo na msaada wenye mpangilio.';

  @override
  String get commonProCounsellor => 'Mshauri';

  @override
  String get commonProCounsellorScope =>
      'Msaada wa mazungumzo kwa changamoto za kila siku.';

  @override
  String commonProTitle(String kind, String credentials) {
    return '$kind · $credentials';
  }

  @override
  String get commonModeVideo => 'Video';

  @override
  String get commonModeAudio => 'Sauti';

  @override
  String get commonModeInPerson => 'Ana kwa ana';

  @override
  String get commonModeChat => 'Gumzo';

  @override
  String get commonMoodRough => 'Vigumu';

  @override
  String get commonMoodLow => 'Chini';

  @override
  String get commonMoodOkay => 'Sawa';

  @override
  String get commonMoodGood => 'Vizuri';

  @override
  String get commonMoodGreat => 'Vizuri sana';

  @override
  String get commonBandTypical => 'Kiwango cha kawaida';

  @override
  String get commonBandMild => 'Dalili kiasi';

  @override
  String get commonBandElevated => 'Inafaa kuangaliwa zaidi';

  @override
  String get shellNavHome => 'Nyumbani';

  @override
  String get shellNavExplore => 'Gundua';

  @override
  String get shellNavAssess => 'Tathmini';

  @override
  String get shellNavInsights => 'Maarifa';

  @override
  String get shellNavProfile => 'Wasifu';

  @override
  String get shellNavMyWellness => 'Ustawi Wangu';

  @override
  String get shellNavAssessments => 'Tathmini';

  @override
  String get shellNavAiCompanion => 'Mwenzako wa AI';

  @override
  String get shellNavDailyRoutine => 'Utaratibu wa Kila Siku';

  @override
  String get shellNavYogaMeditation => 'Yoga na Kutafakari';

  @override
  String get shellNavBreathing => 'Kupumua';

  @override
  String get shellNavSleepStress => 'Usingizi na Msongo';

  @override
  String get shellNavProgressInsights => 'Maendeleo na Maarifa';

  @override
  String get shellNavFindProfessional => 'Tafuta Mtaalamu';

  @override
  String get shellNavAppointments => 'Miadi';

  @override
  String get shellNavResources => 'Rasilimali';

  @override
  String get shellNavSettings => 'Mipangilio';

  @override
  String get shellNavOverview => 'Muhtasari';

  @override
  String get shellNavMyClients => 'Wateja Wangu';

  @override
  String get shellNavClientInsights => 'Maarifa ya Wateja';

  @override
  String get shellNavClinicalNotes => 'Maelezo ya Kitabibu';

  @override
  String get shellNavCarePlans => 'Mipango ya Matunzo';

  @override
  String get shellNavMessages => 'Ujumbe';

  @override
  String get shellNavAvailability => 'Upatikanaji';

  @override
  String get shellNavReports => 'Ripoti';

  @override
  String get shellNavUsers => 'Watumiaji';

  @override
  String get shellNavProfessionals => 'Wataalamu';

  @override
  String get shellNavClinicalContent => 'Maudhui ya Kitabibu';

  @override
  String get shellNavAssessmentInstruments => 'Vifaa vya Tathmini';

  @override
  String get shellNavWellnessLibrary => 'Maktaba ya Ustawi';

  @override
  String get shellNavAiGovernance => 'Usimamizi wa AI';

  @override
  String get shellNavSafetyEvents => 'Matukio ya Usalama';

  @override
  String get shellNavSubscriptions => 'Usajili';

  @override
  String get shellNavPayments => 'Malipo';

  @override
  String get shellNavAnalytics => 'Takwimu';

  @override
  String get shellNavAuditLogs => 'Kumbukumbu za Ukaguzi';

  @override
  String get shellNavPrimary => 'Kuu';

  @override
  String get shellNavMain => 'Kuu';

  @override
  String get shellSearchHint => 'Tafuta vipindi, matokeo, watu';

  @override
  String get shellSearchHintAdmin => 'Tafuta watu, maudhui, matukio';

  @override
  String get shellSearchHintPro => 'Tafuta wateja, maelezo, miadi';

  @override
  String get shellSwitchTheme => 'Badilisha mandhari';

  @override
  String get shellNotifications => 'Arifa';

  @override
  String get shellYourProfile => 'Wasifu wako';

  @override
  String get shellUrgentHelp => 'Msaada wa haraka';

  @override
  String get shellRoleAdmin => 'Msimamizi';

  @override
  String get shellRoleProfessional => 'Mtaalamu';

  @override
  String get commonSignOut => 'Toka';

  @override
  String get apiOffline => 'Huko nje ya mtandao au seva haipatikani.';

  @override
  String get apiTimeout =>
      'Hii inachukua muda zaidi ya kawaida. Jaribu tena baada ya muda mfupi.';

  @override
  String get apiForbidden => 'Huna ruhusa ya kufikia hiki.';

  @override
  String get apiNotFound => 'Hatukuweza kupata hicho.';

  @override
  String get apiServerError =>
      'Kuna hitilafu upande wetu. Jaribu tena baada ya muda mfupi.';

  @override
  String get apiGenericError => 'Kuna hitilafu. Jaribu tena.';

  @override
  String get flagCompanionPausedTitle => 'Mwenzako wa AI amesitishwa kwa muda';

  @override
  String get flagCompanionPausedBody =>
      'Tumemsitisha mwenzako kwa muda mfupi. Mazungumzo yako yako salama. Kupumua, mazoezi na kujiangalia bado vinafanya kazi.';

  @override
  String get flagCapturePausedTitle => 'Kujiangalia kwa video kumesitishwa';

  @override
  String get flagCapturePausedBody =>
      'Tumesitisha kujiangalia kwa video kwa muda mfupi. Kujiangalia kwa maandishi kunafaa vilevile leo.';

  @override
  String get flagVideoCallsPausedTitle => 'Ushauri kwa video umesitishwa';

  @override
  String get flagVideoCallsPausedBody =>
      'Tumesitisha ushauri kwa video kwa muda mfupi. Miadi yako haijaathirika: mtaalamu wako atawasiliana nawe kuhusu jinsi ya kukutana.';

  @override
  String get flagBookingPausedTitle => 'Uwekaji wa miadi mipya umesitishwa';

  @override
  String get flagBookingPausedBody =>
      'Tumesitisha uwekaji wa miadi mipya kwa muda mfupi. Miadi yako iliyopo haijabadilika.';

  @override
  String flagPausedBody(String reason) {
    return '$reason\n\nIkiwa unahitaji msaada sasa hivi, msaada unapatikana kila wakati.';
  }

  @override
  String callChatWith(String name) {
    return 'Gumzo na $name';
  }

  @override
  String get callChat => 'Gumzo';

  @override
  String get callCloseChat => 'Funga gumzo';

  @override
  String callChatPrivacy(String name) {
    return 'Ni wewe na $name tu mnaoona ujumbe huu. Haihifadhiwi.';
  }

  @override
  String get callChatEmpty =>
      'Andika hapa ikiwa kitu ni rahisi kuandika kuliko kusema.';

  @override
  String get callWriteMessage => 'Andika ujumbe';

  @override
  String get callSendMessage => 'Tuma ujumbe';

  @override
  String get callMicUnavailable =>
      'Hatuwezi kufikia maikrofoni yako. Hakikisha kivinjari au programu inaruhusiwa kuitumia, kisha ujaribu tena.';

  @override
  String get callStartFailed =>
      'Hatukuweza kuanzisha simu kwenye kifaa hiki. Tafadhali jaribu kujiunga tena.';

  @override
  String get callConnectionLost =>
      'Muunganisho umekatika. Toka na ujiunge tena, au angalia intaneti yako.';

  @override
  String get commonShowPassword => 'Onyesha nenosiri';

  @override
  String get commonHidePassword => 'Ficha nenosiri';

  @override
  String get commonSearch => 'Tafuta';

  @override
  String get commonBack => 'Rudi';

  @override
  String get commonBreadcrumb => 'Njia ya kurasa';

  @override
  String commonRemoveItem(String item) {
    return 'Ondoa $item';
  }

  @override
  String commonPositionOf(String position, String duration) {
    return '$position kati ya $duration';
  }

  @override
  String get commonAiCompanion => 'Mwenzako wa AI';

  @override
  String commonStepOf(int current, int total) {
    return 'Hatua $current kati ya $total';
  }

  @override
  String get compSourceReviewed =>
      'Taarifa za jumla za ustawi zilizoandikwa kwa ajili ya Mettafy · si ushauri wa kitabibu';

  @override
  String get compSourceFallback => 'Chanzo';

  @override
  String get compTopicDifficultDay => 'Siku ngumu';

  @override
  String get compTopicDifficultDayOpener => 'Nimekuwa na siku ngumu kazini.';

  @override
  String get compTopicSleep => 'Shida ya kulala';

  @override
  String get compTopicSleepOpener => 'Ninapata shida ya kulala.';

  @override
  String get compTopicWorry => 'Wasiwasi usioniondoka';

  @override
  String get compTopicWorryOpener => 'Kuna wasiwasi ambao hauniondoki.';

  @override
  String get compTopicLow => 'Kujisikia chini';

  @override
  String get compTopicLowOpener => 'Ninajisikia chini.';

  @override
  String get compTopicGood => 'Jambo zuri limetokea';

  @override
  String get compTopicGoodOpener => 'Jambo zuri limetokea leo.';

  @override
  String get compTopicUnsure => 'Sijui nianzie wapi';

  @override
  String get compTopicUnsureOpener => 'Sijui nianzie wapi.';

  @override
  String get compPromptCantSwitchOff => 'Siwezi kutuliza akili usiku huu';

  @override
  String get compPromptPlanTomorrow => 'Nisaidie kupanga kesho';

  @override
  String get compPromptFeelingLow => 'Ninajisikia chini kidogo';

  @override
  String get compPromptTellMore => 'Niambie zaidi';

  @override
  String get compPromptGuideMe => 'Niongoze hatua kwa hatua';

  @override
  String get compPromptSomethingElse => 'Kitu kingine';

  @override
  String get compReflect1 => 'Ungeielezaje siku ya leo kwa maneno machache?';

  @override
  String get compReflect2 =>
      'Ni jambo gani moja la leo ambalo bado liko akilini mwako?';

  @override
  String get compReflect3 => 'Ungemwambia nini rafiki anayejisikia hivi?';

  @override
  String get compReflect4 =>
      'Ni jambo gani moja dogo linaloweza kusaidia kesho?';

  @override
  String get compMoodTense => 'Wasiwasi';

  @override
  String get compMoodTired => 'Uchovu';

  @override
  String get compMoodFlat => 'Bila hisia';

  @override
  String get compMoodRestless => 'Kutotulia';

  @override
  String get compMoodHopeful => 'Matumaini';

  @override
  String get compMoodCalm => 'Utulivu';

  @override
  String get compToday => 'Leo';

  @override
  String get compYesterday => 'Jana';

  @override
  String get compConversationFallback => 'Mazungumzo';

  @override
  String get compVoiceIdleTitle => 'Niko tayari ukiwa tayari';

  @override
  String get compVoiceIdleCaption => 'Andika hapa chini ungetaka kusema nini.';

  @override
  String get compVoiceMicUnavailable => 'Usemi bado haupatikani';

  @override
  String get compVoiceListeningTitle => 'Ninasikiliza';

  @override
  String get compVoiceListeningCaption => 'Ninasikiliza.';

  @override
  String get compVoiceProcessingTitle => 'Ninafikiri';

  @override
  String get compVoiceProcessingCaption => 'Subiri kidogo.';

  @override
  String get compVoiceMute => 'Zima maikrofoni';

  @override
  String get compVoiceSpeakingTitle => 'Ninazungumza';

  @override
  String get compVoiceSpeakingCaption => 'Jibu linaonekana hapa kama manukuu.';

  @override
  String get compVoiceInterrupt => 'Katiza na uzungumze';

  @override
  String get compVoiceMutedTitle => 'Maikrofoni yako imezimwa';

  @override
  String get compVoiceMutedCaption =>
      'Mwenzako hawezi kukusikia. Gusa maikrofoni ili kuiwasha.';

  @override
  String get compVoiceUnmute => 'Washa maikrofoni';

  @override
  String get compVoiceErrorTitle => 'Sikusikia vizuri';

  @override
  String get compVoiceErrorCaption =>
      'Kulikuwa na tatizo la sauti. Hakuna kilichopotea.';

  @override
  String get compVoiceTryAgain => 'Jaribu tena';

  @override
  String get compVoiceDisconnectedTitle => 'Muunganisho umekatika';

  @override
  String get compVoiceDisconnectedCaption =>
      'Mazungumzo yako hadi sasa yamehifadhiwa. Unaweza kuunganisha tena au kuendelea kwa kuandika.';

  @override
  String get compVoiceReconnect => 'Unganisha tena';

  @override
  String get compVoiceModeIdle => 'Tulivu';

  @override
  String get compVoiceModeListening => 'Kusikiliza';

  @override
  String get compVoiceModeProcessing => 'Kuchakata';

  @override
  String get compVoiceModeSpeaking => 'Kuzungumza';

  @override
  String get compVoiceModeMuted => 'Imezimwa sauti';

  @override
  String get compVoiceModeError => 'Hitilafu';

  @override
  String get compVoiceModeDisconnected => 'Imekatika';

  @override
  String get compVoiceTextOnlyNotice =>
      'Usemi bado haujawashwa. Andika hapa chini ungetaka kusema nini; jibu linaonekana kama manukuu.';

  @override
  String get compVoiceGreeting =>
      'Habari. Niambie kilicho akilini mwako wakati wowote ukiwa tayari.';

  @override
  String get compVoiceNeedsConsent =>
      'Mwenzako anahitaji ruhusa yako kutumia AI kwanza. Gusa Andika badala yake ili kuruhusu.';

  @override
  String get compVoiceNothingLost =>
      'Hakuna kilichopotea. Jaribu tena baada ya muda mfupi.';

  @override
  String get compSourceSheetTitle => 'Chanzo';

  @override
  String get compExplainsTitle => 'Mwenzako anaeleza, hatambui magonjwa';

  @override
  String get compExplainsBody =>
      'Majibu yanatoka kwenye vyanzo vilivyoidhinishwa na yanaandikwa na AI. Ni mtaalamu aliyehitimu pekee anayeweza kutambua ugonjwa au kupendekeza matibabu.';

  @override
  String get compUrgentHelp => 'Msaada wa haraka';

  @override
  String compUrgentBody(String crisisLine) {
    return 'Ikiwa hujisikii salama au uko katika dharura, huhitaji kusubiri. Wasiliana na huduma za dharura za eneo lako, au piga $crisisLine. Wanajibu mchana na usiku, bure na kwa siri.';
  }

  @override
  String get compUrgentAiNote => 'Mwenzako ni AI na hawezi kukutumia msaada.';

  @override
  String get compOpenHelpNow => 'Fungua Msaada sasa';

  @override
  String get compTalkToProfessional => 'Zungumza na mtaalamu';

  @override
  String get compMenuTitle => 'Mazungumzo na faragha';

  @override
  String get compPrivateConversation => 'Mazungumzo ya faragha';

  @override
  String get compPrivateOn =>
      'Imewashwa: mazungumzo haya hayahifadhiwi na hakuna muhtasari unaowekwa.';

  @override
  String get compPrivateOff =>
      'Imezimwa: yanahifadhiwa kwenye historia yako, yanaonekana kwako pekee.';

  @override
  String get compConversationHistory => 'Historia ya mazungumzo';

  @override
  String get compNewConversation => 'Mazungumzo mapya';

  @override
  String get compEndSummarise => 'Maliza na ufupishe';

  @override
  String get compShownOnceDiscarded => 'Huonyeshwa mara moja, kisha hufutwa';

  @override
  String get compDeleteThisConversation => 'Futa mazungumzo haya';

  @override
  String get compConversationDeleted => 'Mazungumzo yamefutwa';

  @override
  String get compDeleteAllTitle => 'Ufute mazungumzo yote?';

  @override
  String get compDeleteOneTitle => 'Ufute mazungumzo haya?';

  @override
  String get compDeleteAllBody =>
      'Kila mazungumzo na muhtasari vinaondolewa kwenye akaunti yako mara moja. Hili haliwezi kutenduliwa.';

  @override
  String get compDeleteOneBody =>
      'Ujumbe na muhtasari wowote vinaondolewa kwenye akaunti yako mara moja. Hili haliwezi kutenduliwa.';

  @override
  String get compDeleteAll => 'Futa yote';

  @override
  String get compDelete => 'Futa';

  @override
  String get compStopSharing => 'Acha kushiriki muhtasari';

  @override
  String compShareWith(String name) {
    return 'Shiriki muhtasari na $name';
  }

  @override
  String get compYourProfessional => 'mtaalamu wako';

  @override
  String get compSharedSubtitle =>
      'Mtaalamu wako anaweza kuona muhtasari huu, si ujumbe.';

  @override
  String get compShareSubtitle =>
      'Ni muhtasari tu unaoshirikiwa, kamwe si ujumbe.';

  @override
  String get compShareNeedsSummary =>
      'Ni muhtasari uliohifadhiwa tu unaoweza kushirikiwa. Maliza na ufupishe mazungumzo kwanza.';

  @override
  String get compSharingStopped => 'Kushiriki kumesitishwa';

  @override
  String get compSummaryShared => 'Muhtasari umeshirikiwa';

  @override
  String get compDeleteConversation => 'Futa mazungumzo';

  @override
  String get compPreviewStateTitle => 'Onyesha hali ya mwenzako';

  @override
  String get compPrevIntro => 'Utangulizi';

  @override
  String get compPrevStreaming => 'Jibu linaloingia';

  @override
  String get compPrevStreamingDesc =>
      'Vitone vya kuandika, kisha maneno yanafika';

  @override
  String get compPrevFailed => 'Jibu limeshindwa';

  @override
  String get compPrevFailedDesc =>
      'Nje ya mtandao au hitilafu ya mtoa huduma, pamoja na kujaribu tena';

  @override
  String get compPrevSafety => 'Kidirisha cha usalama';

  @override
  String get compPrevSafetyDesc =>
      'Huonyeshwa ujumbe unapoibua wasiwasi wa usalama';

  @override
  String get compPrevNewDesc => 'Gumzo tupu lenye mapendekezo ya kuanzia';

  @override
  String get compPrevPrivateDesc => 'Haihifadhiwi kwenye historia';

  @override
  String get compPrevTopics => 'Mada zinazopendekezwa';

  @override
  String get compPrevReflectDesc => 'Maswali 4';

  @override
  String get compPrevSummaryDesc => 'Muhtasari, shughuli, rufaa';

  @override
  String get compClose => 'Funga';

  @override
  String get compOrbIntroLabel => 'Duara la mwenzako';

  @override
  String get compIntroTitle => 'Kutana na mwenzako';

  @override
  String get compIntroBody =>
      'AI unayoweza kufikiri nayo kwa sauti. Inasikiliza, inakurudishia kile inachosikia na kupendekeza hatua ndogo zinazofuata.';

  @override
  String get compDiscAiLead => 'Ni AI, si mtaalamu wa afya.';

  @override
  String get compDiscAiBody =>
      'Haiwezi kutambua ugonjwa, kuandika dawa au kubadilisha mpango wa matunzo kutoka kwa mtaalamu wako.';

  @override
  String get compDiscPrivateLead => 'Mazungumzo ni siri yako.';

  @override
  String get compDiscPrivateBody =>
      'Futa yoyote kati yake, au yote, wakati wowote unapotaka.';

  @override
  String get compDiscUrgentLead => 'Mambo yakionekana ya dharura,';

  @override
  String get compDiscUrgentBody =>
      'itakuelekeza kwa watu wanaoweza kukusaidia mara moja.';

  @override
  String get compStartTalking => 'Anza kuzungumza';

  @override
  String get compUseVoice => 'Tumia sauti badala yake';

  @override
  String get compIntroConsent =>
      'Kuanza kunamaanisha unaruhusu AI kuchakata unachoandika au kusema. Unaweza kuzima hili kwenye Faragha wakati wowote.';

  @override
  String get compStartConversation => 'Anzisha mazungumzo';

  @override
  String get compWhatsOnMind => 'Nini kiko akilini mwako?';

  @override
  String get compFollowGuide => 'Au fuata mwongozo';

  @override
  String get compGuidedReflection => 'Kutafakari kwa mwongozo';

  @override
  String get compReflectMeta => 'Maswali 4 · dak 5';

  @override
  String get compMoodCheckIn => 'Kujiangalia hisia';

  @override
  String get compOneMin => 'Dak 1';

  @override
  String get compMoodQuestion => 'Unajisikiaje sasa hivi?';

  @override
  String get compMoodWordsQuestion => 'Kuna maneno yanayofaa?';

  @override
  String get compMoodNoteLabel => 'Ongeza maelezo, ukipenda';

  @override
  String get compMoodNoteHint => 'Nini kiko nyuma yake?';

  @override
  String get compMoodNoteHelper => 'Ni wewe tu unayeweza kuona hili.';

  @override
  String get compSaveCheckIn => 'Hifadhi';

  @override
  String compMoodMessage(String mood) {
    return 'Kujiangalia hisia: $mood.';
  }

  @override
  String compMoodMessageWords(String mood, String words) {
    return 'Kujiangalia hisia: $mood. Maneno yanayofaa: $words.';
  }

  @override
  String get compCheckInSaved => 'Kujiangalia kumehifadhiwa';

  @override
  String compReflectProgress(int current, int total) {
    return 'Kutafakari kwa mwongozo · $current kati ya $total';
  }

  @override
  String compReflectProgressLabel(int current, int total) {
    return 'Swali $current kati ya $total';
  }

  @override
  String get compFinish => 'Maliza';

  @override
  String get compCompanion => 'Mwenzako';

  @override
  String get compReflectNote => 'Sentensi moja inatosha. Hakuna jibu sahihi.';

  @override
  String get compReflectHint => 'Andika kadiri unavyopenda, kidogo au kingi';

  @override
  String get compSayItInstead => 'Sema badala yake';

  @override
  String get compSkipThis => 'Ruka hili';

  @override
  String get compFinishReflection => 'Maliza kutafakari';

  @override
  String get compNextPrompt => 'Swali linalofuata';

  @override
  String get compSummaryPrivateBody =>
      'Muhtasari huu unaonyeshwa mara moja na hauhifadhiwi.';

  @override
  String get compSummaryWriting =>
      'Tunaandika muhtasari mfupi. AI inaendeshwa kwenye seva ya Mettafy yenyewe, kwa hivyo hii inaweza kuchukua hadi dakika moja.';

  @override
  String get compSummaryErrorTitle => 'Hatukuweza kuandika muhtasari';

  @override
  String get compNothingToSummarise => 'Bado hakuna cha kufupisha';

  @override
  String get compNothingToSummariseBody =>
      'Mwambie mwenzako kitu kidogo kwanza, kisha urudi hapa.';

  @override
  String get compBackToConversation => 'Rudi kwenye mazungumzo';

  @override
  String get compThisConversation => 'Mazungumzo haya';

  @override
  String get compRecommendedNext => 'Inapendekezwa ifuatayo';

  @override
  String compActivityLine(String title, int minutes) {
    return '$title · dak $minutes';
  }

  @override
  String compActivityLineReason(String title, int minutes, String reason) {
    return '$title · dak $minutes · $reason';
  }

  @override
  String compMinutes(int minutes) {
    return 'Dak $minutes';
  }

  @override
  String compMinutesReason(int minutes, String reason) {
    return 'Dak $minutes · $reason';
  }

  @override
  String compActivitySuggested(int minutes) {
    return 'Dak $minutes · imependekezwa na mwenzako';
  }

  @override
  String get compTalkPersonTitle => 'Je, kuzungumza na mtu kungesaidia?';

  @override
  String get compTalkPersonBody =>
      'Ikiwa hili linaendelea kurudi, mwanasaikolojia au mshauri anaweza kulishughulikia pamoja nawe. Mwenzako hawezi kuchukua nafasi hiyo.';

  @override
  String get compSeeProfessionals => 'Tazama wataalamu';

  @override
  String compSummaryLabelAi(String label) {
    return '$label. Imeandikwa na AI kutokana na mazungumzo haya.';
  }

  @override
  String compSummaryLabelTemplate(String label) {
    return '$label. Imeandikwa kwa kiolezo maalum kwa sababu AI haikupatikana.';
  }

  @override
  String compLabelSentence(String label) {
    return '$label.';
  }

  @override
  String get compSummariesDisclaimer =>
      'Muhtasari huandikwa na AI. Si tathmini ya kitabibu.';

  @override
  String get compSessionSummary => 'Muhtasari wa kipindi';

  @override
  String get compAutomaticSummary => 'Muhtasari wa kiotomatiki';

  @override
  String get compAiSummary => 'Muhtasari wa AI';

  @override
  String get compSaveToInsights => 'Hifadhi kwenye maarifa';

  @override
  String get compDone => 'Imekamilika';

  @override
  String get compSavedToInsights => 'Imehifadhiwa kwenye maarifa';

  @override
  String compIdentitySemantics(String title) {
    return '$title. AI, si mtaalamu wa afya.';
  }

  @override
  String get compOrbLabel => 'Duara la mwenzako';

  @override
  String get compPrivateAiNotClinician => 'Faragha · AI · si mtaalamu wa afya';

  @override
  String get compAiNotClinician => 'AI · si mtaalamu wa afya';

  @override
  String get compSources => 'Vyanzo';

  @override
  String compSourceSemantics(String label) {
    return 'Chanzo: $label. Hufungua maelezo';
  }

  @override
  String get compNeedHelpTitle => 'Unahitaji msaada sasa hivi?';

  @override
  String compNeedHelpBody(String crisisLine) {
    return 'Ikiwa hujisikii salama au uko katika dharura, wasiliana na huduma za dharura za eneo lako au $crisisLine. Wanajibu mchana na usiku.';
  }

  @override
  String get compSafetyQuestion => 'Je, uko salama sasa hivi?';

  @override
  String compSafetyBody(String crisisLine) {
    return 'Huhitaji kukabiliana na hili peke yako. Mtu aliyefunzwa anaweza kuzungumza nawe sasa, bure na kwa siri: $crisisLine.';
  }

  @override
  String get compGetHelpNow => 'Pata msaada sasa';

  @override
  String get compFindProfessional => 'Tafuta mtaalamu';

  @override
  String get compSafeForNow => 'Niko salama kwa sasa';

  @override
  String get compPrivateNotSaved =>
      'Mazungumzo ya faragha · hayahifadhiwi kwenye historia';

  @override
  String compPrivateToYou(String when) {
    return 'Siri yako · $when';
  }

  @override
  String compStartedAt(String day, String time) {
    return '$day, $time';
  }

  @override
  String get compThinking => 'Mwenzako anafikiri';

  @override
  String get compAiRestingTitle => 'AI inapumzika sasa hivi';

  @override
  String get compAiRestingBody =>
      'Hilo lilikuwa jibu lililoandaliwa tayari, si la AI. Ujumbe wako umehifadhiwa. Jaribu tena baada ya dakika moja au mbili.';

  @override
  String get compCouldNotReplyTitle => 'Mwenzako hakuweza kujibu';

  @override
  String get compCouldNotReplyBody =>
      'Ujumbe wako umehifadhiwa. Jaribu tena, au rudi baadaye.';

  @override
  String get compRetry => 'Jaribu tena';

  @override
  String get compEmptyBody =>
      'Andika, au tumia sauti. Chagua pa kuanzia hapa chini ikiwa inasaidia.';

  @override
  String get compSafetyFirst => 'Usalama kwanza';

  @override
  String get compFixedReply => 'Jibu lililoandaliwa · AI haikupatikana';

  @override
  String get compYouSaid => 'Ulisema';

  @override
  String get compCompanionSaid => 'Mwenzako alisema';

  @override
  String get compConsentTitle => 'Uruhusu AI isome ujumbe wako?';

  @override
  String get compConsentBody =>
      'Mwenzako anahitaji ruhusa yako kuchakata unachoandika kwa kutumia AI. Inaendeshwa kwenye seva ya Mettafy yenyewe, haitumiki kamwe kutambua ugonjwa, na unaweza kuizima kwenye Faragha wakati wowote.';

  @override
  String get compSaving => 'Inahifadhi…';

  @override
  String get compAllowContinue => 'Ruhusu na uendelee';

  @override
  String get compHelpNow => 'Msaada sasa';

  @override
  String get compMessageField => 'Mwandikie mwenzako';

  @override
  String get compSwitchToVoice => 'Badili kwenda sauti';

  @override
  String get compShowWholeReply => 'Onyesha jibu lote';

  @override
  String get compSend => 'Tuma';

  @override
  String get compHistoryPrivacy =>
      'Ni wewe tu unayeweza kuona haya. Wataalamu huona mazungumzo pale tu unapochagua kushiriki muhtasari wake.';

  @override
  String get compConvoActions => 'Futa au shiriki mazungumzo haya';

  @override
  String get compNoConversations => 'Hakuna mazungumzo';

  @override
  String get compNoConversationsBody =>
      'Mazungumzo unayohifadhi yanaonekana hapa. Mazungumzo ya faragha hayahifadhiwi kamwe.';

  @override
  String get compAllDeleted => 'Mazungumzo yote yamefutwa';

  @override
  String get compDeleteAllConversations => 'Futa mazungumzo yote';

  @override
  String get compNotSummarised => 'Bado hayajafupishwa';

  @override
  String get compNotSummarisedBody =>
      'Fungua mazungumzo na uchague Maliza na ufupishe ili kuongeza muhtasari mfupi.';

  @override
  String get compContinueConversation => 'Endelea na mazungumzo';

  @override
  String get compHistoryLoadError => 'Hatukuweza kupakia mazungumzo yako';

  @override
  String get compCheckConnection => 'Angalia muunganisho wako na ujaribu tena.';

  @override
  String get compConversations => 'Mazungumzo';

  @override
  String get compHistorySubtitle =>
      'Muhtasari wa mliyozungumza. Futa yoyote wakati wowote unapotaka.';

  @override
  String get compBackToChat => 'Rudi kwenye gumzo';

  @override
  String get compVoicePreviewTitle => 'Onyesha hali ya sauti';

  @override
  String get compPreviewVoiceModes => 'Onyesha hali za sauti';

  @override
  String get compMinimiseVoice => 'Punguza dirisha la sauti';

  @override
  String get compVoiceSemantics => 'Sauti. AI, si mtaalamu wa afya.';

  @override
  String get compVoice => 'Sauti';

  @override
  String get compCaptionsOn => 'Manukuu yamewashwa';

  @override
  String get compCaptionsOff => 'Manukuu yamezimwa';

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
    return 'Pata msaada sasa · $crisisLine';
  }

  @override
  String get compVoiceTypeInstead => 'Andika badala yake';

  @override
  String get compEndVoice => 'Maliza mazungumzo ya sauti';

  @override
  String get compTranscript => 'Nakala ya maandishi';

  @override
  String get compTranscriptNote =>
      'Imehifadhiwa pamoja na mazungumzo haya. Sauti haihifadhiwi.';

  @override
  String get compYou => 'Wewe';

  @override
  String get compTypeWhatYouWouldSay => 'Andika ungetaka kusema nini';

  @override
  String get compBackToHome => 'Rudi Nyumbani';

  @override
  String get compAiCompanion => 'Mwenzako wa AI';

  @override
  String get compPreviewStates => 'Onyesha hali za mwenzako';

  @override
  String get compAnAiNotClinician => 'AI, si mtaalamu wa afya';

  @override
  String get compPanelBody =>
      'Inasikiliza na kupendekeza hatua ndogo zinazofuata. Haiwezi kutambua ugonjwa, kuandika dawa au kubadilisha mpango wako wa matunzo. Majibu yanaonyesha vyanzo vyake.';

  @override
  String get compGuides => 'Miongozo';

  @override
  String get compSummaryOfConversation => 'Muhtasari wa AI wa mazungumzo haya';

  @override
  String get compSuggestedForYou => 'Imependekezwa kwako';

  @override
  String get compPrivacy => 'Faragha';

  @override
  String get compPrivateShort =>
      'Haihifadhiwi kwenye historia, hakuna muhtasari unaowekwa.';

  @override
  String get compWellbeingDisclaimer =>
      'Mettafy inasaidia ustawi. Haitambui magonjwa.';

  @override
  String get appTitle => 'Mettafy';

  @override
  String get languageIndianGroup => 'Lugha za India';

  @override
  String get languageGlobalGroup => 'Lugha nyingine';

  @override
  String get languageCrisisTitle => 'Taarifa za dharura hubaki za hapa nchini';

  @override
  String languageCrisisBody(String crisisLine) {
    return 'Msaada sasa huonyesha $crisisLine na huduma za dharura za India kila wakati, lugha yoyote utakayochagua.';
  }

  @override
  String get languageAiTitle => 'Mwenzako anazungumza lugha yako';

  @override
  String get languageAiNote =>
      'Mwenzako hujibu kwa lugha unayochagua. Baadhi ya majibu yanaweza kuwa rahisi kuliko kwa Kiingereza tunapoendelea kuiboresha.';

  @override
  String get languageSaveFailed =>
      'Imebadilishwa kwenye kifaa hiki. Hatukuweza kuihifadhi kwenye akaunti yako; itajaribu tena wakati ujao.';

  @override
  String engageWelcomeDay(int day, int total) {
    return 'Siku $day kati ya $total';
  }

  @override
  String engageWelcomeProgress(int done, int total) {
    return '$done kati ya $total zimekamilika';
  }

  @override
  String get engageMilestoneThanks => 'Asante';

  @override
  String get engageRecapSee => 'Tazama maarifa yako';

  @override
  String get engageProgrammes => 'Programu';

  @override
  String get engageProgrammesIntro =>
      'Dakika chache kwa siku, kwa idadi fulani ya siku. Enda kwa kasi yako: kila siku inakusubiri hadi utakapokuwa tayari.';

  @override
  String get engageProgrammesExploreBody =>
      'Siku zenye mwongozo kwa usingizi, utulivu na msongo wa mawazo.';

  @override
  String engageProgrammeMeta(int days, String minutes) {
    return 'Siku $days · dak $minutes kwa siku';
  }

  @override
  String get engageWhyCheck =>
      'Imependekezwa kutokana na upimaji wako wa ustawi wa hivi karibuni';

  @override
  String get engageWhyGoal => 'Inaendana na lengo ulilochagua';

  @override
  String get engageDraft => 'Rasimu · inakaguliwa kitabibu';

  @override
  String get engageStart => 'Anza programu';

  @override
  String get engageContinue => 'Endelea';

  @override
  String engageProgress(int done, int total) {
    return 'Siku $done kati ya $total';
  }

  @override
  String engageDay(int n) {
    return 'Siku $n';
  }

  @override
  String get engageDayOpens => 'Itafunguka baada ya siku iliyotangulia';

  @override
  String get engageOpenPractice => 'Fungua zoezi';

  @override
  String get engageReflectOn => 'Cha kutafakari';

  @override
  String engageMarkDone(int n) {
    return 'Weka siku $n kuwa imekamilika';
  }

  @override
  String engageDayDone(int n) {
    return 'Siku $n imekamilika.';
  }

  @override
  String get engageFinished => 'Imekamilika. Baki na kilichokusaidia.';

  @override
  String get engageStartAgain => 'Anza upya';

  @override
  String get engageLeave => 'Simamisha programu hii';

  @override
  String engageLeaveTitle(String title) {
    return 'Simamisha $title?';
  }

  @override
  String get engageLeaveBody => 'Ukiianza tena baadaye, itaanza kutoka siku 1.';

  @override
  String get engageLeaveYes => 'Simamisha';

  @override
  String engageSwitchTitle(String title) {
    return 'Anza $title?';
  }

  @override
  String engageSwitchBody(String current) {
    return 'Hii itasimamisha $current. Programu moja kwa wakati huifanya iwe nyepesi.';
  }

  @override
  String get engageSwitchYes => 'Anza hii';

  @override
  String get engageTodayInProgramme => 'Leo katika programu yako';

  @override
  String engageTry(String title) {
    return 'Jaribu $title';
  }

  @override
  String get engageNotNow => 'Si sasa';

  @override
  String get engageNoProgrammes => 'Bado hakuna programu';

  @override
  String get engageNoProgrammesBody =>
      'Programu mpya zitaonekana hapa zikishakaguliwa.';

  @override
  String homeGoodMorning(String name) {
    return 'Habari za asubuhi, $name';
  }

  @override
  String homeGoodAfternoon(String name) {
    return 'Habari za mchana, $name';
  }

  @override
  String homeGoodEvening(String name) {
    return 'Habari za jioni, $name';
  }

  @override
  String homeWelcomeName(String name) {
    return 'Karibu, $name';
  }

  @override
  String get homeGoodMorningPlain => 'Habari za asubuhi';

  @override
  String get homeGoodAfternoonPlain => 'Habari za mchana';

  @override
  String get homeGoodEveningPlain => 'Habari za jioni';

  @override
  String get homeWelcomePlain => 'Karibu';

  @override
  String get homeNotifications => 'Arifa';

  @override
  String get homeYourProfile => 'Wasifu wako';

  @override
  String get homeWebSubtitleNew =>
      'Hatua ndogo zinaifanya Mettafy kuwa yako. Zifanye kwa mpangilio wowote.';

  @override
  String get homeWebSubtitle =>
      'Imebaki shughuli moja leo, na ushauri wa Alhamisi umethibitishwa.';

  @override
  String get homeDailyCheckIn => 'Kujiangalia kila siku';

  @override
  String get homeContinueRoutine => 'Endelea na utaratibu';

  @override
  String get homePreviewStates => 'Onyesha hali za nyumbani';

  @override
  String get homePreviewState => 'Onyesha hali ya nyumbani';

  @override
  String get homeNotDiagnoseFooter =>
      'Mettafy inasaidia ustawi. Haitambui magonjwa.';

  @override
  String get homeSignInToContinue => 'Ingia ili kuendelea';

  @override
  String get homeLeadNewUser => 'Mtumiaji Mpya';

  @override
  String get homeLeadReturning => 'Mtumiaji Anayerudi';

  @override
  String get homeLeadIncomplete => 'Tathmini Isiyokamilika';

  @override
  String get homeLeadCompleted => 'Tathmini Iliyokamilika';

  @override
  String get homeLeadAppointment => 'Miadi Ijayo';

  @override
  String get homeLeadInactive => 'Hakuna Shughuli za Karibuni';

  @override
  String get homeLeadReview => 'Inapendekezwa Kuonana na Mtaalamu';

  @override
  String homeCheckInsThisWeek(int count, int total) {
    return 'Umejiangalia mara $count kati ya $total wiki hii';
  }

  @override
  String get homeOverviewEyebrowWide => 'Muhtasari wa ustawi · wiki hii';

  @override
  String get homeThisWeek => 'Wiki hii';

  @override
  String get homeHeroTitle => 'Jioni zenye utulivu zaidi';

  @override
  String homeHeroBodyWide(int count, int days) {
    return 'Ulijiangalia siku $count kati ya $days zilizopita, na kupumzika jioni kunakuchukua muda mfupi kuliko wiki mbili zilizopita.';
  }

  @override
  String homeHeroBody(int count, int days) {
    return 'Ulijiangalia siku $count kati ya $days zilizopita, na kupumzika jioni kunakuchukua muda mfupi zaidi.';
  }

  @override
  String homeCountOfTotal(int count, int total) {
    return '$count kati ya $total';
  }

  @override
  String get homeStatCheckIns => 'Kujiangalia';

  @override
  String homeMinutes(int minutes) {
    return 'Dak $minutes';
  }

  @override
  String get homeStatPractice => 'Mazoezi';

  @override
  String get homeStatAverageSleep => 'Wastani wa usingizi';

  @override
  String get homeSeeInsights => 'Tazama maarifa';

  @override
  String get homeFirstStepsTitle => 'Hatua tatu ndogo za kuifanya iwe yako';

  @override
  String get homeFirstStepsBody =>
      'Zifanye kwa mpangilio wowote, au rudi baadaye.';

  @override
  String get homeFirstStepAccount => 'Fungua akaunti yako';

  @override
  String get homeFirstStepCheck => 'Fanya tathmini ya ustawi';

  @override
  String get homeFirstStepBreathing => 'Jaribu zoezi la kupumua';

  @override
  String homeStepsDone(int done, int total) {
    return 'Hatua $done kati ya $total zimekamilika';
  }

  @override
  String get homeResumeCheckTitle => 'Endelea na tathmini yako ya ustawi';

  @override
  String homeResumeCheckProgress(int answered, int total, int minutes) {
    return 'Umejibu $answered kati ya $total · zimebaki takriban dak $minutes';
  }

  @override
  String homeAnswered(int answered, int total) {
    return 'Umejibu $answered kati ya $total';
  }

  @override
  String get homeResumeCheckSaved =>
      'Majibu yako hadi sasa yamehifadhiwa kwenye akaunti yako.';

  @override
  String get homeResume => 'Endelea';

  @override
  String get homeResultReadyTitle => 'Tathmini yako ya ustawi iko tayari';

  @override
  String get homeCompletedToday => 'Imekamilika leo';

  @override
  String get homeResultReadyBody =>
      'Maeneo mengi yako katika kiwango cha kawaida. Usingizi unajitokeza kama eneo linalostahili kuangaliwa kidogo.';

  @override
  String get homeScreeningNotDiagnosis =>
      'Matokeo ya uchunguzi, si utambuzi wa ugonjwa.';

  @override
  String get homeViewResults => 'Tazama matokeo';

  @override
  String get homeNoCatchUpTitle => 'Huhitaji kufidia chochote';

  @override
  String get homeNoCatchUpBody =>
      'Imepita muda kidogo, na hilo ni sawa. Hakuna kilichopotea. Anza na dakika moja tu.';

  @override
  String get homeOneMinuteReset => 'Kutulia kwa dakika moja';

  @override
  String get homeLighterPlan => 'Mpango mwepesi';

  @override
  String get homeLighterPlanToast => 'Leo imebaki shughuli moja fupi tu';

  @override
  String get homeReviewTitle => 'Maoni ya mtaalamu yanaweza kusaidia';

  @override
  String get homeReviewBody =>
      'Uchunguzi wako wa karibuni unaonyesha inaweza kufaa kuzungumza mambo na mtaalamu aliyehitimu. Huu ni ushauri, si utambuzi wa ugonjwa.';

  @override
  String get homeFindProfessional => 'Tafuta mtaalamu';

  @override
  String get homeNotNow => 'Si sasa';

  @override
  String get homeToday => 'Leo';

  @override
  String get homeTomorrow => 'Kesho';

  @override
  String homeInDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Baada ya siku $days',
      one: 'Baada ya siku 1',
    );
    return '$_temp0';
  }

  @override
  String homeAppointmentWhen(String when) {
    return 'Miadi · $when';
  }

  @override
  String homeVideoConsultation(int minutes) {
    return 'Ushauri kwa video · dak $minutes';
  }

  @override
  String homeKindVideo(String kind, int minutes) {
    return '$kind · Video, dak $minutes';
  }

  @override
  String get homeDetails => 'Maelezo';

  @override
  String get homeReschedule => 'Badilisha muda';

  @override
  String get homeJoinOpens => 'Kujiunga kunafunguka dakika 10 kabla ya kuanza.';

  @override
  String get homeAppointmentsEyebrow => 'Miadi';

  @override
  String get homeNothingBooked => 'Hakuna miadi';

  @override
  String get homeNothingBookedBody =>
      'Ukitaka kuzungumza na mtu, unaweza kupata muda hapa.';

  @override
  String get homeMoodQuestion => 'Unajisikiaje sasa hivi?';

  @override
  String get homeTapToCheckIn => 'Gusa ili kujiangalia';

  @override
  String homeCheckInSavedMood(String mood) {
    return 'Kujiangalia kumehifadhiwa · $mood';
  }

  @override
  String get homeAddDetail => 'Ongeza maelezo';

  @override
  String get homeRoutineLoadError => 'Utaratibu wako haukupakia';

  @override
  String get homeDailyPlan => 'Mpango wa shughuli za kila siku';

  @override
  String get homeTodaysRoutine => 'Utaratibu wa leo';

  @override
  String homeDoneCount(int done, int total) {
    return '$done kati ya $total zimekamilika';
  }

  @override
  String get homeSeeAll => 'Tazama zote';

  @override
  String get homeNothingPlanned =>
      'Hakuna kilichopangwa leo. Kupumzika pia kunahesabika.';

  @override
  String homeRoutineMeta(String slot, int minutes) {
    return '$slot · dak $minutes';
  }

  @override
  String homeRoutineMetaWeb(String slot, int minutes, String category) {
    return '$slot · dak $minutes · $category';
  }

  @override
  String homeRoutineRowLabel(String title, String meta) {
    return '$title, $meta';
  }

  @override
  String homeRoutineSkipped(String meta) {
    return '$meta · imerukwa';
  }

  @override
  String get homeReplaceOrSkip => 'Badilisha au ruka';

  @override
  String get homeNotTodayTitle => 'Si leo?';

  @override
  String get homeSwapShorter => 'Badilisha kwa kitu kifupi zaidi';

  @override
  String get homeSwappedToast =>
      'Imebadilishwa kwa zoezi la kutuliza la dakika 3';

  @override
  String get homeSkipKeepWeek => 'Ruka kwa leo';

  @override
  String get homeSkippedToast => 'Imerukwa. Hilo ni sawa kabisa.';

  @override
  String get homeTalkItThrough => 'Zungumza kuhusu hilo';

  @override
  String get homeTalkPrompt => 'Ungependa kuzungumza kuhusu hilo?';

  @override
  String get homeAiCompanion => 'Mwenzako wa AI';

  @override
  String get homeHumanSupport => 'Msaada wa binadamu';

  @override
  String get homeAiNotClinician => 'AI · si mtaalamu wa afya';

  @override
  String get homeCompanionPrompt =>
      'Chochote kilicho akilini mwako, unaweza kukizungumza hapa kwa maneno yako mwenyewe.';

  @override
  String get homeContinueConversation => 'Endelea na mazungumzo';

  @override
  String get homeTalkByVoice => 'Zungumza kwa sauti';

  @override
  String get homeMoodWeekFew =>
      'Jiangalie siku chache zaidi ili kuona wiki yako ikijitokeza.';

  @override
  String get homeMoodWeekSteady => 'Thabiti katika siku ulizojiangalia.';

  @override
  String homeMoodWeekRange(String low, String high) {
    return 'Chini zaidi $low, juu zaidi $high.';
  }

  @override
  String get homeMoodMonthFew =>
      'Wiki chache zaidi za kujiangalia zitaonyesha mwelekeo wako.';

  @override
  String get homeMoodMonthUp =>
      'Mwelekeo wa kupanda taratibu katika wiki chache zilizopita.';

  @override
  String get homeMoodMonthDown => 'Chini kidogo kuliko wiki chache zilizopita.';

  @override
  String get homeMoodMonthSteady =>
      'Thabiti kiasi katika wiki chache zilizopita.';

  @override
  String get homeMoodThisWeek => 'Hisia wiki hii';

  @override
  String get homeMoodThisMonth => 'Hisia mwezi huu';

  @override
  String get homeRangeWeek => 'Wiki';

  @override
  String get homeRangeMonth => 'Mwezi';

  @override
  String homeChartLabel(String title, String summary) {
    return '$title. $summary';
  }

  @override
  String get homeAssessmentSummary => 'Muhtasari wa tathmini';

  @override
  String get homeMoodCheckTypical => 'Hali ya hisia · kiwango cha kawaida';

  @override
  String get homeTodayScreening => 'Leo · uchunguzi, si utambuzi wa ugonjwa';

  @override
  String get homeResultTypicalLabel =>
      'Matokeo katika sehemu ya kawaida ya kiwango';

  @override
  String get homeWellbeingCheck => 'Tathmini ya ustawi';

  @override
  String get homeSleepThisWeek => 'Usingizi wiki hii';

  @override
  String get homeSleep => 'Usingizi';

  @override
  String get homeAverage => 'wastani';

  @override
  String homeSleepChartLabel(String average) {
    return 'Usingizi kila usiku wiki hii, kutoka kwa kujiangalia kwako. Wastani $average.';
  }

  @override
  String homeSleepLongest(String day) {
    return 'Mrefu zaidi $day, kutoka kwa majibu yako ya kujiangalia.';
  }

  @override
  String get homeSleepEmpty =>
      'Jibu swali la usingizi unapojiangalia ili uone usiku wako hapa.';

  @override
  String get homeSupportTitle => 'Msaada, unapoutaka';

  @override
  String get homeSupportBody =>
      'Madaktari wa akili, wanasaikolojia na washauri wenye nafasi wiki hii.';

  @override
  String get homeNeedHelpNow => 'Unahitaji msaada sasa hivi?';

  @override
  String homeContactEmergency(String crisisLine) {
    return 'Wasiliana na huduma za dharura za eneo lako au $crisisLine.';
  }

  @override
  String get homeEyebrow => 'Nyumbani';

  @override
  String get homeCheckInSubtitle =>
      'Dakika moja ya kutambua hali yako. Hisia pekee ndizo zinahitajika; mengine yote ni hiari.';

  @override
  String get homeCancel => 'Ghairi';

  @override
  String get homeSaveCheckIn => 'Hifadhi';

  @override
  String get homeScaleEnergyQuestion => 'Nguvu zako ziko vipi?';

  @override
  String get homeEnergyLow => 'Chini';

  @override
  String get homeEnergySteady => 'Wastani';

  @override
  String get homeEnergyHigh => 'Juu';

  @override
  String get homeScaleSleepQuestion => 'Ulilalaje jana usiku?';

  @override
  String get homeSleepPoorly => 'Vibaya';

  @override
  String get homeSleepLightly => 'Kwa wepesi';

  @override
  String get homeSleepOkay => 'Sawa';

  @override
  String get homeSleepWell => 'Vizuri';

  @override
  String get homeScaleStressQuestion => 'Umehisi msongo kiasi gani leo?';

  @override
  String get homeStressVeryLittle => 'Kidogo sana';

  @override
  String get homeStressSome => 'Kiasi';

  @override
  String get homeStressQuiteALot => 'Mwingi';

  @override
  String get homeChooseOne => 'Chagua mmoja';

  @override
  String get homeOptional => 'Hiari';

  @override
  String get homeNoteLabel => 'Kuna kitu ungependa kukumbuka? (hiari)';

  @override
  String get homeNoteHint => 'Neno moja au mistari michache kuhusu leo';

  @override
  String get homeNoteHelper => 'Ni wewe tu unayeweza kuona maelezo haya.';

  @override
  String get homeCheckInPrivacy =>
      'Kujiangalia kunakusaidia kutambua mienendo kadiri muda unavyopita. Ni siri yako na si utambuzi wa ugonjwa. Ruka chochote unachotaka.';

  @override
  String get homeSupportSheetTitle => 'Huhitaji kukabiliana na hili peke yako';

  @override
  String get homeSupportSheetBody =>
      'Kujiangalia kwako kumehifadhiwa. Ulichoandika kinaonekana kuwa kigumu sana. Ikiwa unaweza kutekeleza mawazo ya kujidhuru, au hauko salama sasa hivi, tafadhali zungumza na mtu sasa.';

  @override
  String get homeCall => 'Piga simu';

  @override
  String get homeMoreHelp => 'Njia zaidi za kupata msaada sasa';

  @override
  String get homeBackToHome => 'Rudi Nyumbani';

  @override
  String get homeNotEmergency =>
      'Mettafy si huduma ya dharura na haifuatilii kujiangalia kwako.';

  @override
  String get homeConnectionError => 'Angalia muunganisho wako na ujaribu tena.';

  @override
  String get homeMarkAllRead => 'Weka zote kuwa zimesomwa';

  @override
  String get homeNotificationSettings => 'Mipangilio ya arifa';

  @override
  String get homeNotificationsNew => 'Mpya';

  @override
  String get homeNotificationsEarlier => 'Awali';

  @override
  String get homeAllCaughtUpSentence => 'Umesoma kila kitu.';

  @override
  String homeNewSinceLastLooked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mpya tangu ulipoangalia mara ya mwisho.',
      one: '1 mpya tangu ulipoangalia mara ya mwisho.',
    );
    return '$_temp0';
  }

  @override
  String homeNotificationLabel(String title, String body, String when) {
    return '$title. $body. $when';
  }

  @override
  String homeNotificationUnreadLabel(String title, String body, String when) {
    return 'Haijasomwa. $title. $body. $when';
  }

  @override
  String get homeNotificationPrivacy =>
      'Arifa hazionyeshi kamwe matokeo, majina ya wataalamu wala maandishi ya mazungumzo kwenye skrini iliyofungwa.';

  @override
  String get homeFilterAll => 'Zote';

  @override
  String get homeFilterUnread => 'Hazijasomwa';

  @override
  String homeFilterUnreadCount(int count) {
    return 'Hazijasomwa · $count';
  }

  @override
  String get homeAllCaughtUp => 'Umesoma kila kitu';

  @override
  String get homeAllCaughtUpBody =>
      'Vikumbusho na taarifa mpya zitaonekana hapa.';

  @override
  String get homeNothingHereYet => 'Bado hakuna kitu hapa';

  @override
  String get homeNothingHereYetBody =>
      'Vikumbusho, taarifa za miadi na mapitio yako ya kila wiki vitaonekana hapa.';

  @override
  String get homeShowAll => 'Onyesha zote';

  @override
  String get homeNotificationsLoadError => 'Hatukuweza kupakia arifa zako';

  @override
  String get homeJustNow => 'Sasa hivi';

  @override
  String homeMinutesAgo(int minutes) {
    return 'Dak $minutes zilizopita';
  }

  @override
  String homeHoursAgo(int hours) {
    return 'Saa $hours zilizopita';
  }

  @override
  String get homeYesterday => 'Jana';

  @override
  String get homeSkyNoteWaiting =>
      'Ujumbe uliojiandikia jana usiku unakusubiri hapo chini.';

  @override
  String homeSkyPracticeWeek(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Dakika $minutes',
      one: 'Dakika 1',
    );
    return '$_temp0 za mazoezi wiki hii. Kila kidogo kinaongeza.';
  }

  @override
  String homeSkyCheckInsWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'siku $count',
      one: 'siku 1',
    );
    return 'Ulijiangalia $_temp0 wiki hii.';
  }

  @override
  String get homeSkyFresh => 'Leo hatua moja ndogo inatosha.';

  @override
  String get homeSkyCaredToday => 'Leo tayari umejitengea muda.';

  @override
  String get homeMoodReplyLow =>
      'Asante kwa kuniambia. Tuifanye siku ya leo iwe nyepesi na ya upole.';

  @override
  String get homeMoodReplyOkay =>
      'Asante kwa kujiangalia. Hiki hapa kitu cha kukutuliza.';

  @override
  String get homeMoodReplyHigh => 'Vizuri sana. Tusaidie hisia hiyo idumu.';

  @override
  String get homeSupportStripTitle => 'Ungependa kuzungumza na mtu?';

  @override
  String get homeSupportStripBody =>
      'Msaada wa bure na wa siri unapatikana wakati wowote.';

  @override
  String get homeSupportStripAction => 'Msaada';

  @override
  String get homeMomentEyebrow => 'Muda wako wa leo';

  @override
  String get homeMomentWhyLow =>
      'Kitu kidogo na tulivu, mambo yanapohisi mazito. Hakuna cha kukosea.';

  @override
  String get homeMomentWhyHigh =>
      'Nyakati nzuri hudumu zaidi unaposimama kuzitambua.';

  @override
  String get homeMomentDone => 'Imekamilika kwa leo. Chochote zaidi ni ziada.';

  @override
  String get homeMomentBegin => 'Anza';

  @override
  String get homeMomentOtherIdeas => 'Mawazo mengine';

  @override
  String get homeMomentFewerIdeas => 'Mawazo machache';

  @override
  String get homeMomentOrIfYouPrefer => 'Au, ukipenda';

  @override
  String get homeMomentAllDone =>
      'Mpango wa leo umekamilika. Chochote zaidi ni ziada.';

  @override
  String get homeMomentExplore => 'Gundua mazoezi';

  @override
  String get homeSkyTitle => 'Anga lako';

  @override
  String get homeSkyStay => 'Nyota hubaki. Daima.';

  @override
  String homeSkyMoments(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nyakati $count za kujijali hadi sasa',
      one: 'Muda 1 wa kujijali hadi sasa',
      zero: 'Nyota yako ya kwanza iko umbali wa muda mmoja tu',
    );
    return '$_temp0';
  }

  @override
  String homeSkyNext(int next) {
    return 'Kila zoezi na kila kujiangalia huongeza nyota. Kundinyota jipya litatokea nyota zikifika $next.';
  }

  @override
  String homeSkyLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nyota $count',
      one: 'Nyota 1',
    );
    return '$_temp0, moja kwa kila muda wa kujijali';
  }

  @override
  String get homeFollowEyebrow => 'Tukiendelea tulipoishia';

  @override
  String get homeFollowBetter => 'Bora kuliko nilivyodhani';

  @override
  String get homeFollowStill => 'Bado kiko akilini';

  @override
  String get homeFollowTalk => 'Tuzungumze';

  @override
  String get homeFollowBetterReply =>
      'Ni vizuri kwamba ilienda vyema kuliko ulivyohofia. Inafaa kukumbuka wakati ujao.';

  @override
  String get homeFollowStillReply =>
      'Hilo ni sawa. Kukiweka pembeni kwa dakika chache kunaweza kusaidia, au tunaweza kukizungumza.';

  @override
  String get homePatternEyebrow => 'Mwelekeo wako unaanza kuonekana';

  @override
  String get homePatternBadge =>
      'Kinachokusaidia zaidi · kinakuja hivi karibuni';

  @override
  String homePatternBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kujiangalia mara $count zaidi',
      one: 'Kujiangalia mara moja zaidi',
    );
    return '$_temp0 na mwelekeo wako wa kwanza utaonekana hapa, kama zoezi gani hufanya jioni zako ziwe bora.';
  }

  @override
  String get homePatternReadyTitle => 'Mwelekeo wako wa kwanza uko tayari';

  @override
  String get homePatternReadyBody =>
      'Ona kile ambacho mara nyingi huboresha siku zako, kutokana na kujiangalia kwako mwenyewe.';

  @override
  String get homeThoughtEyebrow => 'Wazo la leo';

  @override
  String get homeThoughtAnother => 'Wazo jingine';

  @override
  String get homeThought1Head => 'Ipe jina ili kuituliza.';

  @override
  String get homeThought1Body =>
      'Kuweka hisia katika maneno kunaweza kuifanya ihisike ndogo kidogo.';

  @override
  String get homeThought2Head => 'Kupumzika ni sehemu ya safari.';

  @override
  String get homeThought2Body =>
      'Kupumzika sasa ndiko kunakokuwezesha kuendelea baadaye.';

  @override
  String get homeThought3Head => 'Pumzi yako iko nawe daima.';

  @override
  String get homeThought3Body =>
      'Kutoa pumzi polepole husaidia mwili wako kutulia.';

  @override
  String get homeThought4Head => 'Kidogo kina maana.';

  @override
  String get homeThought4Body => 'Dakika mbili za upole bado ni upole.';

  @override
  String get homeThought5Head => 'Hisia ni wageni.';

  @override
  String get homeThought5Body =>
      'Zinakuja, zinakaa kwa muda, kisha zinaondoka.';

  @override
  String get homeThought6Head => 'Kuwa rafiki yako mwenyewe.';

  @override
  String get homeThought6Body =>
      'Ungemwambia nini rafiki aliyepitia siku kama yako? Jaribu kujiambia hivyo.';

  @override
  String get homeThought7Head => 'Tambua jambo moja zuri.';

  @override
  String get homeThought7Body =>
      'Halihitaji kuwa kubwa. Kikombe cha moto, neno la upole, kipande cha anga.';

  @override
  String get homeNoteEyebrowWrite => 'Ujumbe kwa wewe wa kesho';

  @override
  String get homeNoteEyebrowRead => 'Ujumbe kutoka jana usiku';

  @override
  String get homeNotePrompt =>
      'Acha mstari mmoja wa upole kwa ajili ya asubuhi';

  @override
  String get homeTomorrowNoteHint => 'Umeiweza siku ya leo. Nenda polepole.';

  @override
  String get homeNoteSave => 'Uhifadhi kwa ajili ya kesho';

  @override
  String get homeNoteSaved => 'Umehifadhiwa. Utakusubiri utakapoamka.';

  @override
  String get homeNoteChange => 'Andika mwingine';

  @override
  String homeNoteWritten(String time) {
    return 'Uliandika saa $time';
  }

  @override
  String get homeNoteNotSaved =>
      'Ujumbe wako haukuhifadhiwa. Tafadhali jaribu tena.';

  @override
  String get homeRhythmTitle => 'Ungependa kujiangalia kwa upole lini?';

  @override
  String get homeRhythmBody =>
      'Kwa nyakati unazochagua tu, kamwe si zaidi ya mara mbili kwa siku. Unaweza kubadilisha wakati wowote kwenye Mipangilio.';

  @override
  String get homeRhythmMornings => 'Asubuhi';

  @override
  String get homeRhythmEvenings => 'Jioni';

  @override
  String get homeRhythmBoth => 'Zote mbili';

  @override
  String get homeRhythmNotNow => 'Si sasa';

  @override
  String get homeRhythmSaved =>
      'Tayari. Unaweza kubadilisha nyakati wakati wowote kwenye Mipangilio.';

  @override
  String get homeRhythmOff =>
      'Hakuna vikumbusho. Mettafy iko hapa kila unapoifungua.';

  @override
  String homeCompany(int count) {
    return 'Watu $count walichukua muda wa utulivu na Mettafy katika saa iliyopita';
  }

  @override
  String get homeWeekMoodDays => 'Hali katika siku ulizojiangalia';

  @override
  String homeWeekDayMood(String day, String mood) {
    return '$day: $mood';
  }

  @override
  String get homeWeekNoCheckIn => 'hakuna kujiangalia';

  @override
  String homeTomorrowEyebrow(String day) {
    return 'Kesho · $day';
  }

  @override
  String get homeTomorrowWaits =>
      'Itakuwa hapa wakati wowote utakapokuwa tayari.';

  @override
  String get insRangeWeek => 'Wiki';

  @override
  String get insRangeMonth => 'Mwezi';

  @override
  String get insRangeQuarter => 'Miezi 3';

  @override
  String get insRangeWeekPhrase => 'wiki hii';

  @override
  String get insRangeMonthPhrase => 'wiki nne zilizopita';

  @override
  String get insRangeQuarterPhrase => 'miezi mitatu iliyopita';

  @override
  String insPeriod(String start, String end) {
    return '$start hadi $end';
  }

  @override
  String get insMetricMood => 'Hisia';

  @override
  String get insMetricSleep => 'Usingizi';

  @override
  String get insMetricStress => 'Msongo';

  @override
  String get insMetricEnergy => 'Nguvu';

  @override
  String get insMetricPractice => 'Mazoezi';

  @override
  String get insMetricCheckins => 'Kujiangalia';

  @override
  String get insLegendMood => 'Hisia, kwa tathmini yako';

  @override
  String get insLegendSleep => 'Usingizi, saa (makadirio)';

  @override
  String get insLegendStress => 'Msongo, kwa tathmini yako';

  @override
  String get insLegendEnergy => 'Nguvu, kwa tathmini yako';

  @override
  String get insLegendPractice => 'Mazoezi, dakika';

  @override
  String get insLegendCheckins => 'Kujiangalia';

  @override
  String insMinutes(int count) {
    return 'Dak $count';
  }

  @override
  String get insCheckedIn => 'Umejiangalia';

  @override
  String get insNoCheckIn => 'Hukujiangalia';

  @override
  String insDaysOfTotal(int count, int total) {
    return 'Siku $count kati ya $total';
  }

  @override
  String insCountOfTotal(int count, int total) {
    return '$count kati ya $total';
  }

  @override
  String insHoursMinutes(int hours, String minutes) {
    return 'Saa $hours dak $minutes';
  }

  @override
  String get insYouAddedNote => 'Uliongeza maelezo.';

  @override
  String get insUsualForming => 'Kiwango chako cha kawaida bado kinajengeka.';

  @override
  String insUsualClose(String value) {
    return 'Karibu na kawaida yako ($value).';
  }

  @override
  String insUsualLower(String value) {
    return 'Chini kidogo ya kawaida yako ($value).';
  }

  @override
  String insUsualHigher(String value) {
    return 'Juu kidogo ya kawaida yako ($value).';
  }

  @override
  String insChartNoEntries(String metric, String range) {
    return '$metric: hakuna rekodi kwa $range.';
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
    return '$metric katika $range. Chini zaidi $low $lowDay, juu zaidi $high $highDay. $baseline';
  }

  @override
  String insChartEvent(String day, String note) {
    return '$day, $note';
  }

  @override
  String insChartWithMarkers(String summary, String markers) {
    return '$summary Zilizowekwa alama: $markers';
  }

  @override
  String get insSeeTrend => 'Tazama mwelekeo';

  @override
  String get insFindProfessional => 'Tafuta mtaalamu';

  @override
  String get insSignInToContinue => 'Ingia ili kuendelea';

  @override
  String get insStateReady => 'Muhtasari wenye data';

  @override
  String get insStateLoading => 'Inapakia';

  @override
  String get insStateEmpty => 'Tupu · bado hujajiangalia';

  @override
  String get insStateInsufficient =>
      'Kujenga msingi · chini ya mara 3 za kujiangalia';

  @override
  String get insStateConsent => 'Ridhaa ya mienendo inahitajika';

  @override
  String get insStateUpgrade => 'Inahitaji Mettafy Pro · mwonekano wa miezi 3';

  @override
  String get insStateError => 'Hitilafu';

  @override
  String get insSectionMoodStress => 'Hisia na msongo';

  @override
  String get insSectionMoodStressDesc =>
      'Wastani na siku ngapi uliongeza maelezo (kamwe si maelezo yenyewe)';

  @override
  String get insSectionSleep => 'Usingizi';

  @override
  String get insSectionSleepDesc =>
      'Wastani wa saa na usiku ulio chini ya kawaida yako';

  @override
  String get insSectionPractice => 'Mazoezi na utaratibu';

  @override
  String get insSectionPracticeDesc => 'Vipindi na dakika';

  @override
  String get insSectionCheckins => 'Uthabiti wa kujiangalia';

  @override
  String get insSectionCheckinsDesc => 'Siku ngapi ulijiangalia';

  @override
  String get insSectionNotes => 'Maelezo yako ya kujiangalia';

  @override
  String get insSectionNotesDesc =>
      'Imezimwa kwa chaguo-msingi. Maelezo yanabaki siri isipokuwa ukiyajumuisha';

  @override
  String get insSectionScreenings => 'Matokeo ya uchunguzi';

  @override
  String get insSectionScreeningsDesc =>
      'Matokeo ya karibuni tu. Matokeo ya uchunguzi, si utambuzi wa ugonjwa';

  @override
  String insChartCompared(String summary, String metric, String reading) {
    return '$summary Ikilinganishwa na $metric: $reading';
  }

  @override
  String get insLegendUsualRange => 'Kiwango chako cha kawaida';

  @override
  String get insLegendNoted => 'Kitu ulichoandika';

  @override
  String get insTableUsualForming => 'Kawaida bado inajengeka';

  @override
  String get insTableNearUsual => 'Karibu na kawaida yako';

  @override
  String get insTableAboveUsual => 'Juu ya kawaida yako';

  @override
  String get insTableBelowUsual => 'Chini ya kawaida yako';

  @override
  String get insTableDay => 'Siku';

  @override
  String get insTableDate => 'Tarehe';

  @override
  String get insTableCompared => 'Ikilinganishwa na kawaida';

  @override
  String get insTableNoEntry => 'Hakuna rekodi';

  @override
  String get insTableNotEstimated => 'Haijakadiriwa';

  @override
  String get insTimeRange => 'Kipindi cha muda';

  @override
  String get insCaptionWeek => 'Wiki hii';

  @override
  String get insCaptionMonth => 'Wiki 4 zilizopita';

  @override
  String get insCaptionQuarter => 'Miezi 3 iliyopita';

  @override
  String insOpenTrend(String metric) {
    return '$metric, fungua mwelekeo kwa kina';
  }

  @override
  String insCheckinsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mara $count za kujiangalia',
      one: 'Mara 1 ya kujiangalia',
    );
    return '$_temp0';
  }

  @override
  String insTwoSentences(String first, String second) {
    return '$first $second';
  }

  @override
  String get insOutOfFive => 'kati ya 5';

  @override
  String insUsualFormingProgress(String progress) {
    return 'Kiwango cha kawaida kinajengeka · $progress';
  }

  @override
  String get insHeatLess => 'Kidogo';

  @override
  String get insHeatMoreMinutes => 'Dakika zaidi';

  @override
  String insPracticeHeatSemantics(int days, int total) {
    return 'Mazoezi katika siku $days kati ya $total zilizopita';
  }

  @override
  String get insCheckinConsistency => 'Uthabiti wa kujiangalia';

  @override
  String insCheckinHeatSemantics(int days, int total) {
    return 'Ulijiangalia siku $days kati ya $total zilizopita';
  }

  @override
  String get insMissedDaysNote =>
      'Kukosa siku ni sawa. Mienendo hutumia kilichopo na kamwe haijazi mapengo kwa makadirio.';

  @override
  String get insPersonalGoals => 'Malengo binafsi';

  @override
  String insGoalSemantics(String title, String caption) {
    return '$title: $caption';
  }

  @override
  String get insHowWorkedOut => 'Jinsi hili lilivyokokotolewa';

  @override
  String get insHideHowWorkedOut => 'Ficha jinsi hili lilivyokokotolewa';

  @override
  String get insFactUsed => 'Kilichotumika';

  @override
  String get insFactWhen => 'Lini';

  @override
  String get insFactMayMean => 'Linaweza kumaanisha nini';

  @override
  String get insFactCannotTell => 'Kisichoweza kukuambia';

  @override
  String get insNotNow => 'Si sasa';

  @override
  String get insReviewPromptNote =>
      'Ni pendekezo, si utambuzi wa ugonjwa. Hakuna kinachoshirikiwa isipokuwa ukichagua.';

  @override
  String get insInsufficientTitle => 'Karibu kutosha kuonyesha mwelekeo';

  @override
  String insCheckinsSoFar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mara $count za kujiangalia',
      two: 'Mara mbili za kujiangalia',
      one: 'Mara moja ya kujiangalia',
      zero: 'Hakuna kujiangalia',
    );
    return '$_temp0';
  }

  @override
  String insMoreToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zaidi',
      one: 'Moja zaidi',
    );
    return '$_temp0';
  }

  @override
  String insInsufficientBody(String soFar, String more) {
    return '$soFar hadi sasa. $more na tunaweza kuchora mstari wako wa kwanza bila kubahatisha.';
  }

  @override
  String get insCheckInNow => 'Jiangalie sasa';

  @override
  String get insInsufficientNote => 'Kamwe hatujazi mapengo kwa makadirio.';

  @override
  String get insConsentTitle => 'Washa mienendo na maarifa';

  @override
  String get insConsentBody =>
      'Maarifa yanalinganisha kujiangalia kwako na mazoezi yako na kawaida yako, na kuonyesha mienendo. Hakuna kinachoshirikiwa na mtu yeyote.';

  @override
  String get insConsentCta => 'Washa maarifa';

  @override
  String get insConsentNote =>
      'Unaweza kuzima hili wakati wowote kwenye mipangilio ya Faragha.';

  @override
  String get insErrorTitle => 'Hatukuweza kupakia maarifa yako';

  @override
  String get insErrorBody =>
      'Hili ni tatizo upande wetu au la muunganisho. Data yako iko salama.';

  @override
  String get insTryAgain => 'Jaribu tena';

  @override
  String get insErrorNote =>
      'Bado haifanyi kazi? Kujiangalia utakakofanya sasa kutaongezwa tutakaporudi.';

  @override
  String get insEmptyTitle => 'Mienendo yako inaanzia hapa';

  @override
  String get insEmptyBody =>
      'Jiangalie mara chache na ukurasa huu utajaa mienendo yako mwenyewe: hisia, usingizi na mazoezi.';

  @override
  String get insEmptyCta => 'Jiangalie kwa mara ya kwanza';

  @override
  String get insEmptyNote => 'Inachukua takriban sekunde kumi.';

  @override
  String insCheckinsDone(int done, int total) {
    return 'Mara $done kati ya $total za kujiangalia zimekamilika';
  }

  @override
  String get insLoading => 'Tunapakia maarifa yako';

  @override
  String get insStatePickerTitle => 'Onyesha hali ya maarifa';

  @override
  String insMetricAndMetric(String first, String second) {
    return '$first na $second';
  }

  @override
  String insEventLine(String day, String note) {
    return '$day: $note';
  }

  @override
  String get insCompareWith => 'Linganisha na';

  @override
  String get insUsualFormingTitle =>
      'Kiwango chako cha kawaida bado kinajengeka';

  @override
  String insUsualFormingBody(String metric) {
    return 'Tunakiweka kutokana na siku 14 za tathmini za $metric. Hadi wakati huo mstari unaonyesha tu ulichoweka, na hatufanyi ulinganisho wowote.';
  }

  @override
  String insUsualRangeProgress(String progress) {
    return 'Kiwango cha kawaida: $progress';
  }

  @override
  String insDaysAWeek(String count) {
    return 'Siku $count kwa wiki';
  }

  @override
  String insPerWeek(String value) {
    return '$value kwa wiki';
  }

  @override
  String get insComparedWithUsual => 'Ikilinganishwa na kawaida yako';

  @override
  String get insYourUsual => 'Kawaida yako';

  @override
  String get insUsualExplained =>
      'Kawaida yako ni katikati ya rekodi zako mwenyewe katika wiki nne kabla ya wiki hii.';

  @override
  String get insExplainShows => 'Hiki kinaonyesha nini';

  @override
  String get insExplainNotShow => 'Kisichoonyesha';

  @override
  String get insExplainNext => 'Unachoweza kufanya baadaye';

  @override
  String get insThingsNoted => 'Mambo uliyoandika';

  @override
  String get insNothingNoted =>
      'Hakuna kilichoandikwa katika kipindi hiki. Siku unazoongeza maelezo unapojiangalia zinawekwa alama hapa na kwenye chati; maelezo yenyewe yanabaki siri.';

  @override
  String get insKeepItGoing => 'Endelea hivyo';

  @override
  String get insRelatedActivities => 'Shughuli zinazohusiana';

  @override
  String insActivityMeta(int minutes, String category) {
    return 'Dak $minutes · $category';
  }

  @override
  String get insShareView => 'Shiriki mwonekano huu na mtaalamu';

  @override
  String get insReportWeekly => 'Ripoti ya wiki';

  @override
  String get insReportMonthly => 'Ripoti ya mwezi';

  @override
  String get insReportQuarterly => 'Muhtasari wa miezi mitatu';

  @override
  String get insExportCopied =>
      'Muhtasari umenakiliwa. Kuhamisha kwa PDF bado hakupo katika toleo hili.';

  @override
  String get insQuarterlyUpgradeTitle =>
      'Ripoti ya robo mwaka inapatikana na Mettafy Pro';

  @override
  String get insUseMonthlyReport => 'Tumia ripoti ya mwezi';

  @override
  String get insReportLoadFailed => 'Hatukuweza kupakia ripoti yako';

  @override
  String get insCheckConnection => 'Angalia muunganisho wako na ujaribu tena.';

  @override
  String get insReportLoading => 'Tunapakia ripoti yako';

  @override
  String get insStatCheckins => 'Kujiangalia';

  @override
  String get insStatPractice => 'Mazoezi';

  @override
  String get insStatAvgSleep => 'Wastani wa usingizi';

  @override
  String get insWentWell => 'Kilichoenda vizuri';

  @override
  String get insWorthNoticing => 'Kinachostahili kuzingatiwa';

  @override
  String get insSuggestionNextWeek => 'PENDEKEZO LA WIKI IJAYO';

  @override
  String get insSuggestion => 'PENDEKEZO';

  @override
  String get insUpdateRoutine => 'Sasisha utaratibu wangu';

  @override
  String get insTryIt => 'Jaribu';

  @override
  String get insReportFootnote =>
      'Imetengenezwa kutokana na kujiangalia kwako na shughuli zako. Si tathmini ya kitabibu. Ripoti za wiki, mwezi na miezi mitatu zinafuata muundo uleule.';

  @override
  String get insShareWithPro => 'Shiriki na mtaalamu';

  @override
  String get insShareIntro =>
      'Chagua kinachojumuishwa. Hakuna kinachotumwa hadi ukubali hapa chini, na unaweza kuondoa ufikiaji baadaye.';

  @override
  String insSharedWith(String name) {
    return 'Imeshirikiwa na $name';
  }

  @override
  String get insSharedWithGeneric => 'Imeshirikiwa na mtaalamu wako';

  @override
  String insSharedBody(int count, String period) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wanaona sehemu $count tu ulizochagua, kwa $period.',
      one: 'Wanaona sehemu 1 tu uliyochagua, kwa $period.',
    );
    return '$_temp0';
  }

  @override
  String get insWithdraw => 'Ondoa';

  @override
  String get insWithdrawn =>
      'Ufikiaji umeondolewa. Muhtasari haushirikiwi tena.';

  @override
  String get insWhatToInclude => 'Cha kujumuisha';

  @override
  String get insSendTo => 'Tuma kwa';

  @override
  String insCareTeamMember(String kind) {
    return '$kind · timu yako ya matunzo';
  }

  @override
  String get insNobodyDownload => 'Hakuna mtu, nitaipakua';

  @override
  String get insKeepCopy => 'Jiwekee nakala';

  @override
  String get insPreviewWhatTheySee => 'Onyesho la watakachoona';

  @override
  String get insPreview => 'Onyesho';

  @override
  String get insChooseOneSection => 'Chagua angalau sehemu moja ili kuendelea.';

  @override
  String get insShareSummary => 'Shiriki muhtasari';

  @override
  String get insExportPdf => 'Hamisha PDF';

  @override
  String insConsentAgree(String name) {
    return 'Ninakubali kushiriki muhtasari huu na $name.';
  }

  @override
  String get insConsentDetail =>
      'Wataona sehemu zilizo hapo juu tu. Ninaweza kuondoa ufikiaji wakati wowote kwenye mipangilio ya Faragha.';

  @override
  String insConsentSemantics(String agree, String state) {
    return '$agree $state';
  }

  @override
  String get insChecked => 'Imewekwa alama';

  @override
  String get insNotChecked => 'Haijawekwa alama';

  @override
  String get insPreviewNotes =>
      'Maelezo yako ya kujiangalia ya kipindi hiki, yameonyeshwa yote.';

  @override
  String get insPreviewScreenings =>
      'Matokeo yako ya karibuni ya uchunguzi. Matokeo ya uchunguzi, si utambuzi wa ugonjwa.';

  @override
  String insPreviewHeader(String name, String title) {
    return '$name · $title';
  }

  @override
  String insPreviewFootnote(String name) {
    return 'Data iliyoripotiwa na $name mwenyewe na kushirikiwa kwa ridhaa. Si tathmini ya kitabibu.';
  }

  @override
  String insNotIncluded(String sections) {
    return 'Haijajumuishwa: $sections.';
  }

  @override
  String get insNotIncludedNothing => 'Haijajumuishwa: hakuna kilichoachwa.';

  @override
  String get insTitle => 'Maarifa';

  @override
  String get insWhatWeNoticed => 'Tulichogundua';

  @override
  String get insOverviewFootnote =>
      'Imetengenezwa kutokana na kujiangalia kwako na shughuli zako. Si tathmini ya kitabibu.';

  @override
  String get insViewAsChart => 'Tazama kama chati';

  @override
  String get insViewAsTable => 'Tazama kama jedwali';

  @override
  String get insDownloadPdf => 'Pakua kama PDF';

  @override
  String get insWebSubtitle =>
      'Mienendo yako mwenyewe, ikilinganishwa na kawaida yako. Imetengenezwa kutokana na kujiangalia kwako na shughuli zako.';

  @override
  String get insPreviewStates => 'Onyesha hali za maarifa';

  @override
  String get insStatCheckinDays => 'Siku za kujiangalia';

  @override
  String get insStatAverageSleep => 'Wastani wa usingizi';

  @override
  String get insStatAverageMood => 'Wastani wa hisia, kati ya 5';

  @override
  String insDetailSubtitle(String source, String period) {
    return '$source. $period.';
  }

  @override
  String insReportSubtitle(String period) {
    return '$period. Jiwekee mwenyewe au ishiriki na mtu katika timu yako ya matunzo.';
  }

  @override
  String get insDownloadPdfShort => 'Pakua PDF';

  @override
  String get onbTagline => 'Jisikie thabiti zaidi, siku moja baada ya nyingine';

  @override
  String get onbSplashOpening => 'Mettafy inafunguka';

  @override
  String onbStepOf(int step, int total) {
    return 'Hatua $step kati ya $total';
  }

  @override
  String get onbBack => 'Rudi';

  @override
  String get onbSkip => 'Ruka';

  @override
  String get onbContinue => 'Endelea';

  @override
  String get onbOptional => 'Hiari';

  @override
  String get onbDone => 'Imekamilika';

  @override
  String get onbWelcomeOrbLabel => 'Mwenzako wa Mettafy';

  @override
  String get onbWelcomeBody =>
      'Mwenzako kwa ajili ya akili yako: jiangalie, fanya mazoezi, na mfikie mtaalamu unapomhitaji.';

  @override
  String get onbCreateAccount => 'Fungua akaunti yako';

  @override
  String get onbHaveAccount => 'Tayari nina akaunti';

  @override
  String get onbWelcomeAdultsNote =>
      'Kwa watu wazima wenye umri wa miaka 18 na zaidi. Mettafy inasaidia ustawi wako na haichukui nafasi ya huduma ya kitaalamu.';

  @override
  String get onbProSignInLink => 'Kuingia kwa wataalamu';

  @override
  String get onbAdminSignInLink => 'Kuingia kwa msimamizi';

  @override
  String get onbWelcomeStoryTitle =>
      'Mwenzako mwerevu kwa ustawi wa akili wa kila siku';

  @override
  String get onbWelcomeStoryBody =>
      'Uchunguzi, mazoezi ya kila siku na huduma ya binadamu, mahali pamoja patulivu. Itumie kwenye simu, tableti au kompyuta yako.';

  @override
  String get onbStoryTitle => 'Maswali machache, ili hii ijisikie kuwa yako';

  @override
  String get onbStoryBody =>
      'Takriban dakika tano. Ruka chochote usichopenda kujibu, na ukiendeleze baadaye kwenye simu yako.';

  @override
  String get onbStoryPointPrivate => 'Majibu yako ni siri yako';

  @override
  String get onbStoryPointScreening =>
      'Uchunguzi unakusaidia. Hautambui ugonjwa kamwe';

  @override
  String get onbStoryPointDevices => 'Anza hapa, malizia kwenye kifaa chochote';

  @override
  String get onbStoryPointTwoStep =>
      'Uthibitishaji wa hatua mbili kila unapoingia';

  @override
  String get onbAccountEye => 'Akaunti';

  @override
  String get onbAccountTitle => 'Fungua akaunti yako';

  @override
  String get onbAccountBody =>
      'Barua pepe yako ndiyo njia ya kuingia na kurejesha akaunti yako. Hakuna mtu mwingine anayeiona.';

  @override
  String get onbAccountCta => 'Fungua akaunti';

  @override
  String get onbAccountErrorTitle => 'Hatukuweza kufungua akaunti yako';

  @override
  String get onbFirstNameLabel => 'Jina la kwanza';

  @override
  String get onbFirstNameHint => 'Tukuite nani?';

  @override
  String get onbEmailLabel => 'Anwani ya barua pepe';

  @override
  String get onbEmailHint => 'wewe@mfano.com';

  @override
  String get onbPasswordLabel => 'Nenosiri';

  @override
  String get onbPasswordHint => 'Chagua nenosiri';

  @override
  String get onbPasswordHelper =>
      'Angalau herufi 12. Kifungu kifupi cha maneno kinafaa.';

  @override
  String get onbNameError => 'Tuambie tukuite nani';

  @override
  String get onbEmailRequired => 'Weka anwani yako ya barua pepe';

  @override
  String get onbEmailInvalid =>
      'Angalia anwani ya barua pepe. Inapaswa kuonekana kama wewe@mfano.com';

  @override
  String get onbPasswordError =>
      'Tumia angalau herufi 12. Kifungu kifupi cha maneno kinafaa.';

  @override
  String get onbLoginEye => 'Ingia';

  @override
  String get onbLoginTitle => 'Karibu tena';

  @override
  String get onbLoginBody => 'Endelea ulipoachia.';

  @override
  String get onbLoginCta => 'Ingia';

  @override
  String get onbLoginForgot => 'Umesahau nenosiri lako?';

  @override
  String get onbSignInStoryBody =>
      'Endelea ulipoachia: utaratibu wako, kujiangalia kwako na chochote ulichohifadhi.';

  @override
  String get onbSignInEmailInvalid => 'Angalia anwani ya barua pepe';

  @override
  String get onbPasswordRequired => 'Weka nenosiri lako';

  @override
  String get onbRecoveryCodeError => 'Weka msimbo kamili wa kurejesha';

  @override
  String get onbCodeError =>
      'Weka tarakimu 6 kutoka kwenye programu yako ya uthibitishaji';

  @override
  String get onbForgotToast =>
      'Ikiwa barua pepe hiyo ina akaunti, kiungo cha kubadilisha nenosiri kinatumwa.';

  @override
  String get onbProStoryTitle =>
      'Wateja wako, pamoja na kile tu walichochagua kushiriki';

  @override
  String get onbProStoryBody =>
      'Ingia kwenye eneo lako la kazi la Mettafy ili kuona miadi, uchunguzi ulioshirikiwa na mipango ya matunzo.';

  @override
  String get onbProStoryPointClients => 'Wateja huamua unachoweza kuona';

  @override
  String get onbProStoryPointRecorded => 'Kila ufikiaji unarekodiwa';

  @override
  String get onbAdminStoryTitle => 'Endesha Mettafy kwa usalama';

  @override
  String get onbAdminStoryBody =>
      'Maudhui, vifaa, watu na sera. Wasimamizi hawaoni kamwe maandishi ya maelezo wala mazungumzo.';

  @override
  String get onbAdminStoryPointRoles =>
      'Ufikiaji kulingana na jukumu, unaosimamiwa kwenye seva';

  @override
  String get onbAdminStoryPointAudit =>
      'Kila kitendo kinarekodiwa kwenye kumbukumbu za ukaguzi';

  @override
  String get onbProSignInEye => 'Eneo la kazi la mtaalamu';

  @override
  String get onbProSignInTitle => 'Ingia kwenye eneo lako la kazi';

  @override
  String get onbProSignInBody =>
      'Tumia akaunti yako ya kazi iliyothibitishwa. Hatua ya pili inafuata ili kuwalinda wateja wako.';

  @override
  String get onbAdminSignInEye => 'Usimamizi';

  @override
  String get onbAdminSignInTitle => 'Ingia kwenye dashibodi ya msimamizi';

  @override
  String get onbAdminSignInBody =>
      'Tumia akaunti yako ya msimamizi. Hatua ya pili inafuata kila unapoingia.';

  @override
  String get onbSignInErrorTitle => 'Hilo halikufanikiwa';

  @override
  String get onbWorkEmailLabel => 'Barua pepe ya kazi';

  @override
  String get onbSignInPasswordHint => 'Nenosiri lako';

  @override
  String get onbNewToMettafy => 'Mgeni kwenye Mettafy?';

  @override
  String get onbCreateAnAccount => 'Fungua akaunti';

  @override
  String get onbWorkspaceAccountsNote =>
      'Akaunti za eneo la kazi hufunguliwa na Mettafy baada ya uthibitishaji. Ukihitaji ufikiaji, muulize msimamizi wa shirika lako.';

  @override
  String get onbTwoStepTitle => 'Uthibitishaji wa hatua mbili';

  @override
  String get onbVerifyAndSignIn => 'Thibitisha na uingie';

  @override
  String get onbUseAuthenticator =>
      'Tumia programu yangu ya uthibitishaji badala yake';

  @override
  String get onbUseRecoveryCode => 'Tumia msimbo wa kurejesha badala yake';

  @override
  String get onbSecondStepEye => 'Hatua ya pili';

  @override
  String get onbRecoveryTitle => 'Weka msimbo wa kurejesha';

  @override
  String get onbCodeTitle => 'Weka msimbo kutoka kwenye programu yako';

  @override
  String get onbRecoveryBody =>
      'Tumia mojawapo ya misimbo ya kurejesha uliyohifadhi ulipoweka uthibitishaji. Kila msimbo hufanya kazi mara moja.';

  @override
  String get onbCodeBody =>
      'Fungua programu yako ya uthibitishaji na uandike msimbo wa tarakimu 6 unaoonyeshwa kwa Mettafy.';

  @override
  String get onbRecoveryCodeLabel => 'Msimbo wa kurejesha';

  @override
  String get onbCodeLabel => 'Msimbo wa tarakimu 6';

  @override
  String get onbAdminTwoStepNote =>
      'Akaunti za msimamizi hutumia uthibitishaji wa hatua mbili kila wakati. Kuingia kutoka kifaa kipya kunarekodiwa kwenye kumbukumbu za ukaguzi.';

  @override
  String get onbProTwoStepNote =>
      'Akaunti za wataalamu hutumia uthibitishaji wa hatua mbili kila wakati, kwa sababu zinafungua taarifa zilizoshirikiwa na watu wengine.';

  @override
  String get onbAgeEye => 'Ustahiki';

  @override
  String get onbAgeTitle => 'Je, una miaka 18 au zaidi?';

  @override
  String get onbAgeBody =>
      'Mettafy imeundwa kwa ajili ya watu wazima. Tunauliza mara moja na tunahifadhi jibu lako tu.';

  @override
  String get onbAgeYes => 'Ndiyo, nina miaka 18 au zaidi';

  @override
  String get onbAgeNo => 'Hapana, nina chini ya miaka 18';

  @override
  String get onbUnderageTitle =>
      'Mettafy imetengenezwa kwa ajili ya watu wazima';

  @override
  String get onbUnderageBody =>
      'Asante kwa kutuambia. Mettafy imeundwa kwa ajili ya watu wenye umri wa miaka 18 na zaidi, kwa hivyo hatuwezi kukufungulia akaunti. Hatujahifadhi maelezo uliyoweka.';

  @override
  String get onbUnderageSupportTitle => 'Mtu wa kuzungumza naye, wakati wowote';

  @override
  String get onbUnderageSupportBody =>
      'Ikiwa mambo yanaonekana mazito, msaada wa bure na wa siri unapatikana sasa.';

  @override
  String get onbGetHelp => 'Pata msaada';

  @override
  String get onbUnderageBackToStart => 'Rudi mwanzo';

  @override
  String get onbUnderageWrongAnswer => 'Nilichagua jibu lisilo sahihi';

  @override
  String get onbLanguageEye => 'Lugha';

  @override
  String get onbLanguageTitle => 'Ni lugha gani inayokufaa zaidi?';

  @override
  String get onbLanguageBody =>
      'Unaweza kubadilisha hili wakati wowote kwenye Mipangilio.';

  @override
  String get onbAccessTitle => 'Starehe na ufikiaji';

  @override
  String get onbAccessBody =>
      'Weka haya sasa au wakati wowote kwenye Mipangilio.';

  @override
  String get onbAccessLargerText => 'Maandishi makubwa';

  @override
  String get onbAccessLargerTextBody =>
      'Herufi kubwa zaidi kwenye programu yote';

  @override
  String get onbAccessReduceMotion => 'Punguza mwendo';

  @override
  String get onbAccessReduceMotionBody =>
      'Skrini tulivu zaidi zenye michoro hai michache';

  @override
  String get onbAccessCaptions => 'Manukuu na nakala za maandishi';

  @override
  String get onbAccessCaptionsBody =>
      'Huonyeshwa kwenye kila kipindi cha sauti na video';

  @override
  String get onbIntroEye => 'Jinsi inavyofanya kazi';

  @override
  String get onbIntroTitle => 'Mettafy inaweza kufanya nini pamoja nawe';

  @override
  String get onbIntroBody =>
      'Aina nne za msaada, zinazotumika pamoja au moja moja.';

  @override
  String get onbIntroUnderstandTitle => 'Elewa ulipo';

  @override
  String get onbIntroUnderstandBody =>
      'Tathmini fupi za ustawi zinazokupa picha, kamwe si utambuzi wa ugonjwa.';

  @override
  String get onbIntroPractiseTitle => 'Fanya mazoezi kidogo kila siku';

  @override
  String get onbIntroPractiseBody =>
      'Yoga, kupumua, kutafakari na msaada wa usingizi vinavyoendana na siku yako.';

  @override
  String get onbIntroThinkTitle => 'Fikiri kwa sauti';

  @override
  String get onbIntroThinkBody =>
      'Mwenzako wa AI wa kuzungumza naye mambo saa yoyote.';

  @override
  String get onbIntroPersonTitle => 'Mfikie mtu';

  @override
  String get onbIntroPersonBody =>
      'Madaktari wa akili, wanasaikolojia na washauri unapotaka huduma ya binadamu.';

  @override
  String get onbGoalsEye => 'Malengo yako';

  @override
  String get onbGoalsTitle => 'Ungependa kupata nini zaidi?';

  @override
  String get onbGoalsBody =>
      'Chagua mengi kadiri yanavyokufaa. Hii inaunda utaratibu wako wa kwanza.';

  @override
  String get onbGoalSleep => 'Kulala vizuri zaidi';

  @override
  String get onbGoalCalm => 'Kujisikia mtulivu zaidi';

  @override
  String get onbGoalStress => 'Kukabiliana na msongo';

  @override
  String get onbGoalMood => 'Kuinua hisia zangu';

  @override
  String get onbGoalFocus => 'Kuzingatia vizuri zaidi';

  @override
  String get onbGoalHabit => 'Kujenga tabia ya kila siku';

  @override
  String get onbConcernsEye => 'Kwa sasa';

  @override
  String get onbConcernsTitle => 'Kuna kitu kinachokulemea siku hizi?';

  @override
  String get onbConcernsBody => 'Hiari. Chagua kinachohusika.';

  @override
  String get onbConcernsWhy =>
      'Kwa nini tunauliza: majibu haya yanarekebisha mapendekezo tu. Si utambuzi wa ugonjwa na hayashirikiwi kamwe isipokuwa ukichagua.';

  @override
  String get onbConcernWindingDown => 'Shida ya kupumzika';

  @override
  String get onbConcernWorry => 'Wasiwasi ulio mgumu kuuondoa akilini';

  @override
  String get onbConcernLowEnergy => 'Nguvu au hisia za chini';

  @override
  String get onbConcernLonely => 'Kujisikia mpweke';

  @override
  String get onbConcernPressure => 'Shinikizo la kazi au masomo';

  @override
  String get onbDayEye => 'Siku yako';

  @override
  String get onbDayTitle => 'Siku yako ya kawaida inakuwaje?';

  @override
  String get onbDayBody => 'Ili mapendekezo yafike nyakati zinazokufaa.';

  @override
  String get onbDayDesk => 'Mara nyingi nimekaa mezani';

  @override
  String get onbDayOnFeet => 'Nimesimama siku nyingi';

  @override
  String get onbDayShifts => 'Zamu au saa zisizo za kawaida';

  @override
  String get onbDayCaring => 'Kuwatunza wengine nyumbani';

  @override
  String get onbDayStudying => 'Kusoma';

  @override
  String get onbSleepEye => 'Usingizi';

  @override
  String get onbSleepTitle => 'Usingizi wako umekuwaje mwezi huu?';

  @override
  String get onbSleepBody => 'Chagua kinachofanana nawe zaidi.';

  @override
  String get onbSleepWhy =>
      'Majibu ya usingizi yanatusaidia kupanga muda wako wa kupumzika jioni. Unaweza kuruka hili na kuliongeza baadaye.';

  @override
  String get onbSleepEasily => 'Ninapata usingizi kwa urahisi';

  @override
  String get onbSleepSlow => 'Inanichukua muda kupata usingizi';

  @override
  String get onbSleepWakeNight => 'Ninaamka usiku';

  @override
  String get onbSleepWakeEarly => 'Ninaamka mapema mno';

  @override
  String get onbSleepVaries => 'Inabadilika sana';

  @override
  String get onbExperienceEye => 'Uzoefu';

  @override
  String get onbExperienceTitle => 'Umewahi kujaribu yoga au kutafakari?';

  @override
  String get onbExperienceBody => 'Hakuna kiwango sahihi. Tutaanzia ulipo.';

  @override
  String get onbExperienceNew => 'Mgeni kwa vyote viwili';

  @override
  String get onbExperienceYoga => 'Yoga kidogo';

  @override
  String get onbExperienceMeditation => 'Kutafakari kidogo';

  @override
  String get onbExperienceRegular => 'Ninafanya mazoezi mara kwa mara';

  @override
  String get onbExperienceChair => 'Napendelea mazoezi ya kukaa au kwenye kiti';

  @override
  String get onbExperienceChairNote => 'Tutakupa chaguo za kiti kwanza';

  @override
  String get onbPrefsEye => 'Mapendeleo';

  @override
  String get onbPrefsTitle => 'Ungefurahia kufanya nini?';

  @override
  String get onbPrefsBody =>
      'Chagua machache ya kuanzia. Utaratibu wako utategemea haya.';

  @override
  String get onbPrefBreathing => 'Mazoezi ya kupumua';

  @override
  String get onbPrefMeditation => 'Kutafakari kwa mwongozo';

  @override
  String get onbPrefYoga => 'Yoga nyepesi';

  @override
  String get onbPrefSleepAudio => 'Sauti za usingizi';

  @override
  String get onbPrefJournalling => 'Maswali ya kuandika shajara';

  @override
  String get onbPrefWalks => 'Matembezi mafupi';

  @override
  String get onbCheckEye => 'Tathmini ya ustawi';

  @override
  String get onbAssessTitle => 'Tathmini fupi ya kuanzia';

  @override
  String get onbAssessBody =>
      'Maswali kumi na sita, takriban dakika tano. Inakupa picha ya kwanza na kuufanya mpango wako uwe wako.';

  @override
  String get onbAssessCta => 'Anza tathmini';

  @override
  String get onbAssessLater => 'Fanya hili baadaye';

  @override
  String get onbAssessScreeningTitle => 'Uchunguzi, si utambuzi wa ugonjwa';

  @override
  String get onbAssessScreeningBody =>
      'Ni mtaalamu aliyehitimu pekee anayeweza kutambua ugonjwa.';

  @override
  String get onbAssessPauseTitle => 'Simama wakati wowote unapohitaji';

  @override
  String get onbAssessPauseBody =>
      'Majibu yako yanahifadhiwa na unaweza kurudi.';

  @override
  String get onbAssessPrivateTitle => 'Siri yako';

  @override
  String get onbAssessPrivateBody =>
      'Hakuna anayeona majibu yako isipokuwa ukiyashiriki.';

  @override
  String get onbConsentEye => 'Ridhaa na faragha';

  @override
  String get onbConsentTitle => 'Data yako, chaguo lako';

  @override
  String get onbConsentBody =>
      'Mbili za kwanza zinahitajika ili tathmini ifanye kazi. Nyingine ni uamuzi wako.';

  @override
  String get onbConsentCta => 'Kubali na uendelee';

  @override
  String get onbConsentWhy =>
      'Unaweza kubadilisha yoyote kati ya haya kwenye Mipangilio na kufuta data yako wakati wowote unapotaka.';

  @override
  String get onbConsentProcess =>
      'Chakata majibu yangu ili kuonyesha matokeo yangu';

  @override
  String get onbConsentProcessNote => 'Inahitajika kwa tathmini ya ustawi';

  @override
  String get onbConsentPersonalise =>
      'Tumia majibu yangu kurekebisha mapendekezo kwa ajili yangu';

  @override
  String get onbConsentPersonaliseNote => 'Inahitajika kwa mapendekezo binafsi';

  @override
  String get onbConsentCompanion =>
      'Ruhusu mwenzako wa AI kurejelea matokeo yangu';

  @override
  String get onbConsentResearch =>
      'Saidia kuboresha Mettafy kwa data isiyotambulisha';

  @override
  String get onbConsentNeeded =>
      'Tathmini ya ustawi inahitaji mbili za kwanza. Bado unaweza kuendelea bila tathmini.';

  @override
  String get onbContinueWithoutCheck => 'Endelea bila tathmini';

  @override
  String get onbMediaConsentTitle => 'Kujiangalia kwa sauti na video';

  @override
  String get onbMediaConsentNote => 'Hiari · inaulizwa kando';

  @override
  String get onbMediaConsentBody =>
      'Inakuruhusu kujaribu rekodi fupi za mwongozo baadaye. Hakuna kinachorekodiwa hadi uanzishe, kukosa rekodi hakuzuii chochote, na unaweza kuondoa ridhaa hii wakati wowote kwenye Mipangilio.';

  @override
  String onbQuestionOf(int number, int total) {
    return 'Swali $number kati ya $total';
  }

  @override
  String get onbNextQuestion => 'Swali linalofuata';

  @override
  String get onbPauseCheck => 'Simama na umalize baadaye';

  @override
  String get onbSkipQuestion => 'Ruka swali hili';

  @override
  String get onbFinishCheck => 'Maliza tathmini';

  @override
  String get onbCheckPausedToast =>
      'Majibu yako yamehifadhiwa. Endelea na tathmini wakati wowote kutoka Tathmini.';

  @override
  String get onbAnalysingTitle => 'Tunaunganisha majibu yako';

  @override
  String get onbAnalysingBody =>
      'Hii inachukua sekunde chache. Hakuna kinachotoka nje ya akaunti yako.';

  @override
  String get onbAnalysingCta => 'Tazama picha yangu ya kuanzia';

  @override
  String get onbAnalysingReadyLabel => 'Picha yako ya kuanzia iko tayari';

  @override
  String get onbAnalysingWorking => 'Inashughulikia';

  @override
  String get onbAnalysingReady => 'Tayari';

  @override
  String get onbProfileEye => 'Wasifu wako wa ustawi';

  @override
  String get onbProfileTitle => 'Picha yako ya kuanzia';

  @override
  String get onbProfileBody =>
      'Kulingana na ulichotuambia leo. Huu ni uchunguzi, si utambuzi wa ugonjwa.';

  @override
  String get onbProfileUnavailable =>
      'Hatukuweza kupata alama ya tathmini yako kwa sasa. Unaweza kuifanya wakati wowote kutoka Tathmini.';

  @override
  String get onbRecsEye => 'Imependekezwa kwako';

  @override
  String get onbRecsTitle => 'Tunapendekeza uanzie hapa';

  @override
  String get onbRecsBody =>
      'Mpango wako wa kila siku unaanzia kwenye ulichotueleza. Kila pendekezo ndani yake linaeleza kwa nini liko hapo.';

  @override
  String get onbRecsGoalBody =>
      'Ulichagua hili. Mpango wako wa kila siku unalizingatia.';

  @override
  String get onbRecsNoGoals =>
      'Hukuchagua lengo, kwa hiyo mpango wako unaanza na mchanganyiko mpole. Bado kila pendekezo linaeleza kwa nini liko hapo.';

  @override
  String get onbRoutineEye => 'Utaratibu wako wa kwanza';

  @override
  String onbRoutineTitle(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Siku inayotoshea katika dakika $minutes',
      one: 'Siku inayotoshea katika dakika 1',
    );
    return '$_temp0';
  }

  @override
  String get onbRoutineLighter => 'Siku nyepesi, kwa sasa';

  @override
  String get onbRoutineBody =>
      'Badilisha au ruka chochote, siku yoyote. Mpango mwepesi uko umbali wa mguso mmoja kila wakati.';

  @override
  String onbRoutineSlotBody(int minutes) {
    return 'Takriban dak $minutes';
  }

  @override
  String get onbRoutineCta => 'Inaonekana vizuri';

  @override
  String get onbRoutineEdit => 'Hariri utaratibu';

  @override
  String get onbRoutineEmpty =>
      'Bado hakuna kilichopangwa. Ongeza kitu kimoja kidogo wakati wowote kutoka Ustawi Wangu.';

  @override
  String get onbEditRoutineTitle => 'Hariri utaratibu wako wa kwanza';

  @override
  String get onbEditRoutineBody =>
      'Weka kinachosaidia. Unaweza kubadilisha au kuruka chochote baadaye, siku yoyote.';

  @override
  String get onbDoneEye => 'Tayari kabisa';

  @override
  String get onbDoneTitleShort => 'Uko tayari';

  @override
  String onbDoneTitle(String name) {
    return 'Uko tayari, $name';
  }

  @override
  String get onbDoneBody =>
      'Utaratibu wako unaanza leo, na mwenzako yuko hapa wakati wowote unapotaka kuzungumza.';

  @override
  String get onbGoHome => 'Nenda Nyumbani';

  @override
  String get onbChapterAccount => 'Akaunti';

  @override
  String get onbChapterAboutYou => 'Kukuhusu';

  @override
  String get onbChapterCheck => 'Tathmini';

  @override
  String get onbChapterPlan => 'Mpango wako';

  @override
  String get setupCardTitle => 'Fanya Mettafy iwe yako';

  @override
  String get setupCardBody =>
      'Sehemu tatu fupi ili mapendekezo yakufae. Kwa mpangilio wowote, wakati unaokufaa.';

  @override
  String get setupAboutTime => 'Takriban dakika 2';

  @override
  String get setupCheckTime => 'Takriban dakika 5';

  @override
  String get setupRoutineTime => 'Takriban dakika 1';

  @override
  String setupProgress(int done, int total) {
    return '$done kati ya $total zimekamilika';
  }

  @override
  String get setupNotNow => 'Si sasa';

  @override
  String get setupDoneTitle => 'Kila kitu kiko tayari';

  @override
  String get setupDoneBody =>
      'Mettafy sasa inaendana na ulichoieleza. Unaweza kubadilisha chochote kwenye Mipangilio.';

  @override
  String get setupGotIt => 'Sawa';

  @override
  String get setupSaved =>
      'Imehifadhiwa. Mapendekezo yako sasa yanatumia hili.';

  @override
  String get profSlotMorning => 'Asubuhi';

  @override
  String get profSlotMorningDetail => 'Kunyoosha mwili taratibu na kujiangalia';

  @override
  String get profSlotMidday => 'Mchana';

  @override
  String get profSlotMiddayDetail => 'Zoezi fupi la kupumua';

  @override
  String get profSlotEvening => 'Jioni';

  @override
  String get profSlotEveningDetail => 'Leo imekuwaje?';

  @override
  String get profSlotWindDown => 'Kupumzika';

  @override
  String get profSlotWindDownDetail => 'Kuchunguza mwili kwa ajili ya usingizi';

  @override
  String get profTopicAppointments => 'Vikumbusho vya miadi';

  @override
  String get profTopicAppointmentsDetail =>
      'Siku moja kabla na dakika 10 kabla';

  @override
  String get profTopicResults => 'Matokeo yako tayari';

  @override
  String get profTopicResultsDetail =>
      'Tathmini au ripoti inapokuwa tayari kusomwa';

  @override
  String get profTopicInsights => 'Mapitio ya wiki';

  @override
  String get profTopicInsightsDetail =>
      'Jumapili jioni, mtazamo mfupi wa wiki yako';

  @override
  String get profTopicCompanion => 'Ujumbe wa mwenzako';

  @override
  String get profTopicCompanionDetail =>
      'Ukumbusho wa mara kwa mara wa kuendelea na mazungumzo';

  @override
  String get profConsentAccountTitle => 'Endesha akaunti yangu';

  @override
  String get profConsentAccountBody =>
      'Hifadhi wasifu wangu, kujiangalia kwangu na matokeo yangu ili Mettafy inifanyie kazi.';

  @override
  String get profConsentPersonalisationTitle => 'Mapendekezo binafsi';

  @override
  String get profConsentPersonalisationBody =>
      'Tumia majibu na shughuli zangu kuunda taratibu, mapendekezo na mienendo.';

  @override
  String get profConsentClinicalTitle => 'Shiriki na mtaalamu wangu';

  @override
  String profConsentClinicalBody(String pro) {
    return 'Ruhusu $pro kuona matokeo na muhtasari ninaochagua, kwa ushauri uliowekewa miadi tu.';
  }

  @override
  String get profConsentAiTitle => 'Uchakataji wa AI';

  @override
  String get profConsentAiBody =>
      'Ruhusu mwenzako wa AI kusoma matokeo yangu na kujiangalia kwangu ili kunijibu. Si mtaalamu wa afya.';

  @override
  String get profConsentAudioTitle => 'Kurekodi sauti';

  @override
  String get profConsentAudioBody =>
      'Rekodi sauti yangu kwa kujiangalia kwa sauti. Haihifadhiwi isipokuwa nikichagua, kisha inafutwa baada ya siku 7.';

  @override
  String get profConsentVideoTitle => 'Kurekodi video';

  @override
  String get profConsentVideoBody =>
      'Rekodi video kwa kujiangalia. Inatumika kwa kipindi hicho tu, kamwe haichambuliwi kutambua hisia.';

  @override
  String get profConsentRemindersTitle => 'Vikumbusho';

  @override
  String get profConsentRemindersBody =>
      'Nitumie vikumbusho laini kwa utaratibu wangu na miadi yangu.';

  @override
  String get profConsentImprovementTitle => 'Saidia kuboresha Mettafy';

  @override
  String get profConsentImprovementBody =>
      'Tumia data isiyotambulisha na iliyojumlishwa kwa utafiti na kuboresha huduma. Kamwe haitumiki kufunza mifumo kwa data yangu ya kitabibu au ya sauti na video.';

  @override
  String get profYourProfessional => 'mtaalamu wako';

  @override
  String get profViaOnboarding => 'Usajili wa mwanzo';

  @override
  String get profViaSettings => 'Mipangilio';

  @override
  String get profViaVoiceCheckIn => 'Kujiangalia kwa sauti';

  @override
  String get profViaBooking => 'Kuweka miadi';

  @override
  String get profViaCompanion => 'Mwenzako';

  @override
  String get profRetRecordings => 'Rekodi za sauti na video';

  @override
  String get profRetRecordingsKept => 'Hazihifadhiwi isipokuwa ukichagua';

  @override
  String get profRetRecordingsDetail =>
      'Ukihifadhi rekodi, inafutwa baada ya siku 7.';

  @override
  String get profRetConversations => 'Mazungumzo na mwenzako';

  @override
  String get profRetConversationsKept => 'Hadi uyafute';

  @override
  String get profRetConversationsDetail => 'Futa moja au yote wakati wowote.';

  @override
  String get profRetCheckIns => 'Kujiangalia na hisia';

  @override
  String get profRetWhileOpen => 'Wakati akaunti yako iko wazi';

  @override
  String get profRetDeletedWithAccount => 'Yanafutwa pamoja na akaunti yako.';

  @override
  String get profRetScreening => 'Matokeo ya uchunguzi';

  @override
  String get profRetClinicalNotes => 'Maelezo ya kitabibu';

  @override
  String get profRetClinicalNotesKept => 'Kama sheria inavyotaka';

  @override
  String get profRetClinicalNotesDetail =>
      'Yameandikwa na kuhifadhiwa na mtaalamu wako chini ya kanuni za kumbukumbu za kitabibu.';

  @override
  String get profSeeYou => 'Wewe';

  @override
  String get profSeeYouSees => 'Kila kitu kwenye akaunti yako.';

  @override
  String get profSeePro => 'Mtaalamu wako';

  @override
  String get profSeeProSees =>
      'Kile tu unachoshiriki kwa ushauri uliowekewa miadi. Ufikiaji unaisha unapoacha kushiriki.';

  @override
  String get profSeeProNever =>
      'Mazungumzo yako na mwenzako, isipokuwa ukishiriki muhtasari.';

  @override
  String get profSeeAi => 'Mwenzako wa AI';

  @override
  String get profSeeAiSees =>
      'Matokeo yako na kujiangalia kwako, wakati uchakataji wa AI umewashwa.';

  @override
  String get profSeeAiNever =>
      'Maelezo ya kitabibu. Inaweza kusoma mpango wa matunzo ulioshirikiwa lakini kamwe haiubadilishi.';

  @override
  String get profSeeAdmins => 'Wasimamizi wa Mettafy';

  @override
  String get profSeeAdminsSees =>
      'Hali ya akaunti na matukio ya usalama, kwa ajili ya usimamizi.';

  @override
  String get profSeeAdminsNever =>
      'Maudhui ya maelezo, matokeo au mazungumzo yoyote.';

  @override
  String get profSeeOthers => 'Waajiri na wengine';

  @override
  String get profSeeOthersSees => 'Hakuna chochote kukuhusu.';

  @override
  String get profSeeOthersNever => 'Data yoyote ya mtu binafsi, kamwe.';

  @override
  String get profGrantNothing => 'Hakuna kitu kwa sasa';

  @override
  String get profGrantCatScreening => 'matokeo ya uchunguzi';

  @override
  String get profGrantCatTrends => 'mienendo';

  @override
  String get profGrantCatAiSummaries => 'muhtasari wa AI';

  @override
  String get profGrantCatCheckIns => 'kujiangalia';

  @override
  String get profGoalSleep => 'Kulala vizuri zaidi';

  @override
  String get profGoalCalm => 'Kujisikia mtulivu zaidi';

  @override
  String get profGoalStress => 'Kukabiliana na msongo';

  @override
  String get profGoalMood => 'Kuinua hisia zangu';

  @override
  String get profGoalFocus => 'Kuzingatia vizuri zaidi';

  @override
  String get profGoalHabit => 'Kujenga tabia ya kila siku';

  @override
  String get profDeviceBrowser => 'Kivinjari hiki';

  @override
  String get profDevicePhone => 'Simu hii';

  @override
  String get profDeviceIos => 'iPhone au iPad hii';

  @override
  String get profDeviceWindows => 'Kompyuta hii ya Windows';

  @override
  String get profDeviceMac => 'Mac hii';

  @override
  String get profDeviceOther => 'Kifaa hiki';

  @override
  String get profDeviceActiveNow => 'Inatumika sasa';

  @override
  String get profTopicAll => 'Zote';

  @override
  String get profTopicSleep => 'Usingizi';

  @override
  String get profTopicStress => 'Msongo';

  @override
  String get profTopicMood => 'Hisia';

  @override
  String get profTopicCare => 'Kupata huduma';

  @override
  String get profTopicPrivacy => 'Faragha';

  @override
  String get profGuideSleepTitle => 'Kwa nini kupumzika kunachukua muda';

  @override
  String get profGuideSleepSummary =>
      'Kinachotokea katika saa moja kabla ya kulala, na njia tatu ndogo za kusaidia.';

  @override
  String get profGuideSleepBody1 =>
      'Mwili wako huanza kujiandaa kwa usingizi muda mrefu kabla hujalala. Skrini angavu, ujumbe wa kazi na mawazo mengi yanaweza kuchelewesha mchakato huo.';

  @override
  String get profGuideSleepBody2 =>
      'Jaribu muda maalum wa kupumzika, punguza mwanga baada ya hapo, na uchunguze mwili kwa muda mfupi ukiwa kitandani.';

  @override
  String get profGuideSleepBody3 =>
      'Ikiwa matatizo ya usingizi yanadumu kwa wiki kadhaa au yanaathiri siku zako, zungumza na mtaalamu.';

  @override
  String get profGuideStressTitle => 'Msongo: ni nini na kinachosaidia';

  @override
  String get profGuideStressSummary =>
      'Msongo ni mwitikio wa kawaida. Hivi ndivyo unavyoweza kuutambua mapema na kuupunguza.';

  @override
  String get profGuideStressBody1 =>
      'Msongo wa muda mfupi hutusaidia kuchukua hatua. Unapoendelea bila kukoma, usingizi, hisia na umakini vinaweza kuathirika.';

  @override
  String get profGuideStressBody2 =>
      'Kupumua polepole huku ukitoa pumzi kwa muda mrefu zaidi, matembezi mafupi au kutaja unachohisi kunaweza kuupunguza ndani ya dakika chache.';

  @override
  String get profGuideLowTitle => 'Siku za chini na jinsi ya kuzikabili';

  @override
  String get profGuideLowSummary =>
      'Hatua ndogo kwa siku ambazo kila kitu kinaonekana kizito.';

  @override
  String get profGuideLowBody1 =>
      'Katika siku ya chini, lenga mambo madogo: glasi moja ya maji, ujumbe mmoja kwa rafiki, dakika tano nje.';

  @override
  String get profGuideLowBody2 =>
      'Ikiwa hisia za chini zinadumu siku nyingi kwa wiki mbili au zaidi, mtaalamu anaweza kusaidia.';

  @override
  String get profGuideChooseTitle => 'Kuchagua mtaalamu';

  @override
  String get profGuideChooseSummary =>
      'Daktari wa akili, mwanasaikolojia au mshauri? Kazi ya kila mmoja na jinsi ya kuchagua.';

  @override
  String get profGuideChooseBody1 =>
      'Madaktari wa akili ni madaktari wanaoweza kutambua magonjwa na kuandika dawa. Wanasaikolojia na washauri hutoa tiba za mazungumzo.';

  @override
  String get profGuideChooseBody2 =>
      'Unaweza kuchuja kwa lugha, wakati wa siku na njia ya ushauri, na kubadilisha wataalamu wakati wowote.';

  @override
  String get profGuideScreeningTitle => 'Maana ya matokeo ya uchunguzi';

  @override
  String get profGuideScreeningSummary =>
      'Matokeo ya uchunguzi ni mahali pa kuanzia mazungumzo, si utambuzi wa ugonjwa.';

  @override
  String get profGuideScreeningBody1 =>
      'Madodoso yanaonyesha maeneo yanayostahili kuangaliwa. Ni mtaalamu aliyehitimu pekee anayeweza kutambua ugonjwa.';

  @override
  String get profGuideScreeningBody2 =>
      'Matokeo yanaonyeshwa kwa viwango visivyoegemea upande wowote na wewe unaamua nani ayaone.';

  @override
  String get profGuideDataTitle => 'Data yako, chaguo lako';

  @override
  String get profGuideDataSummary =>
      'Kile Mettafy inachohifadhi, kwa muda gani, na jinsi ya kukichukua.';

  @override
  String get profGuideDataBody1 =>
      'Kila matumizi ya data yako yana ridhaa yake, na unaweza kuzima yoyote ya hiari.';

  @override
  String get profGuideDataBody2 =>
      'Hamisha nakala au omba kufutwa kwenye Mipangilio, Faragha na data.';

  @override
  String get profFaqTherapyQ => 'Je, Mettafy inachukua nafasi ya tiba?';

  @override
  String get profFaqTherapyA =>
      'Hapana. Mettafy inasaidia ustawi wako siku hadi siku na inakusaidia kuwafikia wataalamu waliohitimu. Haitambui wala haitibu magonjwa.';

  @override
  String get profFaqClinicianQ => 'Je, mwenzako wa AI ni mtaalamu wa afya?';

  @override
  String get profFaqClinicianA =>
      'Hapana. Mwenzako ni AI. Anaweza kukusaidia kutafakari na kupata shughuli, na atakuelekeza kwa watu pale ambapo hilo lingesaidia.';

  @override
  String get profFaqWatchQ => 'Je, kuna mtu anayefuatilia mazungumzo yangu?';

  @override
  String get profFaqWatchA =>
      'Hakuna anayefuatilia mazungumzo yako moja kwa moja. Mettafy si huduma ya dharura. Ukihitaji msaada wa haraka, tumia Msaada sasa.';

  @override
  String get profFaqResultsQ => 'Nani anaweza kuona matokeo yangu?';

  @override
  String get profFaqResultsA =>
      'Wewe tu, isipokuwa ukichagua kuyashiriki na mtaalamu kwa ushauri uliowekewa miadi. Unaweza kuacha kushiriki wakati wowote.';

  @override
  String get profFaqCrisisQ => 'Je, msaada wa dharura ni sehemu ya Pro?';

  @override
  String get profFaqCrisisA =>
      'Hapana. Msaada sasa, nambari za dharura na mazoezi ya kujituliza ni bure kwa kila mtu, kila wakati.';

  @override
  String get profFaqDeleteQ => 'Ninafutaje data yangu?';

  @override
  String get profFaqDeleteA =>
      'Nenda kwenye Mipangilio, Faragha na data. Rekodi, mazungumzo na matokeo vinaweza kufutwa kila kimoja kwa hatua moja, au unaweza kufuta akaunti yako yote.';

  @override
  String get profProfileTitle => 'Wasifu';

  @override
  String get profSettingsTitle => 'Mipangilio';

  @override
  String get profDisclaimer => 'Mettafy inasaidia ustawi. Haitambui magonjwa.';

  @override
  String get profResourcesTitle => 'Rasilimali';

  @override
  String get profResourcesSubtitle =>
      'Miongozo, majibu na watu wa kupigia simu.';

  @override
  String get profGuidesHeader => 'Miongozo';

  @override
  String get profCommonQuestions => 'Maswali ya kawaida';

  @override
  String profAccountCardLabel(String name) {
    return 'Akaunti, $name';
  }

  @override
  String get profGroupAccount => 'Akaunti';

  @override
  String get profPlanProSubtitle =>
      'Mettafy Pro. Msaada sasa ni bure kila wakati';

  @override
  String get profPlanFreeSubtitle =>
      'Mpango wa bure. Msaada sasa ni bure kila wakati';

  @override
  String get profGroupPrivacy => 'Faragha';

  @override
  String get profGroupPreferences => 'Mapendeleo';

  @override
  String get profAppearance => 'Mwonekano';

  @override
  String get profGroupSupport => 'Msaada';

  @override
  String get profHelpNow => 'Msaada sasa';

  @override
  String get profHelpNowSubtitle =>
      'Nambari za dharura na kujituliza. Bure kila wakati.';

  @override
  String get profSecAccount => 'Akaunti';

  @override
  String get profSecAccountSub => 'Jina, barua pepe, kuingia na vifaa';

  @override
  String get profSecAccountIntro =>
      'Maelezo yanayokutambulisha, na vifaa vilivyoingia.';

  @override
  String get profSecNotifications => 'Arifa';

  @override
  String get profSecNotificationsSub =>
      'Vikumbusho, saa za utulivu, sitisha zote';

  @override
  String get profSecNotificationsIntro =>
      'Chagua lini Mettafy inaweza kukukumbusha. Arifa hazionyeshi kamwe matokeo, majina ya wataalamu wala maandishi ya mazungumzo kwenye skrini iliyofungwa.';

  @override
  String get profSecPrivacy => 'Faragha na data';

  @override
  String get profSecPrivacySub =>
      'Ufikiaji, kuhamisha, kufuta na muda wa kuhifadhi';

  @override
  String get profSecPrivacyIntro =>
      'Data yako ni mali yako. Ona kinachohifadhiwa, chukua nakala, au utuombe tukifute.';

  @override
  String get profSecConsents => 'Ridhaa';

  @override
  String get profSecConsentsSub =>
      'Ulichokubali, lini, na jinsi ya kukibadilisha';

  @override
  String get profSecConsentsIntro =>
      'Kila matumizi ya data yako yana ridhaa yake. Ridhaa za hiari zinaweza kuzimwa wakati wowote, na kila badiliko linarekodiwa.';

  @override
  String get profSecAccessibility => 'Ufikivu';

  @override
  String get profSecAccessibilitySub =>
      'Ukubwa wa maandishi, mwendo, manukuu, utofautishaji';

  @override
  String get profSecAccessibilityIntro =>
      'Ifanye Mettafy iwe rahisi zaidi kusoma, kusikia na kutumia. Mipangilio ya kifaa chako pia inaheshimiwa kila wakati.';

  @override
  String get profSecSubscription => 'Usajili';

  @override
  String get profSecSubscriptionSub =>
      'Mpango wako. Msaada sasa ni bure kila wakati';

  @override
  String get profSecSubscriptionIntro =>
      'Chagua mpango unaokufaa. Msaada wa usalama kamwe si sehemu ya mpango.';

  @override
  String get profSecLanguage => 'Lugha';

  @override
  String get profSecLanguageSub => 'Lugha inayotumiwa na Mettafy';

  @override
  String get profSecLanguageIntro =>
      'Maudhui ambayo bado hayajatafsiriwa yanaonyeshwa kwa Kiingereza.';

  @override
  String get profSecAppearance => 'Mwonekano';

  @override
  String get profSecAppearanceSub => 'Angavu, giza au sawa na kifaa chako';

  @override
  String get profSecAppearanceIntro =>
      'Giza ni mandhari kamili, si ugeuzaji wa rangi.';

  @override
  String get profSecHelp => 'Msaada na sheria';

  @override
  String get profSecHelpSub => 'Msaada, masharti na taarifa ya faragha';

  @override
  String get profSecHelpIntro =>
      'Majibu, watu wa kuzungumza nao, na nyaraka zinazoongoza Mettafy.';

  @override
  String get profSaveIdle =>
      'Imehifadhiwa kwenye akaunti yako, kwenye kila kifaa.';

  @override
  String get profSaveSaving => 'Inahifadhi…';

  @override
  String get profSaveSaved => 'Imehifadhiwa kwenye akaunti yako.';

  @override
  String get profSaveFailed =>
      'Bado haijahifadhiwa kwenye akaunti yako. Bado inatumika kwenye kifaa hiki; ibadilishe tena utakaporudi mtandaoni.';

  @override
  String get profSearchGuides => 'Tafuta miongozo';

  @override
  String get profA11yTextSize => 'Ukubwa wa maandishi';

  @override
  String profPercent(int percent) {
    return '$percent%';
  }

  @override
  String profPercentSpoken(int percent) {
    return 'asilimia $percent';
  }

  @override
  String profA11yScaleNote(int percent) {
    return '$percent%. Ukubwa wa maandishi wa kifaa chako unaongezwa juu yake.';
  }

  @override
  String profA11yScaleNoteDefault(int percent) {
    return '$percent% · chaguo-msingi. Ukubwa wa maandishi wa kifaa chako unaongezwa juu yake.';
  }

  @override
  String get profA11yMotion => 'Mwendo';

  @override
  String get profA11yReduceMotion => 'Punguza mwendo';

  @override
  String get profA11yReduceMotionSystem =>
      'Imewashwa kwenye mipangilio ya kifaa chako, kwa hivyo Mettafy tayari inabaki tulivu.';

  @override
  String get profA11yReduceMotionBody =>
      'Inasimamisha michoro hai inayojirudia na kubadilisha mitelezo kwa kufifia taratibu.';

  @override
  String get profA11yBreathCount => 'Hesabu pumzi kwenye skrini';

  @override
  String get profA11yBreathCountBody =>
      'Hesabu inayoonekana kando ya duara la kupumua.';

  @override
  String get profA11yHearing => 'Kusikia';

  @override
  String get profA11yCaptions => 'Manukuu yamewashwa kwa chaguo-msingi';

  @override
  String get profA11yCaptionsBody =>
      'Kwa kila kipindi cha video na rekodi ya ushauri.';

  @override
  String get profA11yTranscripts => 'Onyesha maandishi';

  @override
  String get profA11yTranscriptsBody =>
      'Maandishi yanayosomeka chini ya kila kipindi cha sauti.';

  @override
  String get profA11ySeeing => 'Kuona na kugusa';

  @override
  String get profA11yContrast => 'Utofautishaji wa juu';

  @override
  String get profA11yContrastBody =>
      'Mipaka na maandishi yenye nguvu zaidi. Rangi kamwe haibebi maana peke yake.';

  @override
  String get profA11yHaptics => 'Mitetemo';

  @override
  String get profA11yHapticsBody =>
      'Mtetemo laini kwa ishara za kupumua na uthibitisho.';

  @override
  String get profA11yScreenReaders =>
      'Mettafy inafanya kazi na TalkBack, VoiceOver na urambazaji wa kibodi. Kila kidhibiti kina lebo na mstari wa umakini unaoonekana.';

  @override
  String profA11yPreviewLabel(int percent) {
    return 'Onyesho kwa asilimia $percent';
  }

  @override
  String get profA11yPreview => 'ONYESHO';

  @override
  String get profA11yPreviewTitle => 'Jioni zenye utulivu zaidi';

  @override
  String get profA11yPreviewBody =>
      'Ulijiangalia siku 5 kati ya 7 zilizopita, na kupumzika jioni kunakuchukua muda mfupi zaidi.';

  @override
  String get profErrorGeneric => 'Kuna hitilafu. Jaribu tena.';

  @override
  String get profYourDetails => 'Maelezo yako';

  @override
  String get profChangePassword => 'Badilisha nenosiri';

  @override
  String get profTwoStepSetupTitle => 'Weka uthibitishaji wa hatua mbili';

  @override
  String get profNameRequired => 'Tuambie tukuite nani';

  @override
  String get profDetailsSaved => 'Maelezo yamehifadhiwa';

  @override
  String get profCallYouLabel => 'Tukuite nani?';

  @override
  String get profFullName => 'Jina kamili';

  @override
  String get profFullNameHelper =>
      'Linaonyeshwa kwa mtaalamu unayeweka naye miadi.';

  @override
  String get profChangeEmailNote =>
      'Ili kubadilisha barua pepe yako, wasiliana na timu ya msaada.';

  @override
  String get profSave => 'Hifadhi';

  @override
  String get profCurrentPasswordRequired => 'Weka nenosiri lako la sasa';

  @override
  String get profPasswordRule =>
      'Angalau herufi 12. Kifungu kifupi cha maneno kinafaa.';

  @override
  String get profPasswordsDiffer => 'Manenosiri mawili mapya ni tofauti';

  @override
  String get profPasswordChanged => 'Nenosiri limebadilishwa';

  @override
  String get profCurrentPassword => 'Nenosiri la sasa';

  @override
  String get profNewPassword => 'Nenosiri jipya';

  @override
  String get profNewPasswordAgain => 'Nenosiri jipya tena';

  @override
  String get profCodeRequired => 'Weka msimbo wa tarakimu 6';

  @override
  String get profTwoStepOn => 'Uthibitishaji wa hatua mbili umewashwa';

  @override
  String get profTwoStepLoadError => 'Hatukuweza kuanza kuweka';

  @override
  String get profTwoStepStep1 =>
      '1. Katika programu ya uthibitishaji (kama Google Authenticator au Microsoft Authenticator), ongeza akaunti na uchague kuweka ufunguo wa usanidi.';

  @override
  String get profSetupKeyCaption => 'Ufunguo wa usanidi · Mettafy';

  @override
  String profSetupKeyLabel(String key) {
    return 'Ufunguo wa usanidi $key';
  }

  @override
  String get profCopySetupKey => 'Nakili ufunguo wa usanidi';

  @override
  String get profKeyCopied => 'Ufunguo umenakiliwa';

  @override
  String get profTwoStepTimeBased =>
      'Chagua \"kulingana na muda\" (time based) ukiulizwa. Weka ufunguo huu kuwa siri.';

  @override
  String get profTwoStepStep2 =>
      '2. Weka msimbo wa tarakimu 6 unaoonyeshwa na programu.';

  @override
  String get profCode => 'Msimbo';

  @override
  String get profChecking => 'Inaangalia…';

  @override
  String get profTurnOn => 'Washa';

  @override
  String get profConsentsLoadError => 'Hatukuweza kupakia ridhaa zako';

  @override
  String get profCheckConnection => 'Angalia muunganisho wako na ujaribu tena.';

  @override
  String get profConsentsIntro =>
      'Kuzima ridhaa kunasimamisha matumizi hayo kuanzia sasa. Hakufuti kilichohifadhiwa tayari; unaweza kufanya hivyo kwenye Faragha na data.';

  @override
  String get profAuditTrail => 'Kumbukumbu za mabadiliko';

  @override
  String get profAuditTrailBody =>
      'Kila chaguo ulilofanya, la karibuni kwanza.';

  @override
  String get profShowFewer => 'Onyesha machache';

  @override
  String profShowAllChanges(int count) {
    return 'Onyesha mabadiliko yote $count';
  }

  @override
  String get profConsentOffPersonalisation =>
      'Mapendekezo na taratibu zitaacha kujirekebisha kwa ajili yako, na mienendo itaacha kusasishwa. Utaratibu wako unabaki kama ulivyo.';

  @override
  String profConsentOffClinical(String pro) {
    return '$pro hataweza tena kuona chochote ulichoshiriki. Miadi yako inabaki imewekwa.';
  }

  @override
  String get profConsentOffAi =>
      'Mwenzako ataacha kusoma matokeo yako na kujiangalia kwako. Bado anaweza kuzungumza nawe kwa jumla.';

  @override
  String get profConsentOffAudio =>
      'Kujiangalia kwa sauti hakutapatikana. Unaweza kuandika badala yake kila wakati.';

  @override
  String get profConsentOffVideo =>
      'Kujiangalia kwa video hakutapatikana. Hakuna kingine kinachobadilika.';

  @override
  String get profConsentOffReminders =>
      'Mettafy itaacha kukutumia vikumbusho. Uthibitisho wa miadi bado utafika kwa barua pepe.';

  @override
  String get profConsentOffImprovement =>
      'Data yako isiyotambulisha haitatumika tena kwa utafiti wala kuboresha Mettafy.';

  @override
  String profConsentTurnOffTitle(String consent) {
    return 'Uzime $consent?';
  }

  @override
  String get profTurnOff => 'Zima';

  @override
  String get profKeepOn => 'Acha iwashwe';

  @override
  String profConsentTurnedOnToast(String consent) {
    return '$consent imewashwa. Imerekodiwa kwenye kumbukumbu zako za mabadiliko.';
  }

  @override
  String profConsentTurnedOffToast(String consent) {
    return '$consent imezimwa. Imerekodiwa kwenye kumbukumbu zako za mabadiliko.';
  }

  @override
  String get profRequired => 'Inahitajika';

  @override
  String get profStatusOn => 'Imewashwa';

  @override
  String get profStatusOff => 'Imezimwa';

  @override
  String profStatusOnSince(String stamp, String via) {
    return 'Imewashwa tangu $stamp · $via';
  }

  @override
  String profStatusOffSince(String stamp, String via) {
    return 'Imezimwa tangu $stamp · $via';
  }

  @override
  String profHideHistoryOf(String consent) {
    return 'Ficha historia ya $consent';
  }

  @override
  String profShowHistoryOf(String consent) {
    return 'Onyesha historia ya $consent';
  }

  @override
  String get profHistory => 'Historia';

  @override
  String get profConsentRequiredNote =>
      'Inahitajika wakati una akaunti. Ili kuiondoa, futa akaunti yako kwenye Faragha na data.';

  @override
  String get profTurnedOn => 'Imewashwa';

  @override
  String get profTurnedOff => 'Imezimwa';

  @override
  String profConsentTurnedOn(String consent) {
    return '$consent imewashwa';
  }

  @override
  String profConsentTurnedOff(String consent) {
    return '$consent imezimwa';
  }

  @override
  String profStampVia(String stamp, String via) {
    return '$stamp · $via';
  }

  @override
  String get profPauseAll => 'Sitisha vikumbusho vyote';

  @override
  String get profPauseAllOn =>
      'Vimesitishwa hadi uviwashe tena. Uthibitisho wa miadi bado utafika kwa barua pepe.';

  @override
  String get profPauseAllOff =>
      'Pumzika kutoka kwa kila ukumbusho. Hakuna kinachopotea.';

  @override
  String get profRoutineReminders => 'Vikumbusho vya utaratibu';

  @override
  String get profRoutineRemindersBody =>
      'Ukumbusho mmoja laini kwa kila sehemu ya siku yako.';

  @override
  String profSlotReminder(String slot) {
    return 'Kikumbusho cha $slot';
  }

  @override
  String get profOtherNotifications => 'Arifa nyingine';

  @override
  String get profQuietHours => 'Saa za utulivu';

  @override
  String get profQuietHoursBody => 'Hakuna vikumbusho kati ya nyakati hizi.';

  @override
  String get profQuietFrom => 'Kuanzia';

  @override
  String get profQuietStart => 'Mwanzo wa saa za utulivu';

  @override
  String get profQuietUntil => 'Hadi';

  @override
  String get profQuietEnd => 'Mwisho wa saa za utulivu';

  @override
  String get profLockScreenNote =>
      'Arifa hazionyeshi kamwe matokeo, majina ya wataalamu wala maandishi ya mazungumzo kwenye skrini iliyofungwa.';

  @override
  String profSlotTimeLabel(String slot, String time) {
    return 'Muda wa kikumbusho cha $slot, $time. Badilisha';
  }

  @override
  String get profOwnDataTitle => 'Data yako ni mali yako';

  @override
  String get profOwnDataBody =>
      'Mtaalamu anaona matokeo yako baada tu ya wewe kuyashiriki kwa ushauri uliowekewa miadi, na anapoteza ufikiaji unapoacha kushiriki.';

  @override
  String get profRequestsLoadError => 'Hatukuweza kupakia maombi yako ya data';

  @override
  String get profYourData => 'Data yako';

  @override
  String get profSeeWhatWeHold => 'Ona tunachohifadhi';

  @override
  String get profSeeWhatWeHoldSub => 'Kila aina ya data kwenye akaunti yako';

  @override
  String get profManageConsents => 'Simamia ridhaa';

  @override
  String get profManageConsentsSub =>
      'Washa au zima kila matumizi ya data yako';

  @override
  String get profDeleteOneStep => 'Futa kwa hatua moja';

  @override
  String get profDeleteOneStepBody =>
      'Kila kimoja kati ya hivi kinafuta sasa, kwenye kifaa hiki na kwenye seva zetu.';

  @override
  String get profKeptRecordings => 'Rekodi zilizohifadhiwa';

  @override
  String profDeleteRecordingsSub(String summary) {
    return '$summary. Muhtasari wa kujiangalia unabaki';
  }

  @override
  String get profEverySavedConversation => 'Kila mazungumzo yaliyohifadhiwa';

  @override
  String get profEveryResult => 'Kila matokeo';

  @override
  String profDeleteResultsSub(String summary) {
    return '$summary. Nakala zilizoshirikiwa zinaondolewa pia';
  }

  @override
  String get profDeletionRequested => 'Kufuta kumeombwa';

  @override
  String get profDeleteAccountData => 'Futa akaunti na data yangu';

  @override
  String profCancelBefore(String date) {
    return 'Ghairi wakati wowote kabla ya $date';
  }

  @override
  String get profDeleteAccountDataSub =>
      'Inakamilika siku 30 baada ya kuomba, isipokuwa ukighairi';

  @override
  String get profDeleteConfirmTitle => 'Ufute akaunti na data yako?';

  @override
  String get profDeleteConfirmBody =>
      'Tutafuta akaunti yako baada ya siku 30 kuanzia leo. Hadi wakati huo unaweza kuingia na kughairi. Baada ya hapo data yako itahamishwa kutoka Mettafy hadi hifadhi salama: ingia kwa barua pepe na nenosiri lilelile ili uirejeshe, au tuombe tuifute kabisa.';

  @override
  String get profRequestDeletion => 'Omba kufutwa';

  @override
  String get profKeepMyAccount => 'Baki na akaunti yangu';

  @override
  String get profDeletionRequestedToast =>
      'Kufuta kumeombwa. Ingia ndani ya siku 30 ili kughairi.';

  @override
  String get profWhatWeHold => 'Tunachohifadhi';

  @override
  String get profLoadErrorThis => 'Hatukuweza kupakia hiki';

  @override
  String get profWhatWeHoldNote =>
      'Hamisha nakala ili kuona yaliyomo. Hakuna chochote hapa kinachotumika kufunza mifumo ya AI.';

  @override
  String get profYourExport => 'Nakala yako';

  @override
  String profExportCopied(int kb) {
    return 'Nakala ya data yako (JSON, KB $kb) iko kwenye ubao wako wa kunakili. Ibandike kwenye faili ili kuihifadhi.';
  }

  @override
  String get profNotIncludedYet => 'Bado haijajumuishwa';

  @override
  String get profDone => 'Imekamilika';

  @override
  String get profExportCopy => 'Hamisha nakala';

  @override
  String get profExportCopySub => 'Faili lenye kila kitu kwenye akaunti yako';

  @override
  String get profExportRequested => 'Nakala imeombwa';

  @override
  String get profExportPreparing => 'Tunaandaa nakala yako';

  @override
  String profExportPreparingSub(String date) {
    return 'Iliombwa $date. Gusa ili kuangalia kama iko tayari.';
  }

  @override
  String get profCancel => 'Ghairi';

  @override
  String get profCancelExport => 'Ghairi nakala';

  @override
  String get profExportCancelled => 'Nakala imeghairiwa';

  @override
  String get profExportReady => 'Nakala yako iko tayari';

  @override
  String get profExportAvailable7 => 'Inapatikana kwa siku 7';

  @override
  String profExportAvailableUntil(String date) {
    return 'Inapatikana hadi $date';
  }

  @override
  String get profRemove => 'Ondoa';

  @override
  String get profRemoveExport => 'Ondoa nakala hii';

  @override
  String get profExportRemoved => 'Nakala imeondolewa';

  @override
  String get profDownload => 'Pakua';

  @override
  String profDeleteWhatTitle(String what) {
    return 'Ufute $what?';
  }

  @override
  String get profDeleteWhatBody =>
      'Hili haliwezi kutenduliwa. Kila kitu kingine kinabaki kama kilivyo.';

  @override
  String get profDelete => 'Futa';

  @override
  String profDeletedToast(String what) {
    return 'Imefutwa: $what';
  }

  @override
  String get profDeleting => 'Inafuta…';

  @override
  String profDeleteWhatLabel(String what) {
    return 'Futa $what';
  }

  @override
  String get profDeletionCancelled =>
      'Kufuta kumeghairiwa. Hakuna kilichoondolewa.';

  @override
  String profDeletionPendingTitle(String date) {
    return 'Akaunti yako itafutwa tarehe $date';
  }

  @override
  String get profDeletionPendingBody =>
      'Hadi wakati huo kila kitu kinafanya kazi kama kawaida. Ghairi ukibadilisha nia.';

  @override
  String get profCancelDeletion => 'Ghairi ombi la kufuta';

  @override
  String get profRetentionTitle => 'Tunahifadhi vitu kwa muda gani';

  @override
  String get profWhoSeesTitle => 'Nani anaweza kuona nini';

  @override
  String profSees(String what) {
    return 'Anaona: $what';
  }

  @override
  String profNever(String what) {
    return 'Kamwe: $what';
  }

  @override
  String get profNoGrants =>
      'Kwa sasa hakuna mtaalamu anayeweza kuona chochote chako.';

  @override
  String get profGrantPaused =>
      'Imesitishwa. Kushiriki na wataalamu kumezimwa kwenye Ridhaa';

  @override
  String profGrantSees(String categories) {
    return 'Anaona $categories';
  }

  @override
  String profGrantSeesUntil(String categories, String date) {
    return 'Anaona $categories · hadi $date';
  }

  @override
  String get profGrantsError =>
      'Hatukuweza kuangalia nani ana ufikiaji. Jaribu tena';

  @override
  String get profFreePlan => 'Mpango wa bure';

  @override
  String profSince(String date) {
    return 'Tangu $date';
  }

  @override
  String get profEditProfile => 'Hariri wasifu';

  @override
  String get profPrivacyButton => 'Faragha';

  @override
  String get profYourGoals => 'Malengo yako';

  @override
  String get profEdit => 'Hariri';

  @override
  String get profGoalsBody => 'Haya yanaunda utaratibu wako na mapendekezo.';

  @override
  String get profGoalsEmpty =>
      'Hakuna malengo yaliyochaguliwa. Mapendekezo yanabaki ya jumla hadi uchague moja.';

  @override
  String get profGoalsSheetTitle => 'Ungependa kupata nini zaidi?';

  @override
  String get profGoalsSheetBody =>
      'Chagua mengi kadiri yanavyokufaa. Hii inaunda utaratibu wako.';

  @override
  String get profYourCare => 'Huduma yako';

  @override
  String get profAppointments => 'Miadi';

  @override
  String get profNothingBooked => 'Hakuna miadi';

  @override
  String profNextAppointment(String day, String time, String name) {
    return '$day, $time na $name';
  }

  @override
  String get profCarePlan => 'Mpango wa matunzo';

  @override
  String get profCarePlanNone =>
      'Mtaalamu wako anaweza kushiriki mmoja baada ya ushauri';

  @override
  String profSharedBy(String name) {
    return 'Umeshirikiwa na $name';
  }

  @override
  String get profFindProfessional => 'Tafuta mtaalamu';

  @override
  String get profFindProfessionalSub =>
      'Madaktari wa akili, wanasaikolojia na washauri';

  @override
  String get profMore => 'Zaidi';

  @override
  String get profResourcesLinkSub => 'Miongozo, maswali na nambari za dharura';

  @override
  String get profSettingsLinkSub => 'Akaunti, faragha, arifa, ufikivu';

  @override
  String get profSignOut => 'Toka';

  @override
  String get profSignOutTitle => 'Utoke kwenye Mettafy?';

  @override
  String get profSignOutBody =>
      'Kila kitu kinabaki kimehifadhiwa kwenye akaunti yako. Msaada sasa hufanya kazi bila kuingia.';

  @override
  String get profNeedHelpNow => 'Unahitaji msaada sasa hivi?';

  @override
  String get profFreeOnEveryPlan => 'Bure kwa kila mpango, kila wakati.';

  @override
  String profCrisisLine(String name, String number) {
    return '$name · $number';
  }

  @override
  String profCallLine(String name, String number) {
    return 'Piga $name, $number';
  }

  @override
  String get profOpenHelpNow => 'Fungua Msaada sasa';

  @override
  String profGuideLabel(String title, int minutes) {
    return '$title. Dakika $minutes za kusoma.';
  }

  @override
  String profMinRead(int minutes) {
    return 'Dak $minutes za kusoma';
  }

  @override
  String get profNotMedicalAdvice =>
      'Taarifa za jumla, si ushauri wa kitabibu.';

  @override
  String get profClose => 'Funga';

  @override
  String get profNoGuidesTitle => 'Hakuna miongozo inayolingana na hilo';

  @override
  String get profNoGuidesBody =>
      'Jaribu neno au mada tofauti. Msaada sasa uko umbali wa mguso mmoja kila wakati.';

  @override
  String get profClearSearch => 'Futa utafutaji';

  @override
  String get profCancelProTitle => 'Ughairi Mettafy Pro?';

  @override
  String get profCancelProNoRenew => 'Mpango wako hautasasishwa upya.';

  @override
  String profCancelProBody(String date) {
    return 'Pro inabaki hadi $date, kisha akaunti yako inahamia mpango wa Bure. Hakuna kinachofutwa, na msaada wa dharura unabaki bure.';
  }

  @override
  String get profKeepPro => 'Baki na Pro';

  @override
  String get profCancelPro => 'Ghairi Pro';

  @override
  String get profProCancelled => 'Pro imeghairiwa';

  @override
  String profProCancelledUntil(String date) {
    return 'Pro imeghairiwa. Inabaki hadi $date.';
  }

  @override
  String get profCrisisFreeTitle => 'Msaada wa dharura ni bure kila wakati';

  @override
  String get profCrisisFreeBody =>
      'Msaada sasa, nambari za dharura na mazoezi ya kujituliza havihitaji usajili kamwe, kwa mpango wowote, ukiwa umeingia au la. Kujiangalia, miadi yako na kuhamisha au kufuta data yako pia havifungiwi nyuma ya Pro kamwe.';

  @override
  String profYearlySave(int percent) {
    return 'Kila mwaka · okoa $percent%';
  }

  @override
  String get profYearly => 'Kila mwaka';

  @override
  String get profMonthly => 'Kila mwezi';

  @override
  String get profPlanFree => 'Bure';

  @override
  String get profPerAlways => 'kila wakati';

  @override
  String get profPerYear => 'kwa mwaka';

  @override
  String get profPerMonth => 'kwa mwezi';

  @override
  String profAboutPerMonth(String amount) {
    return 'Takriban $amount kwa mwezi';
  }

  @override
  String profYouSaveVsMonthly(String amount) {
    return 'Unaokoa $amount ukilinganisha na kulipa kila mwezi';
  }

  @override
  String profYouSaveVs12(String amount, String monthly) {
    return 'Unaokoa $amount ukilinganisha na 12 × $monthly';
  }

  @override
  String get profPrepaidNote => 'Imelipwa mapema: haijisasishi yenyewe.';

  @override
  String get profPaymentsUnavailable => 'Malipo hayapatikani kwa sasa.';

  @override
  String profAddMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: 'miezi $months',
      one: 'mwezi 1',
    );
    return 'Ongeza $_temp0';
  }

  @override
  String get profGetProYearly => 'Pata Pro ya mwaka';

  @override
  String get profGetProMonthly => 'Pata Pro ya mwezi';

  @override
  String get profConsultSeparate => 'Ushauri unalipiwa kando';

  @override
  String profConsultSubPro(String percent) {
    return 'Hulipiwa kwa kila miadi. Pro inapunguza $percent%; mtaalamu bado anapata ada yake yote.';
  }

  @override
  String profConsultSubFree(String percent) {
    return 'Hulipiwa kwa kila miadi, kwa mpango wowote. Pro inapunguza $percent%.';
  }

  @override
  String profEndsRenewYearly(String date) {
    return 'Inaisha tarehe $date · Sasisha kwa mwaka';
  }

  @override
  String profEndsRenewMonthly(String date) {
    return 'Inaisha tarehe $date · Sasisha kwa mwezi';
  }

  @override
  String profPlanEndsAsChosen(String date) {
    return 'Mpango wako unaisha tarehe $date, kama ulivyochagua.';
  }

  @override
  String profRenewingAdds(int months, String date, String percent) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: 'miezi $months',
      one: 'mwezi 1',
    );
    return 'Kusasisha kunaongeza $_temp0 kuanzia $date na kubakiza punguzo la $percent% kwa ushauri. Hakuna ulichohifadhi kinachopotea kwa njia yoyote.';
  }

  @override
  String profRenewYearlyPrice(String price) {
    return 'Sasisha kwa mwaka · $price';
  }

  @override
  String profRenewMonthlyPrice(String price) {
    return 'Sasisha kwa mwezi · $price';
  }

  @override
  String profProCancelledStatus(String date) {
    return 'Imeghairiwa. Pro inabaki hadi $date, kisha akaunti yako inahamia mpango wa Bure.';
  }

  @override
  String profPaidUntilYearly(String date) {
    return 'Imelipiwa hadi $date (mpango wa mwaka). Haijisasishi yenyewe; ongeza muda wakati wowote unapotaka.';
  }

  @override
  String profPaidUntilMonthly(String date) {
    return 'Imelipiwa hadi $date (mpango wa mwezi). Haijisasishi yenyewe; ongeza muda wakati wowote unapotaka.';
  }

  @override
  String get profBillingHistory => 'Historia ya malipo';

  @override
  String get profNoPayments =>
      'Bado hakuna malipo. Risiti za Pro na ushauri zinaonekana hapa.';

  @override
  String profReceipt(String id) {
    return 'Risiti $id';
  }

  @override
  String get profDemoNoMoney => 'majaribio, hakuna pesa iliyotolewa';

  @override
  String get profStatusPaid => 'Imelipwa';

  @override
  String get profStatusRefunded => 'Imerudishwa';

  @override
  String get profStatusFailed => 'Imeshindwa';

  @override
  String get profStatusPending => 'Inathibitishwa';

  @override
  String get profYourPlan => 'Mpango wako';

  @override
  String get profMoreSupport => 'Msaada zaidi';

  @override
  String get profProfileWebSubtitle =>
      'Maelezo yako, malengo yako na kila kitu kinachohusu huduma yako.';

  @override
  String get profResourcesWebSubtitle =>
      'Miongozo iliyopitiwa na wataalamu wa afya, majibu ya maswali ya kawaida, na watu wa kupigia simu.';

  @override
  String get profHelpNowAlwaysFree => 'Msaada sasa, bure kila wakati';

  @override
  String get profSettingsWebSubtitle =>
      'Akaunti yako, faragha yako, na jinsi Mettafy inavyokufanyia kazi.';

  @override
  String get profDetailName => 'Jina';

  @override
  String get profDetailEmail => 'Barua pepe';

  @override
  String get profDetailPhone => 'Simu';

  @override
  String get profDetailAge => 'Umri';

  @override
  String get profNotAdded => 'Haijaongezwa';

  @override
  String get profAgeConfirmed =>
      'Mtu mzima, miaka 18 au zaidi (imethibitishwa)';

  @override
  String get profAgeNotConfirmed => 'Haijathibitishwa';

  @override
  String get profMemberSince => 'Mwanachama tangu';

  @override
  String get profSignInSecurity => 'Kuingia na usalama';

  @override
  String get profTwoStep => 'Uthibitishaji wa hatua mbili';

  @override
  String get profTwoStepOnBody =>
      'Umewashwa. Tunaomba msimbo kutoka kwenye programu yako ya uthibitishaji unapoingia.';

  @override
  String get profTwoStepOffBody =>
      'Omba msimbo kutoka kwenye programu ya uthibitishaji unapoingia.';

  @override
  String get profTwoStepOffToast =>
      'Ili kuzima uthibitishaji wa hatua mbili, wasiliana na timu ya msaada. Uthibitishaji huu unaiweka akaunti yako salama zaidi.';

  @override
  String get profAppLock => 'Funga baada ya kutotumika';

  @override
  String get profAppLockBody =>
      'Omba alama ya kidole au PIN baada ya dakika 5 za kutotumika.';

  @override
  String get profBlurPreview => 'Ficha kwenye kibadilisha programu';

  @override
  String get profBlurPreviewBody =>
      'Fifisha Mettafy unapobadilisha kati ya programu.';

  @override
  String get profSignedInDevices => 'Vifaa vilivyoingia';

  @override
  String get profThisDevice => 'Kifaa hiki';

  @override
  String get profDeleteAccount => 'Futa akaunti';

  @override
  String get profDeleteAccountSub => 'Omba kufutwa kwa akaunti na data yako';

  @override
  String get profThemeLight => 'Angavu';

  @override
  String get profThemeLightBody => 'Nyuso angavu, kwa mchana';

  @override
  String get profThemeDark => 'Giza';

  @override
  String get profThemeDarkBody => 'Nyuso za giza kwa ngazi, rahisi zaidi usiku';

  @override
  String get profThemeMatchDevice => 'Sawa na kifaa changu';

  @override
  String get profThemeMatchDeviceBody =>
      'Inafuata mpangilio wa simu au kompyuta yako';

  @override
  String get profThemeSystem => 'Mfumo';

  @override
  String profOpensHere(String what) {
    return '$what inafunguka hapa';
  }

  @override
  String get profGuidesAndQuestions => 'Miongozo na maswali';

  @override
  String get profGuidesAndQuestionsSub =>
      'Makala, majibu na rasilimali za dharura';

  @override
  String get profContactSupport => 'Wasiliana na msaada';

  @override
  String get profContactSupportSub =>
      'Kwa kawaida tunajibu ndani ya siku moja ya kazi';

  @override
  String get profReportProblem => 'Ripoti tatizo';

  @override
  String get profLegal => 'Sheria';

  @override
  String get profTerms => 'Masharti ya matumizi';

  @override
  String get profPrivacyNotice => 'Taarifa ya faragha';

  @override
  String get profClinicalSafety => 'Taarifa ya usalama wa kitabibu';

  @override
  String get profLicences => 'Leseni za programu huria';

  @override
  String profVersion(String version) {
    return 'Toleo $version';
  }

  @override
  String get safetyEmergencyServicesName => 'Huduma za dharura';

  @override
  String get safetyEmergencyServicesDetail =>
      'Ikiwa uko hatarini sasa, au unaweza kutekeleza mawazo ya kujidhuru.';

  @override
  String get safetyCrisisLineDetail =>
      'Msaada wa bure na wa siri kutoka kwa washauri waliofunzwa, unaoendeshwa na Serikali ya India. Ongea kwa lugha yako mwenyewe.';

  @override
  String safetyCallNumber(String number) {
    return 'Piga $number';
  }

  @override
  String get safetyTrustedMessage =>
      'Sijisikii sawa sasa hivi na ningependa kuwa na mtu karibu. Unaweza kunipigia simu au kuja kwangu?';

  @override
  String get safetyCrisisTitle => 'Hauko peke yako';

  @override
  String get safetyCrisisIntro =>
      'Ikiwa mambo yanaonekana kuwa mengi mno sasa hivi, wasiliana na mtu. Huhitaji maneno sahihi, na huhitaji kueleza kila kitu.';

  @override
  String get safetyCrisisHeader => 'Msaada sasa';

  @override
  String get safetyCrisisClose => 'Funga Msaada sasa';

  @override
  String safetyNumberSemantics(String digits) {
    return 'Nambari $digits';
  }

  @override
  String safetyCallSemantics(String action, String name) {
    return '$action, $name';
  }

  @override
  String get safetyTrustedTitle => 'Zungumza na mtu unayemwamini';

  @override
  String get safetyTrustedBody =>
      'Rafiki, mwanafamilia, jirani au mfanyakazi mwenzako. Mwombe akupigie simu au akae nawe kwa muda.';

  @override
  String get safetyTrustedEyebrow => 'UNAWEZA KUTUMA';

  @override
  String safetyQuoted(String text) {
    return '“$text”';
  }

  @override
  String get safetyTrustedCopy => 'Nakili ujumbe huu';

  @override
  String get safetyTrustedCopied =>
      'Ujumbe umenakiliwa. Ubandike kwenye gumzo lolote.';

  @override
  String get safetyGroundTitle => 'Jituliza kwa muda mfupi';

  @override
  String get safetyGroundBody =>
      'Vitu vitano unavyoweza kuona, vinne unavyoweza kusikia, vitatu unavyoweza kugusa. Dak 3, macho wazi.';

  @override
  String get safetyGroundSemantics =>
      'Jituliza kwa muda mfupi. Hisi tano, dakika 3.';

  @override
  String get safetyNoteFree =>
      'Msaada sasa ni bure kwa kila mtu, kwa kila mpango. Hauhitaji usajili kamwe.';

  @override
  String get safetyNoteNotEmergency =>
      'Mettafy si huduma ya dharura na haifuatilii mazungumzo. Ukiwa nje ya India, piga nambari ya dharura ya eneo lako.';

  @override
  String get wellTagBeginner => 'Wanaoanza';

  @override
  String get wellTagGentle => 'Laini';

  @override
  String get wellTagChair => 'Kiti';

  @override
  String get wellTagRestorative => 'Kurejesha nguvu';

  @override
  String get wellTagMobility => 'Unyumbufu';

  @override
  String get wellTagMorning => 'Asubuhi';

  @override
  String get wellTagEvening => 'Jioni';

  @override
  String get wellCatYoga => 'Yoga';

  @override
  String get wellCatMeditation => 'Kutafakari';

  @override
  String get wellCatBreathing => 'Kupumua';

  @override
  String wellStageOwnPace(String step) {
    return '$step. Nenda kwa kasi yako mwenyewe.';
  }

  @override
  String wellBreathPattern(int inhale, int exhale) {
    return 'Sek $inhale kuvuta · sek $exhale kutoa';
  }

  @override
  String get wellNeedsYoga =>
      'Mkeka au kiti imara, na nafasi ya kutosha kunyoosha mikono yako.';

  @override
  String get wellNeedsMeditation =>
      'Mahali unapoweza kukaa au kulala kwa starehe. Vipokea sauti vya masikioni vinasaidia.';

  @override
  String get wellNeedsBreathing =>
      'Hakuna kitu. Kaa au simama vyovyote vile unavyostarehe.';

  @override
  String get wellNeedsReflection => 'Kitu cha kuandikia, au mawazo yako tu.';

  @override
  String get wellNeedsOther =>
      'Hakuna kitu maalum. Irekebishe kulingana na nafasi na nguvu zako.';

  @override
  String get wellSafetyYoga =>
      'Jisogeze ndani ya kiwango kinachokustarehesha. Kitu kikiuma, punguza au ruka mkao huo.';

  @override
  String get wellSafetyBreathing =>
      'Pumua kwa upole na usizuie pumzi kamwe. Ukihisi kizunguzungu, wepesi kichwani au wasiwasi zaidi, simama na upumue kawaida.';

  @override
  String get wellSafetyMeditation =>
      'Unaweza kuacha macho wazi, kujisogeza, au kusimama wakati wowote. Ikiwa kuzingatia ndani yako hakukustareheshi, jaribu chaguo la macho wazi.';

  @override
  String get wellSafetySleep =>
      'Ikiwa ugumu wa kulala unadumu kwa wiki kadhaa au unaathiri siku zako, inafaa kuzungumza na mtaalamu.';

  @override
  String get wellSafetyOther =>
      'Rekebisha kila kitu kulingana na kile mwili na nguvu zako zinaruhusu leo.';

  @override
  String wellSafetyFull(String lead, String stopIf) {
    return '$lead $stopIf Zoezi hili linasaidia ustawi wa jumla na si matibabu.';
  }

  @override
  String get wellPracticeFallback => 'Zoezi';

  @override
  String get wellOfflineNotSaved =>
      'Huko nje ya mtandao. Mabadiliko hayo hayakuhifadhiwa.';

  @override
  String get wellDurationAny => 'Urefu wowote';

  @override
  String get wellDurationShort => 'Chini ya dak 5';

  @override
  String get wellDurationMedium => 'Dak 5 hadi 15';

  @override
  String get wellDurationLong => 'Zaidi ya dak 15';

  @override
  String get wellFormatAny => 'Muundo wowote';

  @override
  String get wellFormatVideo => 'Video';

  @override
  String get wellFormatAudio => 'Sauti';

  @override
  String get wellFormatGuided => 'Kwa mwongozo';

  @override
  String get wellFormatRead => 'Ya kusoma';

  @override
  String get wellFeedbackHelpful => 'Imesaidia';

  @override
  String get wellFeedbackNotHelpful => 'Haijasaidia';

  @override
  String get wellFeedbackUncomfortable => 'Haikunistarehesha';

  @override
  String get wellFeedbackWorse => 'Ilinifanya nijisikie vibaya zaidi';

  @override
  String get wellSleepRestless => 'Bila utulivu';

  @override
  String get wellSleepOkay => 'Sawa';

  @override
  String get wellSleepRested => 'Nimepumzika';

  @override
  String get wellBreathingTitle => 'Kupumua';

  @override
  String get wellForSleep => 'Kwa usingizi';

  @override
  String get wellDayFeelsHeavy => 'Siku inapoonekana nzito';

  @override
  String get wellDayFeelsHeavySub =>
      'Mbinu fupi za kupunguza msongo, nyingi kwa macho wazi.';

  @override
  String get wellSleepStressTitle => 'Usingizi na msongo';

  @override
  String get wellSleepSettings => 'Mipangilio ya usingizi';

  @override
  String get wellBack => 'Rudi';

  @override
  String get wellOtherWays => 'Njia nyingine za kufanya mazoezi';

  @override
  String get wellPreferDifferent => 'Ungependa kitu tofauti?';

  @override
  String get wellNotToday => 'Si leo?';

  @override
  String get wellStartSession => 'Anza kipindi';

  @override
  String get wellExploreTitle => 'Gundua';

  @override
  String get wellSavedSessions => 'Vipindi vilivyohifadhiwa';

  @override
  String get wellSearchHint => 'Tafuta yoga, kupumua, usingizi';

  @override
  String get wellSearching => 'Inatafuta…';

  @override
  String get wellNoSessionsFound => 'Hakuna vipindi vilivyopatikana';

  @override
  String wellSessionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vipindi $count',
      one: 'Kipindi 1',
    );
    return '$_temp0';
  }

  @override
  String wellNothingMatches(String query) {
    return 'Hakuna kinacholingana na “$query”';
  }

  @override
  String get wellNothingMatchesBody =>
      'Jaribu neno fupi zaidi, au vinjari maktaba kwa kategoria.';

  @override
  String get wellOpenLibrary => 'Fungua maktaba';

  @override
  String get wellLoadPracticesFailed => 'Hatukuweza kupakia mazoezi';

  @override
  String wellNothingTagged(String tag) {
    return 'Hakuna chenye lebo “$tag” kwa sasa';
  }

  @override
  String get wellNothingTaggedBody =>
      'Jaribu lebo nyingine, au vinjari maktaba yote.';

  @override
  String get wellBrowseLibrary => 'Vinjari maktaba yote';

  @override
  String wellRoutineLinkSemantic(int done, int total) {
    return 'Utaratibu wa leo, $done kati ya $total zimekamilika';
  }

  @override
  String get wellTodaysRoutine => 'Utaratibu wa leo';

  @override
  String wellDoneOf(int done, int total) {
    return '$done kati ya $total zimekamilika';
  }

  @override
  String wellDoneOfMinLeft(int done, int total, int minutes) {
    return '$done kati ya $total zimekamilika · zimebaki takriban dak $minutes';
  }

  @override
  String get wellLibraryTitle => 'Yoga na kutafakari';

  @override
  String get wellSearchLibrary => 'Tafuta kwenye maktaba';

  @override
  String get wellFilters => 'Vichujio';

  @override
  String wellFiltersCount(int count) {
    return 'Vichujio · $count';
  }

  @override
  String get wellChairFriendly => 'Inafaa kwa kiti';

  @override
  String get wellEyesOpen => 'Macho wazi';

  @override
  String get wellLoadLibraryFailed => 'Hatukuweza kupakia maktaba';

  @override
  String get wellEditRoutine => 'Hariri utaratibu';

  @override
  String get wellDone => 'Imekamilika';

  @override
  String get wellEditRoutineIntro =>
      'Chagua kinachofaa kila sehemu ya siku. Kuacha nafasi wazi ni sawa.';

  @override
  String get wellSaveRoutine => 'Hifadhi utaratibu';

  @override
  String get wellNothingPlanned => 'Hakuna kilichopangwa leo';

  @override
  String get wellNothingPlannedBody =>
      'Siku huru ni sawa. Ongeza kitu kidogo ukipenda.';

  @override
  String get wellPlanSomething => 'Panga kitu';

  @override
  String get wellNotTodaySwapSkip => 'Si leo? Badilisha au ruka';

  @override
  String get wellMyWellness => 'Ustawi Wangu';

  @override
  String get wellBreathingSubtitle =>
      'Mwendo mfupi na laini wa kupumua unaoweza kuubadilisha wakati wowote. Hakuna cha kuzuia, hakuna cha kukosea.';

  @override
  String get wellExercises => 'Mazoezi';

  @override
  String get wellSleepStressSubtitle =>
      'Kupumzika jioni kwa utulivu, mtazamo wa wiki yako, na mbinu fupi kwa nyakati nzito zaidi.';

  @override
  String get wellWindDownTime => 'Muda wa kupumzika';

  @override
  String get wellExploreWebSubtitle =>
      'Mpango wako wa leo, na mazoezi ya kugundua unapoyataka.';

  @override
  String get wellSaved => 'Vilivyohifadhiwa';

  @override
  String get wellExploreByNeed => 'Gundua kulingana na unachohitaji';

  @override
  String get wellSessions => 'Vipindi';

  @override
  String get wellSeeAll => 'Tazama vyote';

  @override
  String get wellTodaysPlan => 'Mpango wa leo';

  @override
  String get wellOpenRoutine => 'Fungua utaratibu';

  @override
  String get wellNothingPlannedShort =>
      'Hakuna kilichopangwa leo. Siku huru ni sawa.';

  @override
  String get wellForThisEvening => 'Kwa jioni hii';

  @override
  String get wellGentleClose => 'Njia laini ya kufunga siku.';

  @override
  String get wellStart => 'Anza';

  @override
  String wellStartNamed(String title) {
    return 'Anza $title';
  }

  @override
  String get wellDetails => 'Maelezo';

  @override
  String wellDetailsFor(String title) {
    return 'Maelezo ya $title';
  }

  @override
  String get wellClear => 'Futa';

  @override
  String get wellLibrary => 'Maktaba';

  @override
  String get wellLibrarySubtitle =>
      'Rahisi kwa wanaoanza kwa chaguo-msingi, pamoja na matoleo ya kiti na ya macho wazi kote.';

  @override
  String get wellEditEachPart => 'Hariri kila sehemu ya siku';

  @override
  String get wellYourDay => 'Siku yako';

  @override
  String get wellDailyRoutine => 'Utaratibu wa kila siku';

  @override
  String get wellDailyRoutineSubtitle =>
      'Mpango mfupi wa leo, uliojengwa kulingana na muda na nguvu zako. Badilisha au ruka chochote.';

  @override
  String wellEyebrow(String category, String detail) {
    return '$category · $detail';
  }

  @override
  String wellMinutesShort(int minutes) {
    return 'Dak $minutes';
  }

  @override
  String get wellYouWillNeed => 'Utahitaji';

  @override
  String get wellThePoses => 'Mikao';

  @override
  String get wellWhatHappens => 'Kinachotokea';

  @override
  String get wellComfortSafety => 'Starehe na usalama';

  @override
  String get wellRemoveFromSaved => 'Ondoa kwenye vilivyohifadhiwa';

  @override
  String get wellSaveForLater => 'Hifadhi kwa baadaye';

  @override
  String get wellSavedForLater => 'Imehifadhiwa kwa baadaye';

  @override
  String get wellRemovedFromSaved => 'Imeondolewa kwenye vilivyohifadhiwa';

  @override
  String get wellLoadPracticeFailed => 'Hatukuweza kupakia zoezi hili';

  @override
  String get wellPracticeUnavailable => 'Zoezi hili halipatikani';

  @override
  String get wellPracticeUnavailableBody =>
      'Huenda limesasishwa au kuondolewa baada ya mapitio. Maktaba ina vipindi vinavyofanana.';

  @override
  String get wellOneMinute => 'Dakika moja';

  @override
  String get wellPauseAnywhere => 'Pumziko unaloweza kuchukua popote';

  @override
  String get wellSixBreaths =>
      'Pumzi sita za taratibu. Macho wazi au yamefungwa, ukiwa umekaa au umesimama.';

  @override
  String get wellStartOneMinuteReset => 'Anza kutulia kwa dakika moja';

  @override
  String wellBreathCardSemantic(String title, String pattern, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'dakika $minutes',
      one: 'dakika 1',
    );
    return '$title, $pattern, $_temp0';
  }

  @override
  String wellPatternMinutes(String pattern, int minutes) {
    return '$pattern · dak $minutes';
  }

  @override
  String get wellGentleByDesign => 'Laini kwa makusudi';

  @override
  String get wellGentleByDesignBody =>
      'Hakuna kuzuia pumzi wala chochote cha nguvu. Ukihisi kizunguzungu, wepesi kichwani au wasiwasi zaidi, simama na upumue kawaida.';

  @override
  String get wellPreferNotBreath => 'Hungependa kuzingatia pumzi?';

  @override
  String get wellPreferNotBreathBody =>
      'Hilo ni la kawaida. Kujituliza kupitia hisi zako kunaweka umakini nje ya mwili.';

  @override
  String get wellAll => 'Zote';

  @override
  String get wellLength => 'Urefu';

  @override
  String get wellFormat => 'Muundo';

  @override
  String get wellComfort => 'Starehe';

  @override
  String get wellChairFriendlyDesc => 'Kila mwendo una toleo la kukaa.';

  @override
  String get wellEyesOpenDesc =>
      'Hakuna kinachokuomba ufumbe macho au uzingatie ndani yako.';

  @override
  String wellShowSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Onyesha vipindi $count',
      one: 'Onyesha kipindi 1',
    );
    return '$_temp0';
  }

  @override
  String get wellNoFilterMatches => 'Hakuna kinacholingana na vichujio hivyo';

  @override
  String get wellNoFilterMatchesBody =>
      'Jaribu vichujio vichache au neno tofauti. Matoleo ya kiti na ya macho wazi yapo kwa vipindi vingi.';

  @override
  String get wellClearFilters => 'Futa vichujio';

  @override
  String get wellLoading => 'Inapakia';

  @override
  String get wellOffline => 'Huko nje ya mtandao';

  @override
  String get wellLoadFailed => 'Hatukuweza kupakia hiki';

  @override
  String get wellCheckConnection => 'Angalia muunganisho wako na ujaribu tena.';

  @override
  String get wellLoadRoutineFailed => 'Hatukuweza kupakia utaratibu wa leo';

  @override
  String get wellMetaAudioTranscript => 'sauti pamoja na maandishi';

  @override
  String get wellMetaChairOption => 'chaguo la kiti';

  @override
  String get wellMetaEyesOpen => 'macho wazi';

  @override
  String get wellFormatReadShort => 'Kusoma';

  @override
  String get wellBadgeChairOption => 'Chaguo la kiti';

  @override
  String get wellBadgeEyesOpen => 'Macho wazi';

  @override
  String get wellBadgeEyesOpenOption => 'Chaguo la macho wazi';

  @override
  String get wellBadgeCaptions => 'Manukuu';

  @override
  String get wellBadgeTranscript => 'Maandishi';

  @override
  String wellTileSemantic(String label, String caption) {
    return '$label. $caption';
  }

  @override
  String get wellTileYogaCaption => 'Mwendo laini, chaguo za kiti';

  @override
  String get wellTileMeditationCaption => 'Chaguo za macho wazi kote';

  @override
  String get wellTileBreathingCaption => 'Mwendo laini, bila kuzuia pumzi';

  @override
  String get wellTileSleepCaption => 'Kupumzika na kujituliza';

  @override
  String wellSuggestedBecause(String reason) {
    return 'Imependekezwa kwa sababu: $reason';
  }

  @override
  String get wellFootnote =>
      'Mazoezi ya ustawi yanasaidia ustawi wa jumla. Hayatibu hali yoyote wala hayachukui nafasi ya huduma ya kitaalamu.';

  @override
  String get wellNothingSaved => 'Bado hakuna kilichohifadhiwa';

  @override
  String get wellNothingSavedBody =>
      'Gusa alama ya kuhifadhi kwenye kipindi chochote ili kukiweka hapa.';

  @override
  String get wellPause => 'Sitisha';

  @override
  String get wellPlay => 'Cheza';

  @override
  String wellTimeOf(String position, String total) {
    return '$position kati ya $total';
  }

  @override
  String get wellStopWhenever => 'Simama wakati wowote unapohitaji';

  @override
  String get wellUnsafeHelp =>
      'Ukihisi hauko salama au umelemewa, unaweza kupata msaada sasa hivi. Ni bure kila wakati.';

  @override
  String get wellStopSession => 'Simamisha kipindi';

  @override
  String get wellGetHelpNow => 'Pata msaada sasa';

  @override
  String get wellClose => 'Funga';

  @override
  String get wellOpenPracticeFailed => 'Hatukuweza kufungua zoezi hili';

  @override
  String get wellLoadingPractice => 'Tunapakia zoezi';

  @override
  String get wellAllDoneToday => 'Yote yamekamilika kwa leo';

  @override
  String wellMinLeftToday(int minutes) {
    return 'Zimebaki takriban dak $minutes leo';
  }

  @override
  String get wellNothingElsePlanned => 'Hakuna kingine kilichopangwa leo';

  @override
  String get wellMinimumDay => 'Siku ya juhudi ndogo';

  @override
  String get wellMinimumDayDesc =>
      'Inabakiza shughuli moja fupi. Wiki yako inabaki salama.';

  @override
  String get wellMinimumDayOn => 'Leo imebaki shughuli moja fupi tu';

  @override
  String get wellMinimumDayOff => 'Mpango wako kamili umerudi';

  @override
  String get wellMetaAudio => 'sauti';

  @override
  String wellMarkDone(String title) {
    return 'Weka kuwa imekamilika: $title';
  }

  @override
  String wellMarkNotDone(String title) {
    return 'Weka kuwa haijakamilika: $title';
  }

  @override
  String wellItemSemantic(String title, String meta) {
    return '$title, $meta';
  }

  @override
  String wellItemSemanticSkipped(String title, String meta) {
    return '$title, $meta, imerukwa kwa leo';
  }

  @override
  String get wellSkippedTomorrowFresh =>
      'Imerukwa kwa leo · kesho ni mwanzo mpya';

  @override
  String get wellUndo => 'Tendua';

  @override
  String wellUndoSkip(String title) {
    return 'Tendua kuruka: $title';
  }

  @override
  String get wellReplaceOrSkip => 'Badilisha au ruka';

  @override
  String get wellSwapAudioOnly => 'sauti pekee';

  @override
  String get wellSwapSimilar => 'athari sawa ya kutuliza';

  @override
  String wellSwapSheetIntro(String slot, int minutes) {
    return '$slot · dak $minutes. Hujisikii kufanya hili leo?';
  }

  @override
  String wellSwapFor(String title) {
    return 'Badilisha kwa $title';
  }

  @override
  String wellSwappedFor(String title) {
    return 'Imebadilishwa kwa $title';
  }

  @override
  String get wellSkipForToday => 'Ruka kwa leo';

  @override
  String get wellSkipForTodayDesc =>
      'Hakuna mfululizo wa kuvunja. Kesho ni mwanzo mpya.';

  @override
  String get wellSkippedToast => 'Imerukwa kwa leo. Hakuna kilichopotea.';

  @override
  String get wellEditWholeRoutine => 'Hariri utaratibu wote';

  @override
  String wellChooseFor(String slot) {
    return 'Chagua kwa $slot';
  }

  @override
  String get wellLoadOptionsFailed => 'Hatukuweza kupakia chaguo';

  @override
  String get wellNothingSuitsSlot => 'Hakuna kinachofaa nafasi hii kwa sasa';

  @override
  String get wellLeavingFreeFine => 'Kuiacha wazi ni sawa.';

  @override
  String wellLeaveSlotFree(String slot) {
    return 'Acha $slot wazi';
  }

  @override
  String get wellSlotIntentMorning =>
      'Asubuhi · dak 3 hadi 10. Mwanzo unaowezekana wenye mwendo kidogo.';

  @override
  String get wellSlotIntentMidday =>
      'Mchana · dak 2 hadi 5. Pumziko linaloendana na kazi.';

  @override
  String get wellSlotIntentAfternoon =>
      'Alasiri · dak 5 hadi 15. Kitu cha kuchangamsha au chenye maana.';

  @override
  String get wellSlotIntentEvening =>
      'Jioni · dak 5 hadi 15. Mpito laini wa kutoka kwenye shughuli za siku.';

  @override
  String get wellSlotIntentBeforeSleep =>
      'Kabla ya kulala · dak 3 hadi 10. Inasaidia muda thabiti wa kulala.';

  @override
  String wellAddSomethingFor(String slot) {
    return 'Ongeza kitu kwa $slot';
  }

  @override
  String get wellFreeSlotFine => 'Hiari. Nafasi wazi ni sawa.';

  @override
  String get wellChange => 'Badilisha';

  @override
  String wellChangeSlotActivity(String slot) {
    return 'Badilisha shughuli ya $slot';
  }

  @override
  String wellRemoveFromSlot(String slot) {
    return 'Ondoa kwenye $slot';
  }

  @override
  String wellSlotNowFree(String slot) {
    return '$slot sasa iko wazi';
  }

  @override
  String get wellLighterDay => 'Siku nyepesi';

  @override
  String get wellLighterDayBody =>
      'Sehemu iliyobaki ya mpango wa leo inapumzika, haijapotea. Izime wakati wowote unapotaka.';

  @override
  String get wellTodayDone => 'Leo imekamilika';

  @override
  String get wellRestIsPlan => 'Kupumzika pia ni sehemu ya mpango.';

  @override
  String get wellHowPlanned => 'Jinsi leo ilivyopangwa';

  @override
  String get wellHowPlannedGoals =>
      'Kutoka kwenye malengo yako: jioni zenye utulivu zaidi na msongo mdogo wa kila siku.';

  @override
  String get wellHowPlannedTime =>
      'Imepimwa kulingana na muda uliosema unao siku za kazi.';

  @override
  String get wellHowPlannedRatings =>
      'Imeundwa kulingana na ulichotathmini kuwa kimesaidia, na kidogo zaidi cha kisichosaidia.';

  @override
  String get wellHowPlannedNoStreak =>
      'Kuruka hakuhesabiwi dhidi yako kamwe. Hakuna mfululizo wa kuvunja.';

  @override
  String get wellTonight => 'Usiku huu';

  @override
  String get wellTonightWindDownOn => 'Usiku huu · kupumzika kumewashwa';

  @override
  String get wellTakeItSlowly => 'Nenda taratibu';

  @override
  String wellWindDownStartsAt(String time) {
    return 'Kupumzika kunaanza saa $time';
  }

  @override
  String get wellWindDownOnBody =>
      'Punguza mwanga, nyamazisha simu. Anza kuchunguza mwili wakati wowote ukiwa tayari, au pumzika tu.';

  @override
  String wellWindDownPlanBody(int minutes, String time) {
    return 'Takriban dakika $minutes, ikimalizika kwa kuzima taa saa $time.';
  }

  @override
  String get wellBeginBodyScan => 'Anza kuchunguza mwili';

  @override
  String get wellEndWindDown => 'Maliza kupumzika';

  @override
  String get wellStartWindDownNow => 'Anza kupumzika sasa';

  @override
  String get wellWindDownChecklist => 'Orodha ya kupumzika';

  @override
  String get wellHowDidYouSleep => 'Ulilalaje?';

  @override
  String get wellLastNight => 'Jana usiku';

  @override
  String wellHoursMinutes(int hours, String minutes) {
    return 'Saa $hours dak $minutes';
  }

  @override
  String get wellLoadSleepWeekFailed =>
      'Hatukuweza kupakia wiki yako ya usingizi';

  @override
  String get wellRateFewNights =>
      'Tathmini usiku kadhaa na wiki yako itaonekana hapa.';

  @override
  String wellSleepWeekSemantic(String low, String high) {
    return 'Usingizi wiki hii, kati ya $low na $high kwa usiku';
  }

  @override
  String wellSleepAverage(String average) {
    return 'Wastani wiki hii $average, kutoka kwa kujiangalia kwako.';
  }

  @override
  String get wellSteadyBedtimeFallback =>
      'Kwa nini muda thabiti wa kulala unasaidia';

  @override
  String wellMinRead(int minutes) {
    return 'Dak $minutes za kusoma';
  }

  @override
  String get wellPoorSleepTitle => 'Ikiwa usingizi mbaya unaendelea';

  @override
  String get wellPoorSleepBody =>
      'Ugumu wa kulala unapodumu kwa wiki kadhaa au kuathiri siku zako, mtaalamu anaweza kusaidia kuangalia sababu. Mazoezi haya yanasaidia utaratibu; hayatibu tatizo la kukosa usingizi.';

  @override
  String get wellFindHelp => 'Tafuta msaada';

  @override
  String get wellWindDownReminder =>
      'Kikumbusho laini dakika 20 kabla ya kuzima taa. Kinabaki kimya na hakirudiwi kamwe.';

  @override
  String wellStartAt(String time) {
    return 'Anza saa $time';
  }

  @override
  String wellLightsOutAt(String time) {
    return 'Zima taa saa $time';
  }

  @override
  String get wellBreatheIn => 'Vuta pumzi';

  @override
  String get wellBreatheOut => 'Toa pumzi';

  @override
  String get wellBreatheRest => 'Pumzika';

  @override
  String get wellPaused => 'Imesitishwa';

  @override
  String get wellSlower => 'Polepole zaidi';

  @override
  String get wellFaster => 'Haraka zaidi';

  @override
  String wellPaceSemantic(int inhale, int exhale) {
    return 'Kasi yako: sekunde $inhale kuvuta, sekunde $exhale kutoa';
  }

  @override
  String get wellYourPace => 'Kasi yako';

  @override
  String get wellResume => 'Endelea';

  @override
  String get wellFinish => 'Maliza';

  @override
  String get wellLightHeaded =>
      'Unahisi wepesi kichwani? Simama na upumue kawaida.';

  @override
  String get wellTryGrounding => 'Jaribu kujituliza badala yake';

  @override
  String get wellStopAndClose => 'Simama na ufunge';

  @override
  String get wellSafetyInfo => 'Taarifa za usalama';

  @override
  String get wellBreathStopInfo =>
      'Pumua kwa upole na usizuie pumzi kamwe. Ukihisi kizunguzungu, wepesi kichwani, kukosa pumzi, hofu au dhiki zaidi, simama na upumue kawaida.';

  @override
  String wellBreathHowReduced(String inCue, String outCue) {
    return 'Vuta pumzi hesabu inapoendelea kwenye “$inCue”, na toa kwenye “$outCue”. Kupitia pua ikiwa inakustarehesha.';
  }

  @override
  String get wellBreathHow =>
      'Vuta inapokua, toa inaposinyaa. Pumua kupitia pua ikiwa inakustarehesha.';

  @override
  String get wellTranscript => 'Maandishi';

  @override
  String get wellSleepTimer => 'Kipima muda cha usingizi';

  @override
  String get wellSleepTimerOff => 'Kimezimwa · cheza hadi mwisho';

  @override
  String wellPauseAfter(int minutes) {
    return 'Sitisha baada ya dak $minutes';
  }

  @override
  String get wellCloseSession => 'Funga kipindi';

  @override
  String get wellCaptionsOn => 'Manukuu yamewashwa';

  @override
  String get wellCaptionsOff => 'Manukuu yamezimwa';

  @override
  String get wellClosePlayer => 'Funga kicheza';

  @override
  String wellSleepTimerSet(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Kipima muda cha usingizi, dakika $minutes',
      one: 'Kipima muda cha usingizi, dakika 1',
    );
    return '$_temp0';
  }

  @override
  String wellPoseOf(int current, int total) {
    return 'Mkao $current kati ya $total';
  }

  @override
  String wellStageOf(int current, int total) {
    return 'Hatua $current kati ya $total';
  }

  @override
  String wellSeated(String line) {
    return 'Ukiwa umekaa: $line';
  }

  @override
  String get wellBack10 => 'Rudi sekunde 10';

  @override
  String get wellForward10 => 'Songa mbele sekunde 10';

  @override
  String get wellStandingVersion => 'Toleo la kusimama';

  @override
  String get wellChairVersion => 'Toleo la kiti';

  @override
  String get wellNextPose => 'Mkao unaofuata';

  @override
  String get wellBackgroundSound => 'Sauti ya nyuma';

  @override
  String get wellBackgroundSoundOn => 'Sauti ya nyuma imewashwa';

  @override
  String get wellBackgroundSoundOff => 'Sauti ya nyuma imezimwa';

  @override
  String wellPlaybackSpeed(String speed) {
    return 'Kasi ya kucheza $speed';
  }

  @override
  String get wellSafetyWhenStop => 'Usalama: wakati wa kusimama';

  @override
  String get wellPainDizziness => 'Maumivu, kizunguzungu au dhiki?';

  @override
  String get wellStopAnyTime => 'Simama wakati wowote';

  @override
  String get wellHideTranscript => 'Ficha maandishi';

  @override
  String wellVideoSemantic(String title) {
    return 'Video ya $title';
  }

  @override
  String wellVideoChairSemantic(String title) {
    return 'Video ya $title, toleo la kiti';
  }

  @override
  String wellTranscriptLineSemantic(String time, String title, String line) {
    return '$time, $title. $line';
  }

  @override
  String get wellRestWell => 'Pumzika vizuri';

  @override
  String get wellNicelyDone => 'Umefanya vizuri';

  @override
  String get wellAnyPracticeCounts => 'Zoezi lolote linahesabika.';

  @override
  String get wellEverythingToday => 'Hayo ndiyo yote kwa leo.';

  @override
  String wellProgressToday(String done, String total) {
    return 'Hizo ni $done kati ya $total kwa leo.';
  }

  @override
  String wellNumberWord(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'sifuri',
      '1': 'moja',
      '2': 'mbili',
      '3': 'tatu',
      '4': 'nne',
      '5': 'tano',
      '6': 'sita',
      '7': 'saba',
      '8': 'nane',
      'other': '$n',
    });
    return '$_temp0';
  }

  @override
  String wellDoneBody(String title, int minutes, String progress) {
    return '$title · dak $minutes. $progress';
  }

  @override
  String wellDoneBodyQuiet(String title, int minutes, String progress) {
    return '$title · dak $minutes. $progress Hakuna kingine cha kufanya usiku huu.';
  }

  @override
  String get wellStoppingFine => 'Kusimama ni sawa kila wakati';

  @override
  String wellPractisedFor(int minutes) {
    return 'Ulifanya mazoezi kwa dak $minutes. Hilo bado linahesabika, ukipenda.';
  }

  @override
  String get wellListeningIsPractice =>
      'Kusikiliza unachohitaji ni sehemu ya zoezi.';

  @override
  String get wellCountItToday => 'Hesabu kwa leo';

  @override
  String get wellBackToToday => 'Rudi kwa leo';

  @override
  String get wellTalkWithCompanion => 'Zungumza kuhusu hilo na mwenzako';

  @override
  String get wellFeedbackPrompt =>
      'Jibu lako linaunda tunachopendekeza baadaye.';

  @override
  String get wellFeedbackHelpfulReply =>
      'Asante. Tutapendekeza zaidi kama hili.';

  @override
  String get wellFeedbackNotHelpfulReply =>
      'Asante kwa kutuambia. Tutalipendekeza mara chache zaidi na kujaribu kitu tofauti.';

  @override
  String get wellFeedbackUncomfortableReply =>
      'Asante kwa kutuambia. Tutaacha kupendekeza hili. Huhitaji kamwe kulazimisha kupitia usumbufu.';

  @override
  String get wellGentlerOption => 'Chaguo laini zaidi';

  @override
  String get wellHowDidThatFeel => 'Ulijisikiaje?';

  @override
  String get wellFeedbackNotSaved =>
      'Jibu lako halikuhifadhiwa. Jaribu tena baada ya muda mfupi.';

  @override
  String get wellWorseReply =>
      'Samahani kwamba lilifanya mambo kuwa magumu zaidi. Hatutalipendekeza tena. Hisia hiyo ikiendelea, kuzungumza na mtu kunaweza kusaidia.';

  @override
  String get wellTalkItThrough => 'Zungumza kuhusu hilo';

  @override
  String get wellTalkItThroughSub => 'Mwenzako wa AI · si mtaalamu wa afya';

  @override
  String get wellFindProfessional => 'Tafuta mtaalamu';

  @override
  String get wellFindProfessionalSub =>
      'Washauri na wanasaikolojia wenye nafasi wiki hii';

  @override
  String get wellNeedHelpNow => 'Unahitaji msaada sasa hivi?';

  @override
  String get wellNeedHelpNowSub => 'Msaada wa bure na wa haraka, wakati wowote';

  @override
  String get wellMettafyDisclaimer =>
      'Mettafy inasaidia ustawi. Haitambui wala haitibu magonjwa.';

  @override
  String get wellFeelNow => 'Unajisikiaje sasa?';

  @override
  String wellFeelBefore(String mood) {
    return 'Awali ulisema: $mood.';
  }

  @override
  String wellFeelUp(String before, String after) {
    return 'Kutoka $before hadi $after.';
  }

  @override
  String get wellFeelUpBody =>
      'Dakika chache zimeleta tofauti leo. Hiyo ni yako.';

  @override
  String get wellFeelSame =>
      'Ulibaki tulivu. Kujipa muda huu kuna maana, hisia yoyote ile.';

  @override
  String get wellFeelLow =>
      'Asante kwa uaminifu wako. Siku nyingine ni nzito, na huhitaji kuubeba uzito huo peke yako.';

  @override
  String get wellFeelThanks =>
      'Asante. Hilo husaidia Mettafy kujifunza kinachokufaa.';

  @override
  String get wellNewStar => 'Nyota mpya katika anga lako';
}
