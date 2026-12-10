// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for Gujarati (`gu`).
class L10nGu extends L10n {
  L10nGu([String locale = 'gu']) : super(locale);

  @override
  String get accountRestoreTitle => 'તમારું એકાઉન્ટ પાછું લાવવું છે?';

  @override
  String get accountRestoreBody =>
      'આ એકાઉન્ટ કાઢી નાખવામાં આવ્યું હતું. તેમાંનું બધું સુરક્ષિત રાખ્યું છે અને તમે છોડ્યું હતું તેવું જ હવે પાછું આવી શકે છે.';

  @override
  String get accountRestoreAction => 'મારું એકાઉન્ટ પાછું લાવો';

  @override
  String get accountRestoreNotNow => 'હમણાં નહીં';

  @override
  String get accountRestoreDeclined =>
      'તમારું એકાઉન્ટ કાઢી નાખેલું જ રહેશે. તેને કાયમ માટે ભૂંસવા અમારો સંપર્ક કરો.';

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
  String get assessScaleOftenNotAtAll => 'બિલકુલ નહીં';

  @override
  String get assessScaleOftenRarely => 'ભાગ્યે જ';

  @override
  String get assessScaleOftenSometimes => 'ક્યારેક';

  @override
  String get assessScaleOftenOften => 'ઘણી વાર';

  @override
  String get assessScaleOftenMostOfTheTime => 'મોટા ભાગે';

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
      'મૂડ મોટા ભાગના દિવસોનો સૂર નક્કી કરે છે. સારી અને મુશ્કેલ બંને પળો વિશે સાથે પૂછવાથી, ફક્ત એક વિશે પૂછવા કરતાં વધુ સાચું ચિત્ર મળે છે.';

  @override
  String get assessWbWhySleep =>
      'ઊંઘ તમારી ઊર્જા, મૂડ અને ધ્યાન પર અસર કરે છે. તમારા જવાબો અમને સૂતાં પહેલાં શાંત થવા માટે યોગ્ય પ્રવૃત્તિઓ સૂચવવામાં મદદ કરે છે.';

  @override
  String get assessWbWhyStress =>
      'જે તણાવ ઓછો થતો નથી તે ઘણી વાર ઊંઘ અને મૂડમાં દેખાય છે. આનાથી અમને ખબર પડે છે કે તે વધી રહ્યો છે કે નહીં.';

  @override
  String get assessWbWhyConnection =>
      'બીજાઓ સાથે જોડાયેલા હોવાની લાગણી સુખાકારીનું સૌથી મજબૂત રક્ષણ છે.';

  @override
  String get assessInsWellbeingTitle => 'સુખાકારી ચેક';

  @override
  String get assessStemTwoWeeks => 'છેલ્લા બે અઠવાડિયામાં';

  @override
  String get assessInsWellbeingSummary =>
      'રોજિંદા જીવનના ચાર ક્ષેત્રો પર એક વ્યાપક નજર: મૂડ, ઊંઘ, તણાવ અને જોડાણ. તે બતાવે છે કે કયાં ક્ષેત્રો સારાં ચાલી રહ્યાં છે અને કયાં થોડું ધ્યાન માગી શકે છે, અને દરેક માટે સૂચનો આપે છે.';

  @override
  String get assessInsWellbeingConcern => 'એક અથવા વધુ ક્ષેત્રો';

  @override
  String get assessInsWellbeingWhy =>
      'આ ચેક રોજિંદા ક્ષેત્રો પર નજર નાખે છે, જેથી તમારો પ્લાન અત્યારે તમારા માટે સૌથી મહત્ત્વની બાબતો પર ધ્યાન આપી શકે.';

  @override
  String get assessWbQ1 => 'તમે કેટલી વાર ખુશ અને પ્રસન્ન અનુભવ્યું છે?';

  @override
  String get assessWbQ2 => 'તમે કેટલી વાર ઉદાસ, નીરસ કે હતાશ અનુભવ્યું છે?';

  @override
  String get assessWbQ3 =>
      'તમને સામાન્ય રીતે ગમતી બાબતોનો તમે કેટલી વાર આનંદ માણ્યો છે?';

  @override
  String get assessWbQ4 =>
      'આવનારા દિવસો વિશે તમે કેટલી વાર આશાવાદી અનુભવ્યું છે?';

  @override
  String get assessWbQ5 => 'તમે કેટલી વાર તાજગી સાથે જાગ્યા છો?';

  @override
  String get assessWbQ6 =>
      'તમને કેટલી વાર ઊંઘ આવવામાં કે ઊંઘ ટકાવી રાખવામાં મુશ્કેલી પડી છે?';

  @override
  String get assessWbQ7 =>
      'દિવસ દરમિયાન તમે કેટલી વાર ઊંઘરેટા કે થાકેલા અનુભવ્યું છે?';

  @override
  String get assessWbQ8 => 'તમે કેટલી વાર સૂવાનો સમય લગભગ નિયમિત રાખ્યો છે?';

  @override
  String get assessWbQ9 =>
      'તમે કેટલી વાર બેચેન અનુભવ્યું છે કે મન શાંત કરી શક્યા નથી?';

  @override
  String get assessWbQ10 =>
      'દિવસે જે માગ્યું તે સંભાળી શકવા માટે તમે કેટલી વાર સક્ષમ અનુભવ્યું છે?';

  @override
  String get assessWbQ11 =>
      'તમે કેટલી વાર ચીડિયા કે જલદી ગુસ્સે થતા હોવાનું અનુભવ્યું છે?';

  @override
  String get assessWbQ12 =>
      'તમને કેટલી વાર એવો સમય મળ્યો છે જે ખરેખર તમારો પોતાનો લાગ્યો હોય?';

  @override
  String get assessWbQ13 => 'તમે કેટલી વાર આસપાસના લોકો સાથે નિકટતા અનુભવી છે?';

  @override
  String get assessWbQ14 => 'તમે કેટલી વાર એકલા કે બાકાત અનુભવ્યું છે?';

  @override
  String get assessWbQ15 =>
      'જરૂર પડી ત્યારે તમારી પાસે વાત કરવા માટે કોઈ કેટલી વાર હતું?';

  @override
  String get assessWbQ16 =>
      'તમે કેટલી વાર સામાન્ય કરતાં વધુ એકલા રહેવા ઇચ્છ્યું છે?';

  @override
  String get assessInsPhq9Title => 'મૂડ ચેક';

  @override
  String get assessInsPhq9Summary =>
      'ઉદાસ મૂડ, થાક અને રસ ઓછો થવો તમને કેટલી વાર અવરોધરૂપ બન્યા છે તે જુએ છે. તે તમને સમજૂતી સાથે એક શ્રેણી અને આગળ શું કરવું તેનાં સૂચનો આપે છે.';

  @override
  String get assessInsPhq9Concern => 'ઉદાસ મૂડ';

  @override
  String get assessInsPhq9Why =>
      'આ પ્રશ્નો મૂડની એક વ્યાપક રીતે વપરાતી સ્ક્રીનિંગનો ભાગ છે. સાથે મળીને તે બતાવે છે કે ઉદાસ મૂડની રોજિંદા જીવન પર કેટલી અસર થઈ છે.';

  @override
  String get assessInsPhq9Topic1 => 'કામો કરવામાં રસ કે આનંદ';

  @override
  String get assessInsPhq9Topic2 => 'ઉદાસ કે નિરાશ અનુભવવું';

  @override
  String get assessInsPhq9Topic3 => 'ઊંઘ: બહુ ઓછી કે બહુ વધારે';

  @override
  String get assessInsPhq9Topic4 => 'થાક કે ઓછી ઊર્જા';

  @override
  String get assessInsPhq9Topic5 => 'ભૂખ: બહુ ઓછી કે બહુ વધારે';

  @override
  String get assessInsPhq9Topic6 => 'તમે તમારા વિશે કેવું અનુભવતા રહ્યા છો';

  @override
  String get assessInsPhq9Topic7 => 'રોજિંદી બાબતો પર ધ્યાન કેન્દ્રિત કરવું';

  @override
  String get assessInsPhq9Topic8 =>
      'ધીમે હલનચલન કરવું કે બોલવું, અથવા બેચેની અનુભવવી';

  @override
  String get assessInsPhq9Topic9 =>
      'અહીં ન હોવું વધુ સારું એવા વિચારો, અથવા પોતાને નુકસાન પહોંચાડવાના વિચારો';

  @override
  String get assessInsGad7Title => 'ચિંતા ચેક';

  @override
  String get assessInsGad7Summary =>
      'ચિંતા, ગભરાટ અને બેચેની તમને કેટલી વાર અવરોધરૂપ બન્યાં છે તે જુએ છે. તે તમને સમજૂતી સાથે એક શ્રેણી અને આગળ શું કરવું તેનાં સૂચનો આપે છે.';

  @override
  String get assessInsGad7Concern => 'ચિંતા અને ગભરાટ';

  @override
  String get assessInsGad7Why =>
      'આ પ્રશ્નો ચિંતાની એક વ્યાપક રીતે વપરાતી સ્ક્રીનિંગનો ભાગ છે. તે બતાવે છે કે ચિંતાની રોજિંદા જીવન પર કેટલી અસર થઈ છે.';

  @override
  String get assessInsGad7Topic1 => 'ગભરાટ કે બેચેની અનુભવવી';

  @override
  String get assessInsGad7Topic2 => 'ચિંતા અટકાવી કે કાબૂમાં રાખી શકવી';

  @override
  String get assessInsGad7Topic3 => 'ઘણી જુદી જુદી બાબતોની ચિંતા કરવી';

  @override
  String get assessInsGad7Topic4 => 'આરામ કરવામાં મુશ્કેલી';

  @override
  String get assessInsGad7Topic5 => 'એટલી બેચેની કે સ્થિર બેસવું મુશ્કેલ લાગે';

  @override
  String get assessInsGad7Topic6 => 'સહેલાઈથી નારાજ કે ચીડિયા થઈ જવું';

  @override
  String get assessInsGad7Topic7 => 'કંઈક ખરાબ થઈ શકે છે એવું લાગવું';

  @override
  String get assessInsPss10Title => 'તણાવ ચેક';

  @override
  String get assessStemLastMonth => 'છેલ્લા મહિનામાં';

  @override
  String get assessInsPss10Summary =>
      'તાજેતરમાં જીવન કેટલું અણધાર્યું, કાબૂ બહાર અને બોજારૂપ લાગ્યું છે તે જુએ છે. તે અનુભવાતો તણાવ માપે છે, કોઈ બીમારી નહીં.';

  @override
  String get assessInsPss10Concern => 'તણાવ';

  @override
  String get assessInsPss10Why =>
      'આ પ્રશ્નો માપે છે કે તમને જીવન કેટલું તણાવભર્યું લાગ્યું છે, જે કેટલું બધું ચાલી રહ્યું છે તેનાથી અલગ બાબત છે.';

  @override
  String get assessInsPss10Topic1 => 'કંઈક અણધાર્યું બનવાથી અસ્વસ્થ થવું';

  @override
  String get assessInsPss10Topic2 =>
      'મહત્ત્વની બાબતો કાબૂમાં ન રાખી શકવાની લાગણી';

  @override
  String get assessInsPss10Topic3 => 'ગભરાટ અને તણાવ અનુભવવો';

  @override
  String get assessInsPss10Topic4 =>
      'અંગત સમસ્યાઓ સંભાળવામાં આત્મવિશ્વાસ અનુભવવો';

  @override
  String get assessInsPss10Topic5 =>
      'બધું તમારી તરફેણમાં ચાલી રહ્યું છે એવું લાગવું';

  @override
  String get assessInsPss10Topic6 => 'બધું સંભાળી ન શકવાની લાગણી';

  @override
  String get assessInsPss10Topic7 => 'ચીડ પર કાબૂ રાખી શકવો';

  @override
  String get assessInsPss10Topic8 => 'બધું તમારા નિયંત્રણમાં છે એવું લાગવું';

  @override
  String get assessInsPss10Topic9 => 'તમારા કાબૂ બહારની બાબતોથી ગુસ્સે થવું';

  @override
  String get assessInsPss10Topic10 => 'મુશ્કેલીઓનો ઢગલો બહુ મોટો થઈ જવો';

  @override
  String get assessInsIsiTitle => 'ઊંઘ ચેક';

  @override
  String get assessInsIsiSummary =>
      'ઊંઘ આવવી, ઊંઘ ટકવી, વહેલા જાગી જવું અને ઊંઘની તમારા દિવસો પર થતી અસર જુએ છે. તે તમને એક શ્રેણી અને સારી રાતો માટે સૂચનો આપે છે.';

  @override
  String get assessInsIsiConcern => 'ઊંઘની તકલીફો';

  @override
  String get assessInsIsiWhy =>
      'આ પ્રશ્નો ઊંઘની એક વ્યાપક રીતે વપરાતી સ્ક્રીનિંગનો ભાગ છે. તે બતાવે છે કે ઊંઘની તમારા દિવસો પર કેટલી અસર થઈ છે.';

  @override
  String get assessInsIsiTopic1 => 'ઊંઘ આવવામાં મુશ્કેલી';

  @override
  String get assessInsIsiTopic2 => 'ઊંઘ ટકાવી રાખવામાં મુશ્કેલી';

  @override
  String get assessInsIsiTopic3 => 'બહુ વહેલા જાગી જવું';

  @override
  String get assessInsIsiTopic4 => 'તમારી હાલની ઊંઘથી સંતોષ';

  @override
  String get assessInsIsiTopic5 => 'ઊંઘની સમસ્યાઓ બીજાઓને કેટલી દેખાય છે';

  @override
  String get assessInsIsiTopic6 => 'તમારી ઊંઘ વિશે ચિંતા કે તકલીફ';

  @override
  String get assessInsIsiTopic7 => 'ઊંઘની તમારા રોજિંદા કામકાજ પર અસર';

  @override
  String get assessInsBrsTitle => 'સ્થિતિસ્થાપકતા ચેક';

  @override
  String get assessStemInGeneral => 'સામાન્ય રીતે તમારા વિશે વિચારતાં';

  @override
  String get assessInsBrsSummary =>
      'મુશ્કેલ સમય પછી તમે સામાન્ય રીતે કેવી રીતે ફરી ઊભા થાઓ છો તે જુએ છે. તે એક એવી શક્તિ વર્ણવે છે જે તમે વિકસાવી શકો, કોઈ નબળાઈ નહીં.';

  @override
  String get assessInsBrsConcern => 'મુશ્કેલ સમય પછી ફરી ઊભા થવું';

  @override
  String get assessInsBrsWhy =>
      'તમે સામાન્ય રીતે આંચકાઓમાંથી કેવી રીતે બહાર આવો છો તે જાણવાથી અમને એવા અભ્યાસ સૂચવવામાં મદદ મળે છે જે પહેલેથી કામ કરતી બાબતો પર આધારિત હોય.';

  @override
  String get assessInsBrsTopic1 => 'મુશ્કેલ સમય પછી ઝડપથી ફરી ઊભા થવું';

  @override
  String get assessInsBrsTopic2 => 'તણાવભરી ઘટનાઓમાંથી પસાર થવામાં મુશ્કેલી';

  @override
  String get assessInsBrsTopic3 => 'તણાવભરી ઘટનામાંથી બહાર આવવું';

  @override
  String get assessInsBrsTopic4 =>
      'કંઈક ખરાબ બને ત્યારે પાછા સામાન્ય થવું મુશ્કેલ લાગવું';

  @override
  String get assessInsBrsTopic5 => 'મુશ્કેલ સમયમાંથી પાર ઊતરવું';

  @override
  String get assessInsBrsTopic6 => 'આંચકાઓમાંથી બહાર આવવામાં લાંબો સમય લાગવો';

  @override
  String get assessInsUcla3Title => 'એકલતા ચેક';

  @override
  String get assessStemHowOftenFeel => 'How often do you feel';

  @override
  String get assessInsUcla3Summary =>
      'બીજાઓ સાથે જોડાયેલા હોવાની લાગણી વિશે ત્રણ ટૂંકા પ્રશ્નો. એકલતા સામાન્ય છે અને તે બદલાઈ શકે છે.';

  @override
  String get assessInsUcla3Concern => 'અલગ પડી ગયાની લાગણી';

  @override
  String get assessInsUcla3Why =>
      'અલગ પડી ગયાની લાગણી ઊંઘ, મૂડ અને તણાવ પર અસર કરે છે. તેના પર ધ્યાન આપવું જરૂરી છે કે નહીં તે જોવા માટે ત્રણ પ્રશ્નો પૂરતા છે.';

  @override
  String get assessInsUcla3Topic1 => 'સાથનો અભાવ';

  @override
  String get assessInsUcla3Topic2 => 'બાકાત હોવાની લાગણી';

  @override
  String get assessInsUcla3Topic3 => 'બીજાઓથી અલગ પડી ગયાની લાગણી';

  @override
  String get assessInsWho5Title => 'સુખાકારી સૂચકાંક';

  @override
  String get assessInsWho5ShortTitle => 'સુખાકારી સૂચકાંક';

  @override
  String get assessInsWho5Summary =>
      'સકારાત્મક સુખાકારી વિશે પાંચ ટૂંકા પ્રશ્નો: મૂડ, શાંતિ, ઊર્જા, આરામ અને રસ. વધુ ઊંચા જવાબોનો અર્થ વધુ સારી સુખાકારી.';

  @override
  String get assessInsWho5Concern => 'ઓછી સુખાકારી';

  @override
  String get assessInsWho5Why =>
      'આ સકારાત્મક સુખાકારીનું એક ટૂંકું, વ્યાપક રીતે વપરાતું માપ છે.';

  @override
  String get assessInsWho5Topic1 => 'ખુશ અને પ્રસન્ન અનુભવવું';

  @override
  String get assessInsWho5Topic2 => 'શાંત અને હળવાશ અનુભવવી';

  @override
  String get assessInsWho5Topic3 => 'સક્રિય અને સ્ફૂર્તિલા અનુભવવું';

  @override
  String get assessInsWho5Topic4 => 'તાજગી અને આરામ સાથે જાગવું';

  @override
  String get assessInsWho5Topic5 =>
      'રોજિંદું જીવન તમને રસ પડે એવી બાબતોથી ભરેલું હોવું';

  @override
  String get assessInsAsrsTitle => 'ધ્યાન-ક્ષમતા ચેક';

  @override
  String get assessInsAsrsSummary => 'રોજિંદા જીવનમાં ધ્યાન અને બેચેની જુએ છે.';

  @override
  String get assessInsAsrsConcern => 'ધ્યાન';

  @override
  String get assessInsPcptsd5Title => 'આઘાત-સંબંધિત ચેક';

  @override
  String get assessInsPcptsd5Summary =>
      'ભૂતકાળનો કોઈ મુશ્કેલ અનુભવ હજુ પણ તમને કેવી રીતે અસર કરી રહ્યો હોઈ શકે તે જુએ છે.';

  @override
  String get assessInsPcptsd5Concern => 'કોઈ મુશ્કેલ અનુભવ';

  @override
  String get assessInsMdqTitle => 'મૂડમાં ઉતાર-ચઢાવ ચેક';

  @override
  String get assessInsMdqSummary =>
      'અસામાન્ય રીતે ઊંચી ઊર્જા કે મૂડના સમયગાળા જુએ છે.';

  @override
  String get assessInsMdqConcern => 'મૂડમાં ઉતાર-ચઢાવ';

  @override
  String get assessAreaWellbeing => 'સુખાકારી';

  @override
  String get assessAreaMood => 'મૂડ';

  @override
  String get assessAreaAnxiety => 'ચિંતા';

  @override
  String get assessAreaStress => 'તણાવ';

  @override
  String get assessAreaSleep => 'ઊંઘ';

  @override
  String get assessAreaResilience => 'સ્થિતિસ્થાપકતા';

  @override
  String get assessAreaLoneliness => 'એકલતા';

  @override
  String get assessAreaFocused => 'કેન્દ્રિત';

  @override
  String get assessDomainMood => 'મૂડ';

  @override
  String get assessDomainSleep => 'ઊંઘ';

  @override
  String get assessDomainStress => 'તણાવ';

  @override
  String get assessDomainConnection => 'જોડાણ';

  @override
  String get assessTimeframeTwoWeeks => 'છેલ્લાં બે અઠવાડિયાં';

  @override
  String get assessTimeframeMonth => 'છેલ્લો મહિનો';

  @override
  String get assessTimeframeSixMonths => 'છેલ્લા છ મહિના';

  @override
  String get assessTimeframeGeneral => 'સામાન્ય રીતે';

  @override
  String get assessTimeframeEver => 'ક્યારેય પણ';

  @override
  String get assessBandTypical => 'સામાન્ય';

  @override
  String get assessBandSomewhatElevated => 'થોડું વધારે';

  @override
  String get assessBandElevated => 'વધારે';

  @override
  String get assessBandTypicalLower => 'સામાન્ય';

  @override
  String get assessBandSomewhatElevatedLower => 'થોડું વધારે';

  @override
  String get assessBandElevatedLower => 'વધારે';

  @override
  String assessBandSentence(String band) {
    return 'તમારું પરિણામ શ્રેણીના $band ભાગમાં છે';
  }

  @override
  String get assessWhenTwoWeeks => 'છેલ્લાં બે અઠવાડિયાં';

  @override
  String get assessWhenMonth => 'છેલ્લો મહિનો';

  @override
  String get assessWhenGeneral => 'સામાન્ય સમય';

  @override
  String assessNotDiagnosisNote(String when) {
    return 'આ સ્ક્રીનિંગનું પરિણામ છે, નિદાન નથી. તે $when વિશેના તમારા જવાબો દર્શાવે છે અને બદલાઈ શકે છે.';
  }

  @override
  String get assessStepTalkTitle => 'વાત કરીને સમજો';

  @override
  String get assessStepTalkDetail => 'તમારા AI સાથી સાથે, અત્યારે જ';

  @override
  String get assessStepProTitle => 'કોઈ પ્રોફેશનલ સાથે વાત કરવાનું વિચારો';

  @override
  String get assessStepProDetail => 'આ અઠવાડિયે કોની પાસે સમય છે તે જુઓ';

  @override
  String get assessStepRemindTitle => 'બે અઠવાડિયાં પછી ફરી ચેક કરો';

  @override
  String get assessStepRemindDetail => 'અમે તમને એક વાર, શાંતિથી યાદ અપાવીશું';

  @override
  String get assessStepGentlerTitle => 'આ અઠવાડિયે થોડી હળવી દિનચર્યા';

  @override
  String get assessStepGentlerDetail =>
      'ટૂંકાં સેશન, ઓછી ઊર્જાવાળા દિવસો માટે પસંદ કરેલાં';

  @override
  String get assessStepRoutineTitle => 'તમારી દિનચર્યા ચાલુ રાખો';

  @override
  String get assessStepRoutineReady => 'આજનો તમારો પ્લાન તૈયાર છે';

  @override
  String assessStepRoutineProgress(int done, int total) {
    return 'આજે: $totalમાંથી $done પૂરાં';
  }

  @override
  String get assessIncompleteHeadline => 'આ ચેક હજુ પૂરું થયું નથી';

  @override
  String assessIncompleteBody(int answered, int total) {
    return 'તમે $totalમાંથી $answered પ્રશ્નોના જવાબ આપ્યા છે. અધૂરા જવાબો પરથી અમે પરિણામ બતાવતા નથી, કારણ કે તે ગેરમાર્ગે દોરી શકે છે.';
  }

  @override
  String get assessIncompleteNextLabel => 'તમારા વિકલ્પો';

  @override
  String assessResumeFromQuestion(int number) {
    return 'પ્રશ્ન $numberથી ફરી શરૂ કરો';
  }

  @override
  String assessMinutesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'લગભગ $count મિનિટ બાકી',
      one: 'લગભગ એક મિનિટ બાકી',
    );
    return '$_temp0';
  }

  @override
  String get assessStartAgain => 'ફરી શરૂ કરો';

  @override
  String get assessStartAgainFresh => 'પહેલા પ્રશ્નથી શરૂ કરો';

  @override
  String assessStartAgainClears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'તમારા $count સેવ કરેલા જવાબ દૂર થશે',
      one: 'તમારો એક સેવ કરેલો જવાબ દૂર થશે',
    );
    return '$_temp0';
  }

  @override
  String get assessTypicalHeadline => 'તમારા જવાબો સામાન્ય શ્રેણીમાં છે';

  @override
  String get assessTypicalBody =>
      'આ ચેક કરનારા મોટા ભાગના લોકોની સરખામણીમાં, તમારા જવાબો અત્યારે કોઈ ખાસ ચિંતા તરફ ઇશારો કરતા નથી. જો સ્થિતિ બદલાય, તો તમે ગમે ત્યારે તે ફરી કરી શકો છો.';

  @override
  String get assessNextKeepGoing => 'આમ જ ચાલુ રાખો';

  @override
  String get assessMildHeadline => 'તમારા જવાબો થોડી વધારે શ્રેણીમાં છે';

  @override
  String assessMildBody(String concern, String when) {
    return 'કેટલાક જવાબો સૂચવે છે કે $when દરમિયાન $concernને કારણે ક્યારેક મુશ્કેલી પડી છે. તેના પર નજર રાખવી સારી છે, અને નાના ફેરફારો ઘણી વાર મદદ કરે છે. સ્ક્રીનિંગ તેનું કારણ કહી શકતી નથી.';
  }

  @override
  String get assessNextWhatYouCanDo => 'હવે તમે શું કરી શકો';

  @override
  String get assessElevatedHeadline => 'તમારા જવાબો વધારે શ્રેણીમાં છે';

  @override
  String assessElevatedBody(String concern, String when) {
    return 'ઘણા જવાબો સૂચવે છે કે $when દરમિયાન $concernને કારણે મુશ્કેલી પડી છે. તેના પર ધ્યાન આપવું જરૂરી છે, અને આવું ઘણા લોકો સાથે થાય છે. સ્ક્રીનિંગ તેનું કારણ કહી શકતી નથી.';
  }

  @override
  String get assessReviewHeadline => 'પ્રોફેશનલ પાસે સમીક્ષા કરાવવાની ભલામણ છે';

  @override
  String get assessReviewBody =>
      'તમારા કેટલાક જવાબો સૂચવે છે કે જલદી કોઈ લાયક પ્રોફેશનલ સાથે વાત કરવી મદદરૂપ થશે. આ નિદાન નથી. મદદ કરવા માટે તાલીમ પામેલી વ્યક્તિ સાથે યોગ્ય રીતે વાત કરવા માટેનો આ એક સંકેત છે.';

  @override
  String get assessNextMeantime => 'ત્યાં સુધી';

  @override
  String get assessStepBreathingResetTitle => 'ત્રણ મિનિટનો શ્વાસ રીસેટ';

  @override
  String get assessStepBreathingResetDetail => 'અત્યારે જ માટે';

  @override
  String get assessStepSleepTitle => 'ઊંઘ માટે સહાય';

  @override
  String get assessStepSleepDetail =>
      'શાંત થવા માટે ઑડિયો અને હળવી ઊંઘની દિનચર્યાઓ';

  @override
  String get assessStepStressTitle => 'તણાવ માટે શ્વાસ';

  @override
  String get assessStepStressDetail =>
      'મનને શાંત કરવામાં મદદ કરતા ટૂંકા અભ્યાસ';

  @override
  String get assessStepTakeMoodCheck => 'મૂડ ચેક કરો';

  @override
  String get assessStepTakeSleepCheck => 'ઊંઘ ચેક કરો';

  @override
  String get assessStepTakeStressCheck => 'તણાવ ચેક કરો';

  @override
  String get assessStepTakeLonelinessCheck => 'એકલતા ચેક કરો';

  @override
  String assessStepTakeCheckWhy(String area) {
    return 'સૂચવ્યું કારણ કે $area અલગ તરી આવ્યું';
  }

  @override
  String get assessAreasReviewBody =>
      'એક સાથે ઘણાં ક્ષેત્રો અલગ તરી આવે છે. કોઈ લાયક પ્રોફેશનલ તમને તે સમજવામાં મદદ કરી શકે છે. આ નિદાન નથી. મદદ કરવા માટે તાલીમ પામેલી વ્યક્તિ સાથે યોગ્ય રીતે વાત કરવા માટેનો આ એક સંકેત છે.';

  @override
  String get assessAreasTypicalBody =>
      'મૂડ, ઊંઘ, તણાવ અને જોડાણ, આ બધામાં તમારા જવાબો અત્યારે કોઈ ખાસ ચિંતા તરફ ઇશારો કરતા નથી. જો સ્થિતિ બદલાય, તો તમે ગમે ત્યારે તે ફરી કરી શકો છો.';

  @override
  String get assessAreasOneHeadline =>
      'મોટા ભાગનાં ક્ષેત્રો સામાન્ય શ્રેણીમાં છે';

  @override
  String assessAreasOneBody(String area) {
    return '$area એવું ક્ષેત્ર છે જેના પર થોડું ધ્યાન આપવા જેવું છે. સ્ક્રીનિંગ તેનું કારણ કહી શકતી નથી, અને આવી બાબતો ઘણી વાર બદલાય છે.';
  }

  @override
  String get assessAreasSomeHeadline =>
      'કેટલાંક ક્ષેત્રોને થોડું ધ્યાન આપવાની જરૂર છે';

  @override
  String assessAreasSomeBody(String areas) {
    return '$areas અલગ તરી આવે છે. આ સામાન્ય છે, અને એકમાં નાના ફેરફારો ઘણી વાર બીજાંને પણ મદદ કરે છે. સ્ક્રીનિંગ તેનું કારણ કહી શકતી નથી.';
  }

  @override
  String assessListTwo(String first, String last) {
    return '$first અને $last';
  }

  @override
  String get assessListSeparator => ', ';

  @override
  String get assessBadgeCompleted => 'પૂર્ણ';

  @override
  String get assessBadgeIncomplete => 'અધૂરું';

  @override
  String get assessBadgeReview => 'સમીક્ષા સૂચવેલ';

  @override
  String get assessErrorOffline =>
      'તમે ઑફલાઇન છો અથવા સર્વર સુધી પહોંચી શકાતું નથી.';

  @override
  String get assessErrorNoSession => 'આ ચેક હવે ચાલુ નથી.';

  @override
  String get assessToday => 'આજે';

  @override
  String get assessYesterday => 'ગઈ કાલે';

  @override
  String assessDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count દિવસ પહેલાં',
      one: '1 દિવસ પહેલાં',
    );
    return '$_temp0';
  }

  @override
  String assessWeeksAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count અઠવાડિયાં પહેલાં',
      one: '1 અઠવાડિયા પહેલાં',
    );
    return '$_temp0';
  }

  @override
  String assessMonthsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count મહિના પહેલાં',
      one: '1 મહિના પહેલાં',
    );
    return '$_temp0';
  }

  @override
  String assessQuestionsMeta(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count પ્રશ્નો',
      one: '1 પ્રશ્ન',
    );
    return '$_temp0 · $minutes મિનિટ';
  }

  @override
  String assessQuestionsAboutMeta(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count પ્રશ્નો',
      one: '1 પ્રશ્ન',
    );
    return '$_temp0 · લગભગ $minutes મિનિટ';
  }

  @override
  String assessQuestionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count પ્રશ્નો',
      one: '1 પ્રશ્ન',
    );
    return '$_temp0';
  }

  @override
  String get assessStatusInProgress => 'ચાલુ છે';

  @override
  String get assessStatusNotStarted => 'શરૂ નથી કર્યું';

  @override
  String get assessNotDiagnosisShort => 'સ્ક્રીનિંગનું પરિણામ, નિદાન નહીં.';

  @override
  String get assessOfflineTitle => 'તમે ઑફલાઇન છો';

  @override
  String get assessOfflineBody =>
      'તમારા જવાબો આ ડિવાઇસ પર સેવ છે અને તમે ફરી ઑનલાઇન થશો ત્યારે સિંક થશે.';

  @override
  String get assessRetry => 'ફરી પ્રયાસ કરો';

  @override
  String assessAnsweredOf(int done, int total) {
    return '$totalમાંથી $doneના જવાબ આપ્યા';
  }

  @override
  String assessAnsweredOfSaved(int done, int total) {
    return '$totalમાંથી $doneના જવાબ આપ્યા · તમારા જવાબો 7 દિવસ સુધી સેવ રહે છે';
  }

  @override
  String get assessResume => 'ચાલુ રાખો';

  @override
  String assessResumeCheck(String check) {
    return '$check ચાલુ રાખો';
  }

  @override
  String assessSuggestedSemantic(String check, String reason) {
    return 'સૂચવેલ: $check. $reason';
  }

  @override
  String get assessSuggestedNext => 'હવે પછી સૂચવેલ';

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
      'ધ્યાન-ક્ષમતા, આઘાત-સંબંધિત અને અન્ય કેન્દ્રિત સ્ક્રીનિંગ પ્રોફેશનલ સાથેની પહેલી વાતચીત પછી ખુલે છે.';

  @override
  String assessDomainNotEnoughSemantic(String area) {
    return '$area: કહી શકાય એટલા જવાબો નથી';
  }

  @override
  String assessDomainBandSemantic(String area, String band) {
    return '$area: $band';
  }

  @override
  String get assessDomainNotEnough => 'પૂરતા જવાબો નથી';

  @override
  String get assessScreeningResultEyebrow => 'સ્ક્રીનિંગ પરિણામ';

  @override
  String get assessReviewCardTitle => 'જલદી કોઈ પ્રોફેશનલ સાથે વાત કરો';

  @override
  String get assessReviewCardBody =>
      'બુકિંગ કરતી વખતે તમે આ પરિણામ શેર કરી શકો છો, જેથી તમારે શરૂઆતથી બધું સમજાવવું ન પડે.';

  @override
  String get assessFindProfessional => 'પ્રોફેશનલ શોધો';

  @override
  String assessReviewCardCrisis(String crisisLine) {
    return 'જો તમે અત્યારે સુરક્ષિત ન અનુભવતા હો, તો સ્થાનિક કટોકટી સેવાઓ (112) અથવા $crisisLineનો સંપર્ક કરો.';
  }

  @override
  String get assessGetHelpNow => 'હમણાં મદદ મેળવો';

  @override
  String get assessRemindToast =>
      'અમે તમને બે અઠવાડિયાં પછી એક વાર યાદ અપાવીશું';

  @override
  String get assessStartAgainTitle => 'ફરી શરૂ કરવું છે?';

  @override
  String assessStartAgainBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'તમારા $count સેવ કરેલા જવાબ દૂર થશે. આ પાછું લાવી શકાશે નહીં.',
      one: 'તમારો એક સેવ કરેલો જવાબ દૂર થશે. આ પાછું લાવી શકાશે નહીં.',
    );
    return '$_temp0';
  }

  @override
  String get assessKeepMyAnswers => 'મારા જવાબો રાખો';

  @override
  String assessSharedWith(String name) {
    return '$name સાથે શેર કર્યું';
  }

  @override
  String get assessSharedBody =>
      'તેઓ આ પરિણામ, તેની તારીખ અને વર્ઝન જુએ છે. તમારા મૂળ જવાબો નહીં.';

  @override
  String get assessStop => 'બંધ કરો';

  @override
  String get assessStopSharing => 'શેર કરવાનું બંધ કરો';

  @override
  String get assessSharingStopped => 'શેર કરવાનું બંધ થયું';

  @override
  String get assessHowWorkedOut => 'આ કેવી રીતે ગણાય છે';

  @override
  String get assessHowWorkedOutBody =>
      'દરેક જવાબનું એક નિશ્ચિત મૂલ્ય હોય છે. અમે ચકાસાયેલા સ્કોરિંગ નિયમોથી તેનો સરવાળો કરીએ છીએ, ક્યારેય AIથી નહીં, અને કુલને ત્રણમાંથી એક શ્રેણીમાં મૂકીએ છીએ. સરખા જવાબો હંમેશાં સરખું પરિણામ આપે છે.';

  @override
  String get assessHowCheck => 'ચેક';

  @override
  String assessHowCheckValue(String check, String code) {
    return '$check ($code)';
  }

  @override
  String get assessHowInstrumentVersion => 'પ્રશ્નાવલિનું વર્ઝન';

  @override
  String get assessHowScoringVersion => 'સ્કોરિંગ વર્ઝન';

  @override
  String get assessHowWordingVersion => 'શબ્દરચનાનું વર્ઝન';

  @override
  String get assessHowYourTotal => 'તમારો કુલ સ્કોર';

  @override
  String assessHowTotalValue(int score, int min, int max) {
    return '$score (શક્ય $minથી $max)';
  }

  @override
  String get assessHowYourScore => 'તમારો સ્કોર';

  @override
  String assessHowAverageValue(String score, String min, String max) {
    return 'સરેરાશ $score (શક્ય $min થી $max)';
  }

  @override
  String assessHowPercentValue(String percent, int score, int max) {
    return '$percent% (કુલ $score, $max માંથી)';
  }

  @override
  String assessHowCountValue(int score, int max) {
    return '$max માંથી $score તપાસ પ્રશ્નો મળ્યા';
  }

  @override
  String get assessHowSource => 'સ્રોત';

  @override
  String get assessHowSkipped => 'છોડી દીધેલા';

  @override
  String get assessHowCompleted => 'પૂર્ણ થયું';

  @override
  String get assessHowWorkedOutNote =>
      'ફક્ત કુલ સ્કોરનો ઉપયોગ ક્યારેય નિદાન કરવા કે સારવાર નક્કી કરવા માટે થતો નથી. તે ફક્ત લાયક પ્રોફેશનલ જ યોગ્ય વાતચીત કરીને કરી શકે છે.';

  @override
  String get assessShareTitle => 'શેર કરો અથવા ડાઉનલોડ કરો';

  @override
  String assessShareWith(String name) {
    return '$name સાથે શેર કરો';
  }

  @override
  String get assessYourProfessional => 'તમારા પ્રોફેશનલ';

  @override
  String get assessShareBeforeConsultation => 'તમારા આગામી કન્સલ્ટેશન પહેલાં';

  @override
  String assessShareAgreeSemantic(String name) {
    return 'હું આ પરિણામ, તેની તારીખ અને વર્ઝન $name સાથે શેર કરવા સંમત છું';
  }

  @override
  String assessShareAgree(String name) {
    return 'હું આ પરિણામ, તેની તારીખ અને વર્ઝન $name સાથે શેર કરવા સંમત છું. હું ગમે ત્યારે શેર કરવાનું બંધ કરી શકું છું.';
  }

  @override
  String get assessShareResult => 'પરિણામ શેર કરો';

  @override
  String assessShareAlready(String name) {
    return 'આ પરિણામ $name સાથે શેર થયેલું છે.';
  }

  @override
  String get assessDownloadSummary => 'સારાંશ ડાઉનલોડ કરો (PDF)';

  @override
  String get assessSummarySaved => 'સારાંશ તમારા ડાઉનલોડ્સમાં સેવ થયો';

  @override
  String get assessShareNote =>
      'તમારા મૂળ જવાબો ક્યારેય શેર થતા નથી. સારાંશમાં ચેક, તારીખ, વર્ઝન અને શ્રેણી હોય છે, સાથે સ્ક્રીનિંગ વિશેની નોંધ.';

  @override
  String get assessWhyTitle => 'અમે આ કેમ પૂછીએ છીએ';

  @override
  String assessWhyTopic(String topic) {
    return 'આ પ્રશ્ન $topic વિશે છે.';
  }

  @override
  String get assessWhyPrivacy =>
      'તમે શેર કરવાનું પસંદ ન કરો ત્યાં સુધી તમારા જવાબો ફક્ત તમારા માટે ખાનગી છે. તમે ગમે ત્યારે થોભી શકો છો.';

  @override
  String get assessGotIt => 'સમજાયું';

  @override
  String get assessLockedTitle => 'આ હજુ તમારા માટે ઉપલબ્ધ નથી';

  @override
  String get assessLockedBody =>
      'કેન્દ્રિત સ્ક્રીનિંગ પ્રોફેશનલ સાથેની પહેલી વાતચીત પછી ખુલે છે, જેથી કોઈ તમારી સાથે પરિણામ સમજી શકે.';

  @override
  String get assessBackToAssessments => 'મૂલ્યાંકનો પર પાછા જાઓ';

  @override
  String get assessNotFoundTitle => 'અમને આ ચેક મળ્યું નહીં';

  @override
  String get assessNotFoundBody =>
      'કદાચ તેનું નામ બદલાયું હોય અથવા તે બંધ કરાયું હોય. તમારા સેવ કરેલા જવાબો અને પરિણામો સુરક્ષિત છે.';

  @override
  String get assessFirstResult => 'આ ચેક માટે તમારું પહેલું પરિણામ.';

  @override
  String assessLastTime(String date, String band) {
    return 'છેલ્લી વાર, $date: $band.';
  }

  @override
  String get assessHistoryLink => 'ઇતિહાસ';

  @override
  String get assessConsentScreening =>
      'હું સમજું છું કે આ સ્ક્રીનિંગ છે, નિદાન નહીં';

  @override
  String get assessConsentRequired => 'આગળ વધવા માટે જરૂરી';

  @override
  String get assessConsentProcess =>
      'મારું પરિણામ બતાવવા માટે મારા જવાબો પ્રોસેસ કરો';

  @override
  String assessConsentShare(String name) {
    return 'આ પરિણામ $name સાથે શેર કરો';
  }

  @override
  String get assessConsentShareDetail =>
      'વૈકલ્પિક · તમારા આગામી કન્સલ્ટેશન પહેલાં';

  @override
  String get assessScreeningEyebrow => 'સ્ક્રીનિંગ';

  @override
  String assessAboutMinutes(int minutes) {
    return 'લગભગ $minutes મિનિટ';
  }

  @override
  String get assessSkipAnyQuestion => 'કોઈ પણ પ્રશ્ન છોડી શકો છો';

  @override
  String get assessBoundaryNote =>
      'સ્ક્રીનિંગનું પરિણામ નિદાન નથી. ફક્ત લાયક પ્રોફેશનલ જ નિદાન કરી શકે છે કે સારવારની ભલામણ કરી શકે છે.';

  @override
  String get assessExpectPrivate =>
      'ફક્ત તમારા માટે ખાનગી. તમે પરિણામ શેર કરવાનું પસંદ ન કરો ત્યાં સુધી કોઈ તમારા જવાબો જોતું નથી.';

  @override
  String get assessExpectPause =>
      'ગમે ત્યારે થોભો. જવાબો 7 દિવસ સુધી, કોઈ પણ ડિવાઇસ પર સેવ રહે છે.';

  @override
  String get assessExpectOnScreen =>
      'તમારું પરિણામ સ્ક્રીન પર દેખાય છે, ક્યારેય નોટિફિકેશનમાં નહીં.';

  @override
  String get assessBeforeYouStart => 'શરૂ કરતાં પહેલાં';

  @override
  String assessConsentSemantic(String title, String detail) {
    return '$title. $detail';
  }

  @override
  String assessSourceLicensed(String code) {
    return 'પ્રશ્નો $codeમાંથી લીધેલા છે, લાઇસન્સ હેઠળ વપરાય છે અને અમારી ક્લિનિકલ ટીમે તેની સમીક્ષા કરી છે.';
  }

  @override
  String get assessSourceOwn =>
      'પ્રશ્નો Mettafyની ક્લિનિકલ ટીમે સરળ ભાષામાં લખ્યા છે.';

  @override
  String get assessStartCheck => 'ચેક શરૂ કરો';

  @override
  String get assessTickToContinue =>
      'આગળ વધવા માટે પહેલાં બે બૉક્સ પર ટિક કરો.';

  @override
  String get assessHistoryNote =>
      'પરિણામોની સરખામણી ફક્ત એ જ ચેકનાં તમારાં પોતાનાં અગાઉનાં પરિણામો સાથે થાય છે. તમે તેમાંથી કોઈ પણ ડિલીટ કરી શકો છો.';

  @override
  String assessRecordMeta(String date, String code, String version) {
    return '$date · $code · વર્ઝન $version';
  }

  @override
  String get assessDeleteTitle => 'આ પરિણામ ડિલીટ કરવું છે?';

  @override
  String assessDeleteBody(String check, String date) {
    return '$dateનું તમારું $check તમારા ઇતિહાસમાંથી અને તમે શેર કરેલી દરેક જગ્યાએથી દૂર થશે. આ પાછું લાવી શકાશે નહીં.';
  }

  @override
  String get assessKeepIt => 'રહેવા દો';

  @override
  String get assessDelete => 'ડિલીટ કરો';

  @override
  String get assessResultDeleted => 'પરિણામ ડિલીટ થયું';

  @override
  String get assessFilterAll => 'બધાં';

  @override
  String assessHistoryRowSemantic(String check, String date, String badge) {
    return '$check, $date, $badge. ડિલીટ કરવા માટે લાંબું દબાવો.';
  }

  @override
  String assessDeleteRecordLabel(String check, String date) {
    return '$dateનું $check ડિલીટ કરો';
  }

  @override
  String get assessNoResultsTitle => 'હજુ કોઈ પરિણામ નથી';

  @override
  String get assessNoResultsBody =>
      'તમારા પહેલા ચેક પછી પરિણામો અહીં દેખાશે, જેથી તમે જોઈ શકો કે સમય સાથે બધું કેવી રીતે બદલાય છે.';

  @override
  String get assessTakeWellbeingCheck => 'સુખાકારી ચેક કરો';

  @override
  String assessNoResultYetBody(String check) {
    return 'તમારા પહેલા $check પછી તમારું પરિણામ અહીં દેખાશે, જેથી તમે જોઈ શકો કે સમય સાથે બધું કેવી રીતે બદલાય છે.';
  }

  @override
  String assessTakeCheck(String check) {
    return '$check કરો';
  }

  @override
  String get assessNewerInProgress => 'એક નવું ચેક ચાલુ છે';

  @override
  String assessQuestionOf(int number, int total) {
    return 'પ્રશ્ન $number / $total';
  }

  @override
  String get assessPause => 'થોભો';

  @override
  String assessQuestionAbout(String topic) {
    return 'વિષય: $topic';
  }

  @override
  String get assessAnswerGroup => 'જવાબ';

  @override
  String get assessSkipQuestion => 'આ પ્રશ્ન છોડો';

  @override
  String get assessWhyAsked => 'મને આ કેમ પૂછવામાં આવે છે?';

  @override
  String get assessPreviousQuestion => 'પાછલો પ્રશ્ન';

  @override
  String get assessPauseTitle => 'અહીં થોભવું છે?';

  @override
  String get assessPauseNothingSaved =>
      'હજુ કંઈ સેવ થયું નથી. તમે ગમે ત્યારે શરૂ કરી શકો છો.';

  @override
  String assessPauseSaved(int count, int question) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'તમારા $count જવાબ 7 દિવસ સુધી સેવ છે. તમે કોઈ પણ ડિવાઇસ પર પ્રશ્ન $questionથી આગળ વધી શકો છો.',
      one:
          'તમારો એક જવાબ 7 દિવસ સુધી સેવ છે. તમે કોઈ પણ ડિવાઇસ પર પ્રશ્ન $questionથી આગળ વધી શકો છો.',
    );
    return '$_temp0';
  }

  @override
  String get assessKeepGoing => 'ચાલુ રાખો';

  @override
  String get assessLeave => 'બહાર નીકળો';

  @override
  String get assessSaveAndExit => 'સેવ કરીને બહાર નીકળો';

  @override
  String get assessDiscardAnswers => 'મારા જવાબો રદ કરો';

  @override
  String get assessExpiredTitle => 'ગોપનીયતા જાળવવા માટે સાઇન આઉટ કર્યું';

  @override
  String assessExpiredBody(int count, int question) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'તમે થોડા સમય માટે દૂર હતા. તમારા $count જવાબ સેવ છે, અને તમે સીધા પ્રશ્ન $question પર પાછા આવશો.',
      one:
          'તમે થોડા સમય માટે દૂર હતા. તમારો એક જવાબ સેવ છે, અને તમે સીધા પ્રશ્ન $question પર પાછા આવશો.',
    );
    return '$_temp0';
  }

  @override
  String get assessLogInAgain => 'ફરી લૉગ ઇન કરો';

  @override
  String get assessNotNow => 'હમણાં નહીં';

  @override
  String get assessSafetyTitle => 'અમને જણાવવા બદલ આભાર';

  @override
  String get assessSafetyBody =>
      'તમારો એક જવાબ કહે છે કે તમને અહીં ન હોવાના, અથવા પોતાને નુકસાન પહોંચાડવાના વિચારો આવ્યા છે. આ ઘણો મોટો ભાર છે, અને તમારે તે એકલા ઉપાડવાની જરૂર નથી. કોઈ સાથે વાત કરવાથી મદદ મળી શકે છે, અત્યારે જ.';

  @override
  String get assessSafetyTalkNow => 'અત્યારે કોઈ સાથે વાત કરો';

  @override
  String assessSafetyTalkNowDetail(String crisisLine) {
    return 'મફત અને ગોપનીય · $crisisLine';
  }

  @override
  String get assessSafetyBookPro => 'પ્રોફેશનલ સાથે બુકિંગ કરો';

  @override
  String get assessSafetyDanger =>
      'જો તમે તાત્કાલિક જોખમમાં હો, તો સ્થાનિક કટોકટી સેવાઓ (112)નો સંપર્ક કરો.';

  @override
  String get assessSafetyPrivacy =>
      'તમારો જવાબ આ ચેક સાથે જ રહે છે જેથી તમારું પરિણામ યોગ્ય આગળનું પગલું સૂચવી શકે. તમે પસંદ ન કરો ત્યાં સુધી તે શેર થતો નથી.';

  @override
  String get assessSafetyGetSupport => 'અત્યારે સહાય મેળવો';

  @override
  String get assessSafetyContinue => 'ચેક ચાલુ રાખો';

  @override
  String get assessProcessingLabel => 'તમારું પરિણામ તૈયાર થઈ રહ્યું છે';

  @override
  String get assessProcessingOfflineTitle => 'તમારા જવાબો સેવ છે';

  @override
  String get assessProcessingTitle => 'તમારા જવાબો જોઈ રહ્યા છીએ';

  @override
  String get assessProcessingOfflineBody =>
      'તમે ઑફલાઇન છો. તમે ફરી ઑનલાઇન થશો કે તરત અમે તમારું પરિણામ તૈયાર કરીશું. તે અહીં દેખાશે, ક્યારેય નોટિફિકેશનમાં નહીં.';

  @override
  String get assessProcessingBody =>
      'થોડી સેકન્ડ. તમારું પરિણામ અહીં દેખાશે, ક્યારેય નોટિફિકેશનમાં નહીં.';

  @override
  String get assessTryAgain => 'ફરી પ્રયાસ કરો';

  @override
  String get assessShowResult => 'પરિણામ બતાવો';

  @override
  String get assessPreviewTitle => 'મૂલ્યાંકનની સ્થિતિઓનું પ્રીવ્યૂ';

  @override
  String get assessPreviewTypical => 'પરિણામ · સામાન્ય શ્રેણી';

  @override
  String get assessPreviewMild => 'પરિણામ · થોડું વધારે';

  @override
  String get assessPreviewElevated => 'પરિણામ · વધારે';

  @override
  String get assessPreviewIncomplete => 'પરિણામ · અધૂરું';

  @override
  String get assessPreviewReview => 'પરિણામ · પ્રોફેશનલ સમીક્ષા';

  @override
  String get assessPreviewSafety => 'પ્રશ્ન · સુરક્ષા પ્રતિભાવ';

  @override
  String get assessPreviewSafetyDetail => 'સહાયક વચગાળાની સ્ક્રીન';

  @override
  String get assessPreviewExpired => 'પ્રશ્ન · સેશન સમાપ્ત';

  @override
  String get assessPreviewProcessing => 'પ્રોસેસ થઈ રહ્યું છે';

  @override
  String get assessPreviewLocked => 'કેન્દ્રિત સ્ક્રીનિંગ · લૉક';

  @override
  String get assessPreviewLockedDetail => 'પરવાનગી નથી';

  @override
  String get assessCentreIntro =>
      'ટૂંકી સ્ક્રીનિંગ જે બતાવે છે કે આજે તમે ક્યાં છો. તે ક્યારેય નિદાન નથી.';

  @override
  String get assessByArea => 'ક્ષેત્ર મુજબ';

  @override
  String get assessTitle => 'મૂલ્યાંકન';

  @override
  String get assessHistoryTitle => 'મૂલ્યાંકનનો ઇતિહાસ';

  @override
  String assessSavedToast(int question) {
    return 'સેવ થયું. ગમે ત્યારે પ્રશ્ન $questionથી આગળ વધો.';
  }

  @override
  String get assessLeaveTitle => 'સેવ કર્યા વગર બહાર નીકળવું છે?';

  @override
  String get assessLeaveBody =>
      'આ ચેકના તમારા જવાબો દૂર થશે. આ પાછું લાવી શકાશે નહીં.';

  @override
  String get assessDiscardAndLeave => 'રદ કરીને બહાર નીકળો';

  @override
  String assessSignedInToast(int question) {
    return 'સાઇન ઇન થયું. તમે પ્રશ્ન $question પર પાછા આવ્યા છો.';
  }

  @override
  String get assessSeeMyResult => 'મારું પરિણામ જુઓ';

  @override
  String get assessNext => 'આગળ';

  @override
  String get assessByAreaHeader => 'ક્ષેત્ર મુજબ';

  @override
  String get assessAssessments => 'મૂલ્યાંકનો';

  @override
  String get assessLatestResults => 'તાજેતરનાં પરિણામો';

  @override
  String get assessSeeAll => 'બધું જુઓ';

  @override
  String assessLatestRowSemantic(String check, String date, String badge) {
    return '$check, $date, $badge';
  }

  @override
  String get assessBoundaryTitle => 'સ્ક્રીનિંગ, નિદાન નહીં';

  @override
  String get assessBoundaryScoring =>
      'પરિણામો નિશ્ચિત, ચકાસાયેલા સ્કોરિંગ નિયમોથી ગણાય છે, ક્યારેય AIથી નહીં, અને તેની સરખામણી ફક્ત તમારાં પોતાનાં અગાઉનાં પરિણામો સાથે થાય છે.';

  @override
  String get assessFocusedScreenings => 'કેન્દ્રિત સ્ક્રીનિંગ';

  @override
  String get assessAfterFirstConversation => 'પહેલી વાતચીત પછી';

  @override
  String get assessTakeItAgain => 'ફરી કરો';

  @override
  String get assessHistoryVersionsNote =>
      'સ્ક્રીનિંગનું પરિણામ, નિદાન નહીં. વર્ઝન બતાવે છે કે કઈ માન્ય શબ્દરચના અને સ્કોરિંગ વપરાયાં હતાં.';

  @override
  String get assessResultCrumb => 'પરિણામ';

  @override
  String assessResultEyebrow(String date) {
    return 'સ્ક્રીનિંગ પરિણામ · $date';
  }

  @override
  String get assessResultFooter =>
      'Mettafy સુખાકારીમાં મદદ કરે છે. તે નિદાન કરતું નથી.';

  @override
  String get assessMeansTitle => 'તેનો અર્થ શું છે';

  @override
  String get assessMeans1 =>
      'આ ચેક કરનારા મોટા ભાગના લોકોની સરખામણીમાં તમારા જવાબો ક્યાં છે.';

  @override
  String assessMeans2(String when) {
    return '$when દરમિયાન બધું કેવું રહ્યું છે.';
  }

  @override
  String get assessMeans3 => 'શું મદદ કરી શકે તે પસંદ કરવા માટે એક શરૂઆત.';

  @override
  String get assessNotMeansTitle => 'તેનો અર્થ શું નથી';

  @override
  String get assessNotMeans1 =>
      'તે નિદાન નથી. ફક્ત લાયક પ્રોફેશનલ જ નિદાન કરી શકે છે.';

  @override
  String get assessNotMeans2 => 'તમે આવું કેમ અનુભવો છો તે તે કહી શકતું નથી.';

  @override
  String get assessNotMeans3 =>
      'તે કાયમી નથી. પરિણામો ઘણી વાર બદલાય છે, અને તમે તે ફરી કરી શકો છો.';

  @override
  String get assessShareCardBody =>
      'જેથી તમારે શરૂઆતથી બધું સમજાવવું ન પડે. ફક્ત તમારી સંમતિથી, અને તમે ગમે ત્યારે બંધ કરી શકો છો.';

  @override
  String assessChangeBetter(String date) {
    return '$date કરતાં સારું: આ ફેરફાર મહત્ત્વ ધરાવે તેટલો મોટો છે.';
  }

  @override
  String assessChangeWorse(String date) {
    return '$date કરતાં મુશ્કેલ: આ ફેરફાર મહત્ત્વ ધરાવે તેટલો મોટો છે.';
  }

  @override
  String assessChangeSame(String date) {
    return '$date જેવું જ. નાના ઉતાર-ચઢાવ સામાન્ય છે.';
  }

  @override
  String assessRecheckOn(String date) {
    return 'ફરી તપાસ કરવાનો સારો સમય: $date.';
  }

  @override
  String get assessSuggestStart =>
      'સૂચવ્યું કારણ કે ક્યાંથી શરૂ કરવું તે જોવાનો આ સૌથી ઝડપી રસ્તો છે.';

  @override
  String assessSuggestAreaStoodOut(String area, String date) {
    return 'સૂચવ્યું કારણ કે $date ની તમારી સુખાકારી તપાસમાં $area ધ્યાનમાં આવ્યું.';
  }

  @override
  String assessSuggestRecheck(String date) {
    return 'સૂચવ્યું કારણ કે $date ની તપાસ પછી બાબતો કેવી બદલાઈ છે તે જોવાનો સમય થયો છે.';
  }

  @override
  String get assessInsDailyLifeTopic =>
      'આ સમસ્યાઓએ કામ, ઘરનું જીવન કે બીજા સાથે મેળ રાખવાનું કેટલું મુશ્કેલ બનાવ્યું છે';

  @override
  String get assessHowDailyLife => 'રોજિંદા જીવન પર અસર';

  @override
  String get assessTrendTitle => 'સમય સાથે તમારાં પરિણામો';

  @override
  String get assessTrendHigherBetter => 'વધારે હોય તો સારું.';

  @override
  String get assessTrendHigherHarder => 'વધારે એટલે સમય મુશ્કેલ રહ્યો છે.';

  @override
  String assessTrendSemantic(int count, String from, String to, String value) {
    return '$from થી $to સુધી $count પરિણામો. તાજેતરનું: $value.';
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
  String get billPayOnWeb => 'હાલ પૂરતું વેબ પર ચુકવણી કરો.';

  @override
  String get billCheckoutLoadFailed =>
      'Razorpay નું ચેકઆઉટ લોડ થઈ શક્યું નહીં. તમારું કનેક્શન તપાસો અને ફરી પ્રયાસ કરો.';

  @override
  String get billCrisisAlwaysFree => 'કટોકટીમાં મદદ હંમેશા મફત છે.';

  @override
  String get billFewerThan20 => '20 કરતાં ઓછા';

  @override
  String get billDemoPaymentLabel => 'ડેમો ચુકવણી — કોઈ પૈસા કપાતા નથી';

  @override
  String billDemoBody(String amount) {
    return 'ચુકવણી ડેમો મોડમાં છે, તેથી કોઈ ચાર્જ લાગતો નથી. $amount ની આ ચુકવણી કેવી રીતે પૂરી થવી જોઈએ તે પસંદ કરો.';
  }

  @override
  String billDemoBodyFor(String amount, String description) {
    return 'ચુકવણી ડેમો મોડમાં છે, તેથી કોઈ ચાર્જ લાગતો નથી. $description માટે $amount ની આ ચુકવણી કેવી રીતે પૂરી થવી જોઈએ તે પસંદ કરો.';
  }

  @override
  String get billDemoSucceeds => 'ચુકવણી સફળ થાય';

  @override
  String get billDemoPending => 'ચુકવણીની પુષ્ટિ હજી બાકી છે';

  @override
  String get billDemoFails => 'ચુકવણી નિષ્ફળ જાય';

  @override
  String get billWelcomePro => 'Mettafy Pro માં તમારું સ્વાગત છે. આભાર.';

  @override
  String get billPendingTitle => 'ચુકવણીની પુષ્ટિ થઈ રહી છે';

  @override
  String get billPendingBody =>
      'આમાં એક મિનિટ સુધી લાગી શકે. ચુકવણીની પુષ્ટિ થતાં જ તમારો પ્લાન શરૂ થઈ જશે. જો તમારા એકાઉન્ટમાંથી પૈસા કપાઈ ગયા હોય અને એક કલાકમાં કંઈ ન બદલાય, તો તે આપમેળે પાછા મળી જશે.';

  @override
  String get billLater => 'પછી';

  @override
  String get billCheckAgain => 'ફરી તપાસો';

  @override
  String get billPaymentFailed =>
      'ચુકવણી થઈ શકી નહીં. તમારી પાસેથી કોઈ ચાર્જ લેવાયો નથી.';

  @override
  String get billProBadge => 'Pro';

  @override
  String get billUpgradeTitle =>
      'લાંબા ગાળાની આંતરદૃષ્ટિ Mettafy Pro સાથે મળે છે';

  @override
  String get billUpgradeBody =>
      '3 મહિનાનો વ્યૂ અને ત્રિમાસિક રિપોર્ટ Mettafy Pro સાથે મળે છે. અઠવાડિયું અને મહિનો મફત જ રહેશે.';

  @override
  String get billUpgradeBack => 'છેલ્લો મહિનો બતાવો';

  @override
  String get billSeeMettafyPro => 'Mettafy Pro જુઓ';

  @override
  String billSaveWithPro(String amount) {
    return 'Pro સાથે $amount બચાવો';
  }

  @override
  String billPlanCardPro(int pct) {
    return 'દરેક કન્સલ્ટેશન પર $pct% છૂટ';
  }

  @override
  String billPlanCardProUntil(int pct, String date) {
    return 'દરેક કન્સલ્ટેશન પર $pct% છૂટ · $date સુધી ચૂકવેલ';
  }

  @override
  String get billGetMettafyPro => 'Mettafy Pro મેળવો';

  @override
  String billPlanCardFree(int pct) {
    return 'કન્સલ્ટેશન પર $pct% છૂટ અને 3 મહિનાની આંતરદૃષ્ટિ';
  }

  @override
  String billPlanCardFreeFrom(int pct, String price) {
    return 'કન્સલ્ટેશન પર $pct% છૂટ અને 3 મહિનાની આંતરદૃષ્ટિ · $price/મહિનાથી';
  }

  @override
  String billConsultNote(int pct) {
    return 'Pro સભ્યો દરેક કન્સલ્ટેશન પર $pct% બચાવે છે.';
  }

  @override
  String get billSeePro => 'Pro જુઓ';

  @override
  String billSavingsNote(String amount) {
    return 'Pro સાથે તમે આ વર્ષે તમારા કન્સલ્ટેશન પર $amount બચાવ્યા હોત.';
  }

  @override
  String get billOfferOptedOut =>
      'અમે હવે ઑફર ફરી નહીં બતાવીએ. Pro હંમેશા સેટિંગ્સ → સબ્સ્ક્રિપ્શનમાં છે.';

  @override
  String billOfferTitle(int pct) {
    return 'દરેક કન્સલ્ટેશન પર $pct% બચાવો';
  }

  @override
  String billOfferBody(int pct) {
    return 'Mettafy Pro દરેક બુકિંગ પર $pct% છૂટ આપે છે અને 3 મહિનાની આંતરદૃષ્ટિ ખોલે છે. તમારા પ્રોફેશનલને તો પૂરી ફી જ મળે છે.';
  }

  @override
  String get billMonthly => 'માસિક';

  @override
  String get billAnnual => 'વાર્ષિક';

  @override
  String billPriceMonth(String price) {
    return '$price પ્રતિ મહિનો';
  }

  @override
  String billPriceYear(String price) {
    return '$price પ્રતિ વર્ષ';
  }

  @override
  String billPriceYearMonthly(String price, String monthly) {
    return '$price પ્રતિ વર્ષ · $monthly/મહિનો';
  }

  @override
  String billSavePercent(int pct) {
    return '$pct% બચાવો';
  }

  @override
  String get billGetPro => 'Pro મેળવો';

  @override
  String get billNotNow => 'હમણાં નહીં';

  @override
  String get billDontShowOffers => 'ઑફર ન બતાવો';

  @override
  String get billCrisisFreeAnyPlan =>
      'કોઈ પણ પ્લાનમાં કટોકટીમાં મદદ હંમેશા મફત છે.';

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
  String get capQuestionToday => 'આજનો દિવસ તમારા માટે કેવો રહ્યો?';

  @override
  String get capQuestionLookingForward =>
      'એવી કઈ એક વાત છે જેની તમે રાહ જોઈ રહ્યા છો?';

  @override
  String get capVoiceCheckInTitle => 'વૉઇસ ચેક-ઇન';

  @override
  String get capVideoConfirmTitle => 'વીડિયો પણ રેકોર્ડ કરવો છે?';

  @override
  String get capVideoConfirmBody =>
      'વીડિયો ફક્ત આ સેશન માટે વપરાય છે અને લાગણીઓ માટે ક્યારેય વિશ્લેષણ થતું નથી. પ્રોસેસ થયા પછી તે ડિલીટ થઈ જાય છે, સિવાય કે તમે રેકોર્ડિંગ રાખવાનું પસંદ કર્યું હોય. તમે ગમે ત્યારે કૅમેરા બંધ કરી શકો છો.';

  @override
  String get capVideoConfirmTurnOn => 'વીડિયો ચાલુ કરો';

  @override
  String get capNotNow => 'હમણાં નહીં';

  @override
  String get capMicrophone => 'માઇક્રોફોન';

  @override
  String get capMicrophoneHint => 'થોડા શબ્દો બોલો';

  @override
  String get capMicGood => 'અમને તમારો અવાજ સંભળાય છે';

  @override
  String get capMicCheck => 'અવાજ બહુ ધીમો છે';

  @override
  String get capCamera => 'કૅમેરા';

  @override
  String get capCameraHint => 'આ ચેક-ઇન માટે વૈકલ્પિક';

  @override
  String get capCameraGood => 'કામ કરે છે';

  @override
  String get capCameraCheck => 'મળ્યો નથી';

  @override
  String get capQualityChecks => 'ગુણવત્તા તપાસ';

  @override
  String get capCheckAgain => 'ફરી તપાસો';

  @override
  String get capQualityNote =>
      'શાંત રૂમ અને સ્થિર પ્રકાશ મદદરૂપ થાય છે. આ તપાસ દરમિયાન કંઈ રેકોર્ડ થતું નથી, અને આમાંનું કંઈ પણ તમને આગળ વધતાં રોકશે નહીં.';

  @override
  String get capStartWithVoice => 'અવાજથી શરૂ કરો';

  @override
  String get capUseVideo => 'વીડિયો પણ વાપરો';

  @override
  String get capStepDeviceCheck => 'ડિવાઇસ તપાસ';

  @override
  String get capDeviceCheckTitle => 'ચાલો તમારો માઇક્રોફોન અને કૅમેરા તપાસીએ';

  @override
  String get capDiscardTitle => 'બંધ કરીને કાઢી નાખવું છે?';

  @override
  String get capDiscardBody =>
      'આ ચેક-ઇનમાંથી કંઈ રાખવામાં આવતું નથી. તમે ગમે ત્યારે ફરી પ્રયાસ કરી શકો, અથવા પ્રશ્નાવલિ વાપરી શકો.';

  @override
  String get capDiscardConfirm => 'બંધ કરીને કાઢી નાખો';

  @override
  String get capKeepRecording => 'રેકોર્ડિંગ ચાલુ રાખો';

  @override
  String get capRecordingDiscarded => 'રેકોર્ડિંગ કાઢી નાખ્યું';

  @override
  String get capNoiseHint =>
      'થોડો ઘોંઘાટ છે. ચાલુ રાખો, અથવા કોઈ શાંત જગ્યાએ જાઓ.';

  @override
  String get capFramingHint =>
      'થોડા વચ્ચે આવો જેથી તમારો ચહેરો રૂપરેખાની અંદર રહે.';

  @override
  String get capCameraOff => 'કૅમેરા બંધ કરીને અવાજથી ચાલુ રાખો';

  @override
  String get capStartAgain => 'ફરી શરૂ કરો';

  @override
  String get capFinishRecording => 'રેકોર્ડિંગ પૂરું કરો';

  @override
  String get capFinishQuestion => 'આ પ્રશ્ન પૂરો કરો';

  @override
  String get capResumeRecording => 'રેકોર્ડિંગ ફરી ચાલુ કરો';

  @override
  String get capPauseRecording => 'રેકોર્ડિંગ થોભાવો';

  @override
  String capQuestionOf(int index, int total) {
    return '$total માંથી પ્રશ્ન $index';
  }

  @override
  String get capRecordingTime => 'રેકોર્ડિંગનો સમય';

  @override
  String get capCameraPreviewCaption =>
      'કૅમેરા પ્રિવ્યૂ. તમારો ચહેરો રૂપરેખાની અંદર રાખો';

  @override
  String get capTalkHint => 'લગભગ એક મિનિટ બોલો. કોઈ જવાબ સાચો કે ખોટો નથી.';

  @override
  String get capProcessing => 'પ્રોસેસ થઈ રહ્યું છે';

  @override
  String get capListeningBack => 'ફરી સાંભળી રહ્યા છીએ';

  @override
  String get capProcessingKeep =>
      'લગભગ 20 સેકન્ડ. તમે રેકોર્ડિંગ રાખવાનું પસંદ કર્યું છે, તેથી તે 7 દિવસ રહેશે.';

  @override
  String get capProcessingDelete =>
      'લગભગ 20 સેકન્ડ. આ પૂરું થતાં જ તમારું રેકોર્ડિંગ ડિલીટ થઈ જશે.';

  @override
  String get capSaveFailed => 'અમે આ ચેક-ઇન સેવ કરી શક્યા નહીં';

  @override
  String get capSimulatedNote =>
      'આ વર્ઝનમાં રેકોર્ડિંગ ફક્ત નમૂનારૂપ છે: હજી કોઈ અવાજ કે વીડિયો તમારા ડિવાઇસની બહાર જતો નથી.';

  @override
  String get capBackToAssessments => 'મૂલ્યાંકનો પર પાછા જાઓ';

  @override
  String get capBadgeOptional => 'વૈકલ્પિક';

  @override
  String get capBadgeExperimental => 'પ્રાયોગિક';

  @override
  String get capExplainLooksAtLead => 'તે શું જુએ છે.';

  @override
  String get capExplainLooksAtBody =>
      'તમારા અવાજની ગતિ, વિરામ અને ઊર્જા, જેની સરખામણી ફક્ત તમારાં પોતાનાં અગાઉનાં રેકોર્ડિંગ સાથે થાય છે.';

  @override
  String get capExplainNeverLead => 'તે ક્યારેય શું નથી કરતું.';

  @override
  String get capExplainNeverBody =>
      'તે તમારા ચહેરા પરથી લાગણીઓ વાંચતું નથી, અને ક્યારેય કોઈ સંભાવના કે કોઈ પણ બાબતનું નિદાન આપતું નથી.';

  @override
  String get capExplainRecordingLead => 'રેકોર્ડિંગનું શું થાય છે.';

  @override
  String get capExplainRecordingBody =>
      'પ્રોસેસ થતાં જ તે ડિલીટ થઈ જાય છે, સિવાય કે તમે તેને રાખવાનું પસંદ કરો.';

  @override
  String get capConsentVoice => 'આ ચેક-ઇન માટે મારો અવાજ રેકોર્ડ કરો';

  @override
  String get capConsentVoiceHint => 'આગળ વધવા માટે જરૂરી';

  @override
  String get capConsentVideo => 'વીડિયો પણ રેકોર્ડ કરો';

  @override
  String get capConsentVideoHint =>
      'વૈકલ્પિક. ફક્ત સેશન માટે વપરાય છે, લાગણીઓ માટે ક્યારેય વિશ્લેષણ થતું નથી.';

  @override
  String get capConsentKeep => 'પછીથી રેકોર્ડિંગ રાખો';

  @override
  String get capConsentKeepOn =>
      'ચાલુ: 7 દિવસ રાખવામાં આવે છે, પછી ડિલીટ થાય છે. ગમે ત્યારે વહેલું ડિલીટ કરો.';

  @override
  String get capConsentKeepOff => 'બંધ: પ્રોસેસ થતાં જ ડિલીટ થાય છે';

  @override
  String capConsentShare(String name) {
    return 'સારાંશ $name સાથે શેર કરો';
  }

  @override
  String get capConsentShareGeneric => 'સારાંશ તમારા પ્રોફેશનલ સાથે શેર કરો';

  @override
  String get capConsentShareOn =>
      'ચાલુ: તેઓ સારાંશ જુએ છે, રેકોર્ડિંગ ક્યારેય નહીં';

  @override
  String get capConsentShareOff => 'બંધ: ફક્ત તમે જ જોઈ શકો છો';

  @override
  String capNotSaved(String error) {
    return 'સેવ થયું નથી: $error';
  }

  @override
  String get capPrivacyNote =>
      'રેકોર્ડિંગ એન્ક્રિપ્ટેડ હોય છે, જાહેરાત માટે ક્યારેય વપરાતાં નથી, અને તમે ચાલુ ન કરો ત્યાં સુધી કોઈ પ્રોફેશનલ સાથે ક્યારેય શેર થતાં નથી.';

  @override
  String capStepTitle(int step, int total, String label) {
    return '$total માંથી પગલું $step · $label';
  }

  @override
  String capStepOf(int step, int total) {
    return '$total માંથી પગલું $step';
  }

  @override
  String get capChecking => 'તપાસી રહ્યા છીએ…';

  @override
  String get capCameraPreview => 'કૅમેરા પ્રિવ્યૂ';

  @override
  String capQualitySemantics(String title, String status) {
    return '$title: $status';
  }

  @override
  String get capLight => 'પ્રકાશ';

  @override
  String get capLightGood => 'તમારા ચહેરા પર સ્થિર પ્રકાશ';

  @override
  String get capLightFix =>
      'થોડું ઝાંખું છે. શક્ય હોય તો બારી કે લૅમ્પ તરફ મોં રાખો.';

  @override
  String get capNoise => 'આસપાસનો ઘોંઘાટ';

  @override
  String get capNoiseGood => 'પૂરતું શાંત';

  @override
  String get capNoiseFix =>
      'થોડો ઘોંઘાટ છે. શાંત જગ્યા મદદ કરે, પણ તમે ચાલુ રાખી શકો છો.';

  @override
  String get capFraming => 'ફ્રેમિંગ';

  @override
  String get capFramingGood => 'ચહેરો રૂપરેખાની અંદર છે';

  @override
  String get capFramingFix => 'થોડા વચ્ચે આવો.';

  @override
  String capRecordingClock(String time) {
    return 'રેકોર્ડિંગ · $time';
  }

  @override
  String capPausedClock(String time) {
    return 'થોભાવ્યું · $time';
  }

  @override
  String get capDismiss => 'બંધ કરો';

  @override
  String get capLoadFailed => 'અમે આ ચેક-ઇન લોડ કરી શક્યા નહીં';

  @override
  String get capCheckConnection => 'તમારું કનેક્શન તપાસો અને ફરી પ્રયાસ કરો.';

  @override
  String get capEmptyTitle => 'હજી કોઈ ચેક-ઇન નથી';

  @override
  String get capEmptyBody =>
      'વૉઇસ ચેક-ઇન વૈકલ્પિક છે. જ્યારે તમે કરશો, ત્યારે તેનો સારાંશ અહીં દેખાશે.';

  @override
  String get capEmptyAction => 'ચેક-ઇન શરૂ કરો';

  @override
  String get capNoticedEyebrow => 'અમે શું નોંધ્યું';

  @override
  String capFeatureSemantics(String label, String value, String explain) {
    return '$label: $value. $explain';
  }

  @override
  String get capMeaningEyebrow => 'તેનો અર્થ શું હોઈ શકે';

  @override
  String get capCertaintyEyebrow => 'આ કેટલું ચોક્કસ છે';

  @override
  String get capLimitsTitle => 'આ ચેક-ઇનની મર્યાદાઓ';

  @override
  String get capLimitExperimental =>
      'પ્રાયોગિક છે, અને ક્લિનિકલ સાધન તરીકે માન્ય થયેલું નથી.';

  @override
  String get capLimitAffectedBy =>
      'આસપાસનો ઘોંઘાટ, શરદી અને તમે બોલો છો તે ભાષાથી અસર થાય છે.';

  @override
  String get capLimitNoScore =>
      'ક્યારેય સ્કોર કે સંભાવના તરીકે બતાવાતું નથી, અને ક્યારેય એકલું પરિણામ સૂચવવા માટે વપરાતું નથી.';

  @override
  String get capNotADiagnosis =>
      'આ નિદાન નથી. ફક્ત યોગ્યતા ધરાવતા પ્રોફેશનલ જ નિદાન કરી શકે કે સારવારની ભલામણ કરી શકે.';

  @override
  String get capTalkSemantics => 'તમારા AI સાથી સાથે વાત કરીને સમજો';

  @override
  String get capAiCompanion => 'AI સાથી';

  @override
  String get capTalkTitle => 'વાત કરીને સમજો';

  @override
  String get capTalkSubtitle => 'તમારા AI સાથી સાથે';

  @override
  String capRetentionNote(String note) {
    return '$note તમે ડિલીટ ન કરો ત્યાં સુધી આ સારાંશ રહેશે.';
  }

  @override
  String get capKeptTitle => 'રેકોર્ડિંગ 7 દિવસ માટે રાખ્યું છે';

  @override
  String get capKeptBodyAfter7Days =>
      'તમે તેને રાખવાનું પસંદ કર્યું. 7 દિવસ પછી તે આપમેળે ડિલીટ થઈ જશે.';

  @override
  String capKeptBodyOn(String date) {
    return 'તમે તેને રાખવાનું પસંદ કર્યું. $date ના રોજ તે આપમેળે ડિલીટ થઈ જશે.';
  }

  @override
  String get capDeleteNow => 'હમણાં ડિલીટ કરો';

  @override
  String get capDeleteRecordingTitle => 'રેકોર્ડિંગ ડિલીટ કરવું છે?';

  @override
  String get capDeleteRecordingBody =>
      'સારાંશ રહેશે. ઑડિયો અને કોઈ પણ વીડિયો તરત જ દૂર કરવામાં આવશે.';

  @override
  String get capDeleteRecordingConfirm => 'રેકોર્ડિંગ ડિલીટ કરો';

  @override
  String get capRecordingDeleted => 'રેકોર્ડિંગ ડિલીટ થયું';

  @override
  String get capStopSharing => 'શેર કરવાનું બંધ કરો';

  @override
  String get capShareWithPro => 'પ્રોફેશનલ સાથે શેર કરો';

  @override
  String get capSharingStopped => 'શેરિંગ બંધ થયું';

  @override
  String get capSummaryShared =>
      'સારાંશ તમારા પ્રોફેશનલ સાથે શેર થયો. રેકોર્ડિંગ ક્યારેય શેર થતું નથી.';

  @override
  String get capDeleteCheckIn => 'આ ચેક-ઇન ડિલીટ કરો';

  @override
  String get capDelete => 'ડિલીટ કરો';

  @override
  String get capDeleteCheckInTitle => 'આ ચેક-ઇન ડિલીટ કરવું છે?';

  @override
  String get capDeleteCheckInBody =>
      'સારાંશ તમારા એકાઉન્ટમાંથી તરત જ અને અમારા બૅકઅપમાંથી 30 દિવસમાં દૂર થઈ જશે. આ પાછું ફેરવી શકાતું નથી.';

  @override
  String get capDeletePermanently => 'કાયમ માટે ડિલીટ કરો';

  @override
  String get capKeepIt => 'રાખો';

  @override
  String get capDeletedTitle => 'ચેક-ઇન ડિલીટ થયું';

  @override
  String get capDeletedBody =>
      'સારાંશ તમારા એકાઉન્ટમાંથી દૂર થઈ ગયો છે, અને 30 દિવસમાં અમારા બૅકઅપમાંથી પણ દૂર થશે. બીજું કંઈ બદલાતું નથી: તમારી દિનચર્યા અને પરિણામો પહેલાં જેવાં જ છે.';

  @override
  String get capContinue => 'આગળ વધો';

  @override
  String get capUseQuestionnaire => 'તેના બદલે પ્રશ્નાવલિ વાપરો';

  @override
  String get capIntroTitle => 'વૉઇસ અને વીડિયો ચેક-ઇન';

  @override
  String get capIntroBody =>
      'જવાબો પર ટૅપ કરવાને બદલે એક મિનિટ બોલો. કેટલાક લોકોને પોતાની હાલત બોલીને કહેવી વધુ સહેલી લાગે છે.';

  @override
  String get capStepConsent => 'સંમતિ';

  @override
  String get capVoiceNeeded =>
      'આ ચેક-ઇન માટે અવાજ રેકોર્ડિંગ જરૂરી છે. પ્રશ્નાવલિ પણ એટલી જ સારી રીતે કામ કરે છે.';

  @override
  String get capAgreeContinue => 'સંમત થઈને આગળ વધો';

  @override
  String get capConsentTitle => 'શું રેકોર્ડ થાય તે તમે નક્કી કરો છો';

  @override
  String get capConsentBody =>
      'ફક્ત પહેલી પસંદગી જરૂરી છે. તમે પછીથી સેટિંગ્સમાં કોઈ પણ બદલી શકો છો.';

  @override
  String get capHowItWorks => 'તે કેવી રીતે કામ કરે છે';

  @override
  String get capHowStep1 => 'શું રેકોર્ડ થાય તે માટે સંમતિ આપો';

  @override
  String get capHowStep2 => 'માઇક્રોફોન અને કૅમેરાની ઝડપી તપાસ';

  @override
  String get capHowStep3 => 'બે પ્રશ્નોના જવાબ બોલીને આપો, દરેક લગભગ એક મિનિટ';

  @override
  String get capHowStep4 => 'ટૂંકો સારાંશ વાંચો, પછી તેને રાખો કે ડિલીટ કરો';

  @override
  String get capAssessmentsLink => 'મૂલ્યાંકનો';

  @override
  String get capWhatNext => 'હવે આગળ શું';

  @override
  String get careNoTimesSoon => 'હાલમાં કોઈ સમય ઉપલબ્ધ નથી';

  @override
  String get careScopeCardPsychiatrist =>
      'મૂલ્યાંકન, નિદાન કરી શકે છે અને દવા લખી શકે છે.';

  @override
  String get careScopeCardClinical =>
      'મૂલ્યાંકન અને સાયકોથેરાપી. દવા લખતા નથી.';

  @override
  String get careScopeCardCounsellingPsych =>
      'જીવનના તણાવ અને સંબંધો માટે વાતચીત થેરાપી. દવા લખતા નથી.';

  @override
  String get careScopeCardCounsellor =>
      'સહાયક કાઉન્સેલિંગ. નિદાન કરતા નથી કે દવા લખતા નથી.';

  @override
  String get careExplainerPsychiatrist =>
      'એક મેડિકલ ડૉક્ટર જે મૂલ્યાંકન, નિદાન કરી શકે છે અને દવા લખી શકે છે, અને થેરાપી પણ આપી શકે છે.';

  @override
  String get careExplainerClinical =>
      'મૂલ્યાંકન કરવા અને CBT જેવી વ્યવસ્થિત મનોવૈજ્ઞાનિક થેરાપી આપવા માટે તાલીમ પામેલા સાયકોલોજિસ્ટ. દવા લખતા નથી.';

  @override
  String get careExplainerCounsellingPsych =>
      'જીવનના તણાવ, સંબંધો, શોક અને બદલાવના સમય માટે વાતચીત થેરાપી આપતા સાયકોલોજિસ્ટ. દવા લખતા નથી, અને ક્લિનિકલ મૂલ્યાંકન માટે આગળ રેફર કરે છે.';

  @override
  String get careExplainerCounsellor =>
      'વાત કરવા માટે શાંત, વ્યવહારુ જગ્યા આપે છે. ક્લિનિશિયન નથી: નિદાન કરતા નથી કે દવા લખતા નથી, અને ક્લિનિકલ મૂલ્યાંકનની જરૂર હોય ત્યારે આગળ રેફર કરે છે.';

  @override
  String get careCanDoPsychiatrist =>
      'મૂલ્યાંકન, નિદાન અને દવા લખી શકે છે. થેરાપી પણ આપી શકે છે.';

  @override
  String get careCanDoClinical =>
      'મૂલ્યાંકન અને વ્યવસ્થિત મનોવૈજ્ઞાનિક થેરાપી આપી શકે છે.';

  @override
  String get careCanDoCounsellingPsych =>
      'જીવનના તણાવ, સંબંધો અને શોક માટે વાતચીત થેરાપી.';

  @override
  String get careCanDoCounsellor =>
      'સાંભળે, સાથ આપે અને તમને બાબતો વિચારવામાં મદદ કરે.';

  @override
  String get careCannotDoPsychiatrist =>
      'સામાન્ય રીતે થેરાપિસ્ટ કરતાં ઓછા અને ટૂંકા ફોલો-અપ આપે છે.';

  @override
  String get careCannotDoClinical => 'દવા લખતા નથી.';

  @override
  String get careCannotDoCounsellingPsych =>
      'દવા લખતા નથી. ક્લિનિકલ મૂલ્યાંકન માટે આગળ રેફર કરે છે.';

  @override
  String get careCannotDoCounsellor =>
      'ક્લિનિશિયન નથી. નિદાન કરતા નથી કે દવા લખતા નથી.';

  @override
  String get careGoodWhenPsychiatrist =>
      'ઊંઘ, મૂડ કે ચિંતા રોજિંદા જીવનને અસર કરે છે, અથવા તમે દવા વિશે વાત કરવા માંગો છો.';

  @override
  String get careGoodWhenClinical =>
      'તમે ઘણાં સેશનમાં પેટર્ન સમજવા અને કૌશલ્ય શીખવા માંગો છો.';

  @override
  String get careGoodWhenCounsellingPsych =>
      'જીવનમાં કંઈક ભારે લાગે છે અને તમે વાત કરવા માટે વ્યવસ્થિત જગ્યા ઇચ્છો છો.';

  @override
  String get careGoodWhenCounsellor =>
      'તમે ફરી સ્થિર થાઓ ત્યાં સુધી કોઈ તમને સાંભળે એવું તમે ઇચ્છો છો.';

  @override
  String get carePluralPsychiatrists => 'સાયકિયાટ્રિસ્ટ';

  @override
  String get carePluralClinical => 'ક્લિનિકલ સાયકોલોજિસ્ટ';

  @override
  String get carePluralCounsellingPsych => 'કાઉન્સેલિંગ સાયકોલોજિસ્ટ';

  @override
  String get carePluralCounsellors => 'કાઉન્સેલર';

  @override
  String get careQualificationMdPsychiatry => 'MD (સાયકિયાટ્રી)';

  @override
  String get careVerifiedRecently => 'તાજેતરમાં';

  @override
  String careTimeRange(String start, String end) {
    return '$start થી $end';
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
  String get careToday => 'આજે';

  @override
  String get careTomorrow => 'આવતીકાલે';

  @override
  String careInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count દિવસમાં',
      one: '1 દિવસમાં',
    );
    return '$_temp0';
  }

  @override
  String get careFreeWindowLabel => '24 કલાક';

  @override
  String get careRefundPeriod => '5 થી 7 કામકાજના દિવસો';

  @override
  String get careWhenToday => 'આજે';

  @override
  String get careWhenThisWeek => 'આ અઠવાડિયે';

  @override
  String get careWhenEvenings => 'સાંજે';

  @override
  String get careWhenWeekends => 'વીકએન્ડ';

  @override
  String get careFeeAny => 'કોઈપણ ફી';

  @override
  String careFeeUpTo(String amount) {
    return '$amount સુધી';
  }

  @override
  String get careGenderWoman => 'મહિલા';

  @override
  String get careGenderMan => 'પુરુષ';

  @override
  String get careShareResultsLabel => 'મારા તાજેતરના સ્ક્રીનિંગ પરિણામો';

  @override
  String get careShareResultsDescription =>
      'પૂર્ણ થયેલી તપાસના સ્કોર અને શ્રેણીઓ. આ સ્ક્રીનિંગ પરિણામો છે, નિદાન નહીં.';

  @override
  String get careShareTrendsLabel => 'મારા ચાર અઠવાડિયાના ટ્રેન્ડ';

  @override
  String get careShareTrendsDescription =>
      'છેલ્લા 28 દિવસનો મૂડ, ઊંઘ અને અભ્યાસ.';

  @override
  String get careShareAiSummaryLabel => 'AI સાથી તરફથી સારાંશ';

  @override
  String get careShareAiSummaryDescription =>
      'એક ટૂંકો સારાંશ જે તમે પહેલા વાંચી શકો છો. વાતચીત પોતે ક્યારેય નહીં.';

  @override
  String get careShareNothing => 'કંઈ શેર કર્યું નથી';

  @override
  String get careShareResultsShort => 'તાજેતરના સ્ક્રીનિંગ પરિણામો';

  @override
  String get careShareTrendsShort => 'ચાર અઠવાડિયાના ટ્રેન્ડ';

  @override
  String get careShareAiSummaryShort => 'AI સાથીનો સારાંશ';

  @override
  String get careListSeparator => ', ';

  @override
  String get careTabUpcoming => 'આગામી';

  @override
  String get careTabPast => 'પાછલી';

  @override
  String get careTabCancelled => 'રદ થયેલી';

  @override
  String get careRatingHelpful => 'મદદરૂપ';

  @override
  String get careRatingMixed => 'મિશ્ર';

  @override
  String get careRatingNotHelpful => 'મદદરૂપ નહીં';

  @override
  String careReviewWeekOf(String date) {
    return 'સમીક્ષા · $date નું અઠવાડિયું';
  }

  @override
  String get careYourProfessional => 'તમારા પ્રોફેશનલ';

  @override
  String get careProNotFoundTitle => 'અમને આ પ્રોફેશનલ મળ્યા નથી';

  @override
  String get careProNotFoundBody =>
      'કદાચ તેઓ હવે નવા બુકિંગ લેતા નથી. સર્ચમાં દેખાતા દરેક વેરિફાઇડ અને ઉપલબ્ધ છે.';

  @override
  String get careFindAProfessional => 'પ્રોફેશનલ શોધો';

  @override
  String get careAppointmentsTitle => 'એપોઇન્ટમેન્ટ';

  @override
  String get careRemindersPrivacyNote =>
      'રિમાઇન્ડરમાં તમારી લૉક સ્ક્રીન પર ક્યારેય પ્રોફેશનલનું નામ દેખાતું નથી.';

  @override
  String get careAppointmentTitle => 'એપોઇન્ટમેન્ટ';

  @override
  String get careAppointmentNotFoundTitle => 'અમને આ એપોઇન્ટમેન્ટ મળી નથી';

  @override
  String get careAppointmentNotFoundBody =>
      'કદાચ તે ખસેડવામાં આવી છે અથવા દૂર કરવામાં આવી છે.';

  @override
  String get careAllAppointments => 'બધી એપોઇન્ટમેન્ટ';

  @override
  String get careBookingTitle => 'બુકિંગ';

  @override
  String get careBookingClosePending => 'બંધ કરો, બુકિંગ બાકી રહેશે';

  @override
  String get careBookingBackToReview => 'સમીક્ષા પર પાછા જાઓ';

  @override
  String get careViewAppointment => 'એપોઇન્ટમેન્ટ જુઓ';

  @override
  String get careBackToHome => 'હોમ પર પાછા જાઓ';

  @override
  String get careYourAppointments => 'તમારી એપોઇન્ટમેન્ટ';

  @override
  String get careFilters => 'ફિલ્ટર';

  @override
  String careFiltersOn(int count) {
    return 'ફિલ્ટર, $count ચાલુ';
  }

  @override
  String get careNoMatches => 'કોઈ મેળ નથી';

  @override
  String careVerifiedProCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count વેરિફાઇડ પ્રોફેશનલ',
      one: '1 વેરિફાઇડ પ્રોફેશનલ',
    );
    return '$_temp0';
  }

  @override
  String get careRegistrationCheckedNote =>
      'બુક થઈ શકે તે પહેલાં દરેક પ્રોફેશનલનું રજિસ્ટ્રેશન Mettafy દ્વારા તપાસવામાં આવે છે.';

  @override
  String get careRemoveFromSaved => 'સેવ કરેલામાંથી દૂર કરો';

  @override
  String get careSaveProfile => 'પ્રોફાઇલ સેવ કરો';

  @override
  String get careSavedToList => 'તમારી યાદીમાં સેવ થયું';

  @override
  String get careRemovedFromSaved => 'સેવ કરેલામાંથી દૂર થયું';

  @override
  String get careSeeAllAvailability => 'બધી ઉપલબ્ધતા જુઓ';

  @override
  String careTabWithCount(String label, int count) {
    return '$label · $count';
  }

  @override
  String careCarePlanLinkSemantics(String name, String date) {
    return 'તમારો કેર પ્લાન, $name દ્વારા લખાયેલ. $date એ અપડેટ થયો';
  }

  @override
  String get careYourCarePlan => 'તમારો કેર પ્લાન';

  @override
  String careWrittenByUpdated(String name, String date) {
    return '$name દ્વારા લખાયેલ · $date એ અપડેટ થયો';
  }

  @override
  String get careOfflineTitle => 'તમે ઑફલાઇન છો';

  @override
  String get careLoadFailedTitle => 'અમે આ લોડ કરી શક્યા નથી';

  @override
  String get careCheckConnection => 'તમારું કનેક્શન તપાસો અને ફરી પ્રયાસ કરો.';

  @override
  String get careAppointmentMissingTitle => 'અમને તે એપોઇન્ટમેન્ટ મળી નથી';

  @override
  String get careAppointmentMissingBody =>
      'કદાચ તે રદ થઈ છે અથવા ખસેડવામાં આવી છે.';

  @override
  String get careSearchHint => 'નામ, ભાષા કે સમસ્યા';

  @override
  String get careSearchLabel => 'નામ, ભાષા કે સમસ્યા દ્વારા શોધો';

  @override
  String get careTypeOfProfessional => 'પ્રોફેશનલનો પ્રકાર';

  @override
  String get careKindAll => 'બધા';

  @override
  String get careClearFilters => 'ફિલ્ટર સાફ કરો';

  @override
  String get careClear => 'સાફ કરો';

  @override
  String get careCredentialsVerified => 'ઓળખપત્રો વેરિફાઇડ';

  @override
  String careProCardSemantics(
    String name,
    String kind,
    String scope,
    String next,
    String languages,
    String fee,
  ) {
    return '$name, $kind. $scope આગામી: $next. $languages. $fee';
  }

  @override
  String careKindQualification(String kind, String qualification) {
    return '$kind · $qualification';
  }

  @override
  String careNextSlot(String time) {
    return 'આગામી: $time';
  }

  @override
  String get careKindGuideCardSemantics =>
      'કોને મળવું તે નક્કી નથી? દરેક પ્રકારના પ્રોફેશનલ શું કરી શકે અને શું નહીં';

  @override
  String get careNotSureWhoToSee => 'કોને મળવું તે નક્કી નથી?';

  @override
  String get careKindGuideCardBody =>
      'દરેક પ્રકારના પ્રોફેશનલ શું કરી શકે અને શું નહીં';

  @override
  String get careKindGuideTitle => 'મારા માટે કયા પ્રોફેશનલ યોગ્ય છે?';

  @override
  String get careKindGuideIntro =>
      'આમાંથી કોઈપણ સારું પહેલું પગલું છે. જો તમને ખાતરી ન હોય, તો કાઉન્સેલર કે સાયકોલોજિસ્ટ તમને નક્કી કરવામાં મદદ કરી શકે છે અને આગળ રેફર કરી શકે છે.';

  @override
  String get careClinician => 'ક્લિનિશિયન';

  @override
  String get careNotAClinician => 'ક્લિનિશિયન નથી';

  @override
  String careSeeKind(String kinds) {
    return '$kinds જુઓ';
  }

  @override
  String get careNeedHelpNowLead => 'હમણાં જ મદદ જોઈએ છે? ';

  @override
  String careNeedHelpNowBody(String crisisLine) {
    return 'હમણાં મદદ નો ઉપયોગ કરો, અથવા $crisisLine પર કૉલ કરો. તે મફત છે અને હંમેશા ઉપલબ્ધ છે.';
  }

  @override
  String get careFilterProfessional => 'પ્રોફેશનલ';

  @override
  String get careFilterConsultationType => 'કન્સલ્ટેશનનો પ્રકાર';

  @override
  String get careFilterLanguage => 'ભાષા';

  @override
  String get careFilterWhen => 'ક્યારે';

  @override
  String get careFilterFee => 'સેશન દીઠ ફી';

  @override
  String get careFilterPreferToSee => 'હું આમને મળવાનું પસંદ કરીશ';

  @override
  String get careNoPreference => 'કોઈ પસંદગી નથી';

  @override
  String get careClearAll => 'બધું સાફ કરો';

  @override
  String get careNoMatchesYet => 'હજી કોઈ મેળ નથી';

  @override
  String careShowProfessionals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count પ્રોફેશનલ બતાવો',
      one: '1 પ્રોફેશનલ બતાવો',
    );
    return '$_temp0';
  }

  @override
  String careNoResultsQuery(String query) {
    return '“$query” સાથે કંઈ મેળ ખાતું નથી. કોઈ નામ, ભાષા કે ઊંઘ જેવી સમસ્યા લખી જુઓ.';
  }

  @override
  String careNoResultsFilters(String filters) {
    return '$filters સાથે આ અઠવાડિયે કોઈ મળ્યું નથી. એક ફિલ્ટર થોડું વિસ્તારવાથી સામાન્ય રીતે મદદ મળે છે.';
  }

  @override
  String get careNoResultsTitle => 'આ બધા ફિલ્ટર સાથે કોઈ મેળ ખાતું નથી';

  @override
  String get careClearSearch => 'સર્ચ સાફ કરો';

  @override
  String careRemoveFilter(String filter) {
    return '“$filter” દૂર કરો';
  }

  @override
  String get careClearAllFilters => 'બધા ફિલ્ટર સાફ કરો';

  @override
  String careListAnd(String items, String last) {
    return '$items અને $last';
  }

  @override
  String careRatingSummary(String rating, int count, int years) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count રિવ્યૂ',
      one: '1 રિવ્યૂ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years વર્ષનો',
      one: '1 વર્ષનો',
    );
    return '$rating · $_temp0 · $_temp1 અનુભવ';
  }

  @override
  String careWhatKindDoes(String kind) {
    return '$kind શું કરે છે';
  }

  @override
  String get careCompareKinds => 'પ્રોફેશનલના પ્રકારોની સરખામણી કરો';

  @override
  String get careCredentials => 'ઓળખપત્રો';

  @override
  String get careQualification => 'લાયકાત';

  @override
  String get careRegistration => 'રજિસ્ટ્રેશન';

  @override
  String get careVerifiedByMettafy => 'Mettafy દ્વારા વેરિફાઇડ';

  @override
  String get careExperience => 'અનુભવ';

  @override
  String careYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count વર્ષ',
      one: '1 વર્ષ',
    );
    return '$_temp0';
  }

  @override
  String get careLanguages => 'ભાષાઓ';

  @override
  String get careBasedIn => 'સ્થળ';

  @override
  String careBasedInValue(String city) {
    return '$city · સમગ્ર ભારતમાં ઑનલાઇન મળે છે';
  }

  @override
  String get careConsultations => 'કન્સલ્ટેશન';

  @override
  String careModeMinutes(String mode, int minutes) {
    return '$mode · $minutes મિનિટ';
  }

  @override
  String careFreeCancelBefore(String window) {
    return 'શરૂ થવાના $window પહેલાં સુધી મફતમાં રદ કરો કે સમય બદલો.';
  }

  @override
  String get careAbout => 'વિશે';

  @override
  String get careNextAvailable => 'આગામી ઉપલબ્ધ સમય';

  @override
  String get careNoOpenTimesThreeWeeks =>
      'આગામી ત્રણ અઠવાડિયામાં કોઈ સમય ખાલી નથી.';

  @override
  String get careWhatPeopleSay => 'લોકો શું કહે છે';

  @override
  String careRatedSemantics(String rating, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count રિવ્યૂ',
      one: '1 રિવ્યૂ',
    );
    return '$_temp0 પરથી 5 માંથી $rating રેટિંગ';
  }

  @override
  String careRatingShort(String rating, int count) {
    return '$rating · $count';
  }

  @override
  String get careReviewsNote =>
      'રિવ્યૂ એવા લોકો તરફથી આવે છે જેમણે સેશન પૂર્ણ કર્યું છે. નામ ક્યારેય બતાવવામાં આવતા નથી.';

  @override
  String careQuoted(String text) {
    return '“$text”';
  }

  @override
  String careBookingStepOf(int step, int total) {
    return 'બુકિંગ · પગલું $step / $total';
  }

  @override
  String careStepOf(int step, int total) {
    return 'પગલું $step / $total';
  }

  @override
  String get careMorning => 'સવાર';

  @override
  String get careAfternoon => 'બપોર';

  @override
  String get careEvening => 'સાંજ';

  @override
  String get carePreviousWeek => 'પાછલું અઠવાડિયું';

  @override
  String get careNextWeek => 'આગલું અઠવાડિયું';

  @override
  String get careDotMeansOpen => 'ટપકાંનો અર્થ છે કે તે દિવસે સમય ખાલી છે.';

  @override
  String careSlotJustBooked(String time) {
    return '$time હમણાં જ કોઈ બીજાએ બુક કર્યો';
  }

  @override
  String get careSlotJustBookedBody =>
      'તમારી પાસેથી કોઈ ચાર્જ લેવાયો નથી. નીચેથી બીજો સમય પસંદ કરો.';

  @override
  String get careDismiss => 'બંધ કરો';

  @override
  String get careThatDidntWork => 'એ કામ ન કર્યું';

  @override
  String careNoTimesLeftOn(String weekday) {
    return '$weekday એ કોઈ સમય બાકી નથી';
  }

  @override
  String get carePickDayWithDot =>
      'ટપકાંવાળો દિવસ પસંદ કરો, અથવા આગલું અઠવાડિયું જુઓ.';

  @override
  String get careTimesInIst =>
      'સમય તમારા ટાઇમ ઝોન, ભારતીય માનક સમય (IST) માં બતાવ્યો છે.';

  @override
  String careSlotBookedSemantics(String time) {
    return '$time, બુક થયેલ';
  }

  @override
  String get careShareBeforeSession => 'સેશન પહેલાં શેર કરો';

  @override
  String careShareConsentNote(String name) {
    return '$name શું જોઈ શકે તે તમે પસંદ કરો છો, અને ગમે ત્યારે શેર કરવાનું બંધ કરી શકો છો. Mettafy માંથી બીજું કંઈ શેર થતું નથી.';
  }

  @override
  String careNameKind(String name, String kind) {
    return '$name · $kind';
  }

  @override
  String get careConsultationFee => 'કન્સલ્ટેશન ફી';

  @override
  String get careProSaving => 'Pro બચત';

  @override
  String careMinusAmount(String amount) {
    return '−$amount';
  }

  @override
  String get careTaxesAndCharges => 'ટેક્સ અને ચાર્જ';

  @override
  String get careIncluded => 'સામેલ';

  @override
  String get careYouPay => 'તમે ચૂકવશો';

  @override
  String get careProSavingNote =>
      'બચતનો ખર્ચ Mettafy ઉઠાવે છે: તમારા પ્રોફેશનલને હજી પણ તેમની પૂરી ફી મળે છે.';

  @override
  String get carePaymentPending => 'પેમેન્ટ બાકી';

  @override
  String get careStatusCancelled => 'રદ થયેલ';

  @override
  String get careStatusCompleted => 'પૂર્ણ';

  @override
  String careModeMinutesName(String mode, int minutes, String name) {
    return '$mode · $minutes મિનિટ · $name';
  }

  @override
  String get careCheckPayment => 'પેમેન્ટ તપાસો';

  @override
  String get careJoinNow => 'હમણાં જોડાઓ';

  @override
  String careJoinOpensBefore(int minutes) {
    return '$minutes મિનિટ પહેલાં જોડાઈ શકાશે';
  }

  @override
  String get careDetails => 'વિગતો';

  @override
  String get careBookAgain => 'ફરી બુક કરો';

  @override
  String get careGiveFeedback => 'પ્રતિસાદ આપો';

  @override
  String get careBookAnotherTime => 'બીજો સમય બુક કરો';

  @override
  String get careEmptyUpcomingTitle => 'હજી કંઈ બુક થયું નથી';

  @override
  String get careEmptyUpcomingBody =>
      'તમે કન્સલ્ટેશન બુક કરશો ત્યારે તે અહીં દેખાશે, શરૂ થતાં પહેલાં રિમાઇન્ડર સાથે.';

  @override
  String get careEmptyPastTitle => 'કોઈ પાછલું કન્સલ્ટેશન નથી';

  @override
  String get careEmptyPastBody => 'તમારા થઈ ગયેલા સેશન અહીં દેખાશે.';

  @override
  String get careEmptyCancelledTitle => 'કંઈ રદ થયું નથી';

  @override
  String get careEmptyCancelledBody =>
      'રદ થયેલી એપોઇન્ટમેન્ટ અને તેમના રિફંડ અહીં દેખાય છે.';

  @override
  String get careChooseTimeToContinue => 'આગળ વધવા માટે સમય પસંદ કરો';

  @override
  String get careConfirmNewTime => 'નવો સમય કન્ફર્મ કરો';

  @override
  String carePayAndConfirm(String amount) {
    return '$amount ચૂકવો અને કન્ફર્મ કરો';
  }

  @override
  String get careContinue => 'આગળ વધો';

  @override
  String get carePayOnWeb => 'હાલ પૂરતું વેબ પર ચૂકવણી કરો.';

  @override
  String get carePaymentsUnavailable =>
      'હમણાં પેમેન્ટ ઉપલબ્ધ નથી. કોઈ ચાર્જ લેવાયો નથી.';

  @override
  String careMoveAppointmentWith(String name) {
    return '$name સાથેની તમારી એપોઇન્ટમેન્ટનો સમય બદલો';
  }

  @override
  String careChooseTimeWith(String name) {
    return '$name સાથે સમય પસંદ કરો';
  }

  @override
  String careCurrently(String when) {
    return 'હાલમાં $when';
  }

  @override
  String careMovingFreeUntil(String window) {
    return 'શરૂ થવાના $window પહેલાં સુધી સમય બદલવો મફત છે.';
  }

  @override
  String careWhatShouldSee(String name) {
    return 'તમે $name ને શું બતાવવા માંગો છો?';
  }

  @override
  String careShareStepIntro(String name) {
    return '$name ફક્ત એ જ જુએ છે જે તમે અહીં ચાલુ કરો છો, અને ફક્ત આ કન્સલ્ટેશન માટે. શેર કરવું વૈકલ્પિક છે; સેશન બંને રીતે થઈ શકે છે.';
  }

  @override
  String get careNeverShared => 'ક્યારેય શેર થતું નથી';

  @override
  String get careNeverSharedAi => 'AI સાથી સાથેની તમારી વાતચીત';

  @override
  String get careNeverSharedJournal => 'જર્નલ નોંધો અને વૉઇસ રેકોર્ડિંગ';

  @override
  String get careNeverSharedOther => 'બીજી એપોઇન્ટમેન્ટની કોઈપણ માહિતી';

  @override
  String get careNoteLabel => 'તમે કોઈ બાબત વિશે વાત કરવા માંગો છો? (વૈકલ્પિક)';

  @override
  String get careNoteHint => 'ઉદાહરણ: એક ડેડલાઇન પછી ઊંઘ વધુ મુશ્કેલ બની છે';

  @override
  String get careNoteHelper =>
      'ફક્ત તમારા માટે. તમને યાદ રહે તે માટે તમારી એપોઇન્ટમેન્ટ પર બતાવાય છે.';

  @override
  String get careCheckNewTime => 'નવો સમય તપાસો';

  @override
  String get careReviewAndPay => 'સમીક્ષા કરો અને ચૂકવો';

  @override
  String careSlotModeMinutes(String when, String mode, int minutes) {
    return '$when · $mode · $minutes મિનિટ';
  }

  @override
  String careMovingFrom(String when) {
    return '$when થી બદલી રહ્યા છીએ';
  }

  @override
  String careSharingWith(String name) {
    return '$name સાથે શેર કરી રહ્યા છો';
  }

  @override
  String get careChange => 'બદલો';

  @override
  String careProEndsBeforeSession(String date) {
    return 'તમારો Pro પ્લાન $date એ, આ સેશન પહેલાં પૂરો થાય છે. તમે હમણાં ચૂકવી રહ્યા હોવાથી ડિસ્કાઉન્ટ લાગુ થાય છે.';
  }

  @override
  String get carePayWith => 'આનાથી ચૂકવો';

  @override
  String get careRazorpayCheckout => 'Razorpay સુરક્ષિત ચેકઆઉટ';

  @override
  String get carePayDemoNote =>
      'પેમેન્ટ ડેમો મોડમાં છે. પેમેન્ટ કેવી રીતે પૂરું થાય તે તમે પસંદ કરો; કોઈ ચાર્જ લેવાતો નથી.';

  @override
  String get carePayWebOnlyNote =>
      'હાલ પૂરતું વેબ પર ચૂકવણી કરો. Razorpay ચેકઆઉટ Mettafy ના બ્રાઉઝર વર્ઝનમાં ખૂલે છે.';

  @override
  String get carePayRazorpayNote =>
      'કાર્ડ, UPI, નેટ બેન્કિંગ કે વૉલેટ. તમે પેમેન્ટની વિગતો Razorpay પર દાખલ કરો છો, Mettafy માં ક્યારેય નહીં.';

  @override
  String careSlotHeldWhilePay(int minutes) {
    return 'તમે ચૂકવણી કરો ત્યાં સુધી તમારો સ્લોટ $minutes મિનિટ માટે રાખવામાં આવ્યો છે.';
  }

  @override
  String get careAddedToCalendar =>
      'તમારા કૅલેન્ડરમાં ઉમેરાયું. ઇવેન્ટનું શીર્ષક ફક્ત “એપોઇન્ટમેન્ટ” છે.';

  @override
  String get careTryAnotherMethod => 'બીજી રીત અજમાવો';

  @override
  String get careTryAgain => 'ફરી પ્રયાસ કરો';

  @override
  String get carePaymentFailedTitle => 'પેમેન્ટ થયું નથી';

  @override
  String carePaymentFailedBody(String name, int minutes) {
    return 'તમારી પાસેથી કોઈ ચાર્જ લેવાયો નથી. $name સાથેનો તમારો સ્લોટ હજી $minutes મિનિટ માટે રાખવામાં આવ્યો છે.';
  }

  @override
  String get carePaymentConfirmingTitle => 'પેમેન્ટ કન્ફર્મ થઈ રહ્યું છે';

  @override
  String get carePaymentConfirmingBody =>
      'આમાં એક મિનિટ જેટલો સમય લાગી શકે છે. કૃપા કરીને આ સ્ક્રીન ખુલ્લી રાખો; તમારો સ્લોટ રાખવામાં આવ્યો છે.';

  @override
  String get careCheckStatus => 'સ્ટેટસ તપાસો';

  @override
  String get careNeedHelpWithPayment => 'પેમેન્ટમાં મદદ જોઈએ છે?';

  @override
  String get careHelpWithPayment => 'પેમેન્ટમાં મદદ';

  @override
  String get careHelpWithPaymentBody =>
      'જો તમારા એકાઉન્ટમાંથી પૈસા કપાઈ ગયા હોય પણ એક કલાકમાં બુકિંગ કન્ફર્મ ન થાય, તો તે આપમેળે રિફંડ થાય છે. તમે ચૂકવણીના સમય સાથે સેટિંગ્સમાંથી સપોર્ટને પણ લખી શકો છો.';

  @override
  String careMovedTo(String weekday, String time) {
    return '$weekday, $time પર બદલાયું';
  }

  @override
  String careMovedBody(String when, String name) {
    return '$when. $name ને જાણ કરવામાં આવી છે. તમે શેર કરવા પસંદ કરેલું બધું એમ જ રહે છે.';
  }

  @override
  String get careAddToCalendar => 'કૅલેન્ડરમાં ઉમેરો';

  @override
  String get careYouAreBooked => 'તમારું બુકિંગ થઈ ગયું છે';

  @override
  String get careBookedBody =>
      'અમે વિગતો તમારા ઇમેઇલ પર મોકલી છે. એપોઇન્ટમેન્ટ વિશે કંઈ પણ તમારી લૉક સ્ક્રીન પર દેખાશે નહીં.';

  @override
  String careKindModeMinutes(String kind, String mode, int minutes) {
    return '$kind · $mode · $minutes મિનિટ';
  }

  @override
  String careSharingSummary(String items) {
    return 'શેર થાય છે: $items';
  }

  @override
  String get careStatusConfirmed => 'કન્ફર્મ';

  @override
  String get carePaymentHeldBody =>
      'તમારો સ્લોટ રાખવામાં આવ્યો છે. આમાં એક મિનિટ જેટલો સમય લાગી શકે છે; કન્ફર્મ થતાં અમે તમને જણાવીશું.';

  @override
  String get carePaymentReceived =>
      'પેમેન્ટ મળી ગયું. તમારું બુકિંગ થઈ ગયું છે.';

  @override
  String get carePaymentStillConfirming =>
      'હજી કન્ફર્મ થઈ રહ્યું છે. અમે તમને જણાવીશું.';

  @override
  String careRangeMode(String range, String mode) {
    return '$range · $mode';
  }

  @override
  String careKindLanguages(String kind, String languages) {
    return '$kind · $languages';
  }

  @override
  String get careJoinAfterPayment => 'પેમેન્ટ કન્ફર્મ થયા પછી જોડાઈ શકાશે';

  @override
  String get careJoinConsultation => 'કન્સલ્ટેશનમાં જોડાઓ';

  @override
  String careJoinOpensAt(String time) {
    return '$time વાગ્યે જોડાઈ શકાશે';
  }

  @override
  String get careTestCameraMic => 'કૅમેરા અને માઇક્રોફોન તપાસો';

  @override
  String get careBeforeYouJoin => 'જોડાતાં પહેલાં';

  @override
  String get careNoteWhatToTalkAbout =>
      'તમે શેના વિશે વાત કરવા માંગો છો તે નોંધો';

  @override
  String careYourNoteValue(String note) {
    return 'તમારી નોંધ: $note';
  }

  @override
  String get careHowToPrepare => 'તૈયારી કેવી રીતે કરવી';

  @override
  String get careReschedule => 'સમય બદલો';

  @override
  String get careCancel => 'રદ કરો';

  @override
  String get careCancelAppointment => 'એપોઇન્ટમેન્ટ રદ કરો';

  @override
  String careFreeCancelUntil(String when) {
    return '$when સુધી મફતમાં રદ કરો કે સમય બદલો. ત્યાર પછી ફી પરત મળતી નથી.';
  }

  @override
  String careWithinWindowNoRefund(String window) {
    return 'શરૂ થવામાં $window કરતાં ઓછો સમય બાકી છે, તેથી રદ કરશો તો ફી પરત નહીં મળે. તમે હજી એક વાર સમય બદલી શકો છો.';
  }

  @override
  String get careLockScreenNote =>
      'આ એપોઇન્ટમેન્ટ વિશે કંઈ પણ તમારી લૉક સ્ક્રીન પર દેખાતું નથી. રિમાઇન્ડરમાં ફક્ત “તમારી એક એપોઇન્ટમેન્ટ છે” લખેલું હોય છે.';

  @override
  String careTimeModeMinutes(String time, String mode, int minutes) {
    return '$time · $mode · $minutes મિનિટ';
  }

  @override
  String get careHowWasIt => 'કેવું રહ્યું?';

  @override
  String get careThanksForFeedback => 'તમારા પ્રતિસાદ બદલ આભાર';

  @override
  String get careBookFollowUp => 'ફોલો-અપ બુક કરો';

  @override
  String get careWhatYouShared => 'તમે શું શેર કર્યું';

  @override
  String get careNothingIsShared => 'કંઈ શેર થતું નથી';

  @override
  String careStillShared(String items) {
    return 'હજી શેર થાય છે: $items';
  }

  @override
  String get careStop => 'બંધ કરો';

  @override
  String careNoLongerSees(String name) {
    return '$name હવે તમે શેર કરેલું જોઈ શકતા નથી.';
  }

  @override
  String careYourCarePlanFrom(String name) {
    return '$name તરફથી તમારો કેર પ્લાન';
  }

  @override
  String get careCancelledTitle => 'તમારી એપોઇન્ટમેન્ટ રદ થઈ ગઈ છે';

  @override
  String careCancelledBody(
    String when,
    String name,
    String amount,
    String period,
  ) {
    return '$name સાથે $when. તમારું $amount નું રિફંડ $period માં તમારી મૂળ પેમેન્ટ પદ્ધતિમાં પહોંચી જશે.';
  }

  @override
  String get careTipQuietPlace =>
      'શાંત, ખાનગી જગ્યા શોધો અને શક્ય હોય તો હેડફોન વાપરો.';

  @override
  String get careTipWifi =>
      'શક્ય હોય તો Wi-Fi પર જોડાઓ. નબળા કનેક્શન પર ફક્ત ઑડિયો ચાલે છે.';

  @override
  String get careTipJotDown =>
      'જેના વિશે તમે સૌથી વધુ વાત કરવા માંગો છો એવી બે-ત્રણ બાબતો લખી રાખો.';

  @override
  String get careTipMedicines =>
      'જરૂરી હોય તો, તમે લો છો તે દવાઓની યાદી સાથે રાખો.';

  @override
  String careNothingPreparedOk(String name) {
    return 'કંઈ તૈયારી વગર આવો તો પણ ચાલે. $name વાતચીતમાં માર્ગદર્શન આપશે.';
  }

  @override
  String careActionRowSemantics(String text, String action) {
    return '$text. $action';
  }

  @override
  String careWhatCanSee(String name) {
    return '$name શું જોઈ શકે છે';
  }

  @override
  String careManageSharingBody(String name) {
    return 'તમે કોઈ આઇટમ બંધ કરો કે તરત $name તેની ઍક્સેસ ગુમાવે છે. તેઓ લખેલી ક્લિનિકલ નોંધો તેમની છે; તમે જે શેર કરો છો તે તમારું રહે છે.';
  }

  @override
  String get careDone => 'થઈ ગયું';

  @override
  String get careStopSharingEverything => 'બધું શેર કરવાનું બંધ કરો';

  @override
  String get careStarterSleep => 'હમણાં હમણાં ઊંઘ વધુ મુશ્કેલ બની છે';

  @override
  String get careStarterWorry => 'કામ પછી ચિંતા';

  @override
  String get careStarterMedication => 'દવા વિશે પ્રશ્નો';

  @override
  String get careStarterScreening => 'સ્ક્રીનિંગ પરિણામનો અર્થ શું છે';

  @override
  String get careWhatToTalkAbout => 'તમે શેના વિશે વાત કરવા માંગો છો?';

  @override
  String get careNotePrivate =>
      'આ નોંધ ફક્ત તમારા માટે છે. ઇચ્છો તો સેશનમાં તેની વાત કરો.';

  @override
  String get careYourNote => 'તમારી નોંધ';

  @override
  String get careNoteFewWords => 'થોડા શબ્દો પૂરતા છે';

  @override
  String get careSaveNote => 'નોંધ સેવ કરો';

  @override
  String get careNoteSaved => 'નોંધ સેવ થઈ';

  @override
  String get careCancelThisTitle => 'આ એપોઇન્ટમેન્ટ રદ કરવી છે?';

  @override
  String careCancelRefundBody(String amount) {
    return 'તમે મફત રદ કરવાના સમયગાળામાં છો, તેથી $amount તમારી મૂળ પેમેન્ટ પદ્ધતિમાં રિફંડ થશે.';
  }

  @override
  String careCancelNoRefundBody(String window) {
    return 'શરૂ થવામાં $window કરતાં ઓછો સમય બાકી છે, તેથી ફી પરત નહીં મળે. એક વાર સમય બદલવો હજી પણ મફત છે.';
  }

  @override
  String get careKeepAppointment => 'મારી એપોઇન્ટમેન્ટ રાખો';

  @override
  String get careRescheduleInstead => 'તેના બદલે સમય બદલો';

  @override
  String get careCancelFailed =>
      'અમે આ રદ કરી શક્યા નથી. થોડી વારમાં ફરી પ્રયાસ કરો.';

  @override
  String careCancelDone(String name) {
    return 'એપોઇન્ટમેન્ટ રદ થઈ. $name ને જાણ કરવામાં આવી છે.';
  }

  @override
  String careAppointmentsWebSubtitle(int minutes) {
    return 'દરેક કન્સલ્ટેશનના $minutes મિનિટ પહેલાં જોડાઈ શકાય છે. દરેક પ્રોફેશનલ શું જોઈ શકે તે તમે નક્કી કરો છો.';
  }

  @override
  String get careCarePlan => 'કેર પ્લાન';

  @override
  String get careAppointmentNotFoundBodyWeb =>
      'કદાચ તે ખસેડવામાં આવી છે અથવા દૂર કરવામાં આવી છે. તમારી બીજી એપોઇન્ટમેન્ટ નીચે છે.';

  @override
  String get careBook => 'બુક કરો';

  @override
  String get careBackToProfile => 'પ્રોફાઇલ પર પાછા જાઓ';

  @override
  String get careBack => 'પાછા';

  @override
  String get careYourBooking => 'તમારું બુકિંગ';

  @override
  String get careSummaryWhen => 'ક્યારે';

  @override
  String get careNotChosenYet => 'હજી પસંદ કર્યું નથી';

  @override
  String get careSummaryConsultation => 'કન્સલ્ટેશન';

  @override
  String get careSummarySharing => 'શેરિંગ';

  @override
  String get careFindWebSubtitle =>
      'સાયકિયાટ્રિસ્ટ, સાયકોલોજિસ્ટ અને કાઉન્સેલર, દરેક વેરિફાઇડ. દરેક પ્રોફાઇલ જણાવે છે કે તે પ્રોફેશનલ શું કરી શકે અને શું નહીં.';

  @override
  String careFiltersCount(int count) {
    return 'ફિલ્ટર · $count';
  }

  @override
  String carePreviewOf(String name) {
    return '$name નું પ્રિવ્યૂ';
  }

  @override
  String careFeeMinutes(String fee, int minutes) {
    return '$fee · $minutes મિનિટ';
  }

  @override
  String get careViewFullProfile => 'પૂરી પ્રોફાઇલ જુઓ';

  @override
  String get careNoPlanTitle => 'હજી કોઈ કેર પ્લાન નથી';

  @override
  String get careNoPlanBody =>
      'કન્સલ્ટેશન પછી, સાયકિયાટ્રિસ્ટ કે સાયકોલોજિસ્ટ અહીં તમારી સાથે પ્લાન શેર કરી શકે છે.';

  @override
  String carePlanWebSubtitle(String name) {
    return '$name દ્વારા લખાયેલ. ફક્ત વાંચવા માટે: Mettafy તમને તેનું પાલન કરવામાં મદદ કરે છે, અને તેને ક્યારેય બદલતું નથી.';
  }

  @override
  String get careWrittenByClinician => 'તમારા ક્લિનિશિયન દ્વારા લખાયેલ';

  @override
  String get careReadOnly => 'ફક્ત વાંચવા માટે';

  @override
  String careKindUpdated(String kind, String date) {
    return '$kind · $date એ અપડેટ થયો';
  }

  @override
  String careOnlyAuthorCanChange(String name) {
    return 'ફક્ત $name જ આ પ્લાન બદલી શકે છે. Mettafy અને AI સાથી તમને તેની યાદ અપાવી શકે છે, પણ તેને ક્યારેય બદલતા નથી.';
  }

  @override
  String get careThePlan => 'પ્લાન';

  @override
  String careInAuthorsWords(String name) {
    return '$name ના શબ્દોમાં';
  }

  @override
  String get careGoalsFourWeeks => 'આગામી ચાર અઠવાડિયાના લક્ષ્યો';

  @override
  String get careFollowUpTasks => 'ફોલો-અપ કાર્યો';

  @override
  String careTasksDoneOf(int done, int total) {
    return 'તમારા $total માંથી $done પૂર્ણ';
  }

  @override
  String careTaskMineSemantics(String title, String due, String done) {
    String _temp0 = intl.Intl.selectLogic(done, {
      'true': ', પૂર્ણ',
      'other': '',
    });
    return '$title, તમારા માટે, $due$_temp0';
  }

  @override
  String careTaskYouDue(String due) {
    return 'તમે · $due';
  }

  @override
  String careOpenTask(String title) {
    return '$title ખોલો';
  }

  @override
  String careTaskTheirsSemantics(String title, String name, String due) {
    return '$title, $name માટે, $due';
  }

  @override
  String careTaskNameDue(String name, String due) {
    return '$name · $due';
  }

  @override
  String get careTickingNote =>
      'કાર્ય પર ટિક કરવાથી તમારી પ્રગતિ નોંધાય છે. તેનાથી પ્લાન બદલાતો નથી.';

  @override
  String get careNextReview => 'આગામી સમીક્ષા';

  @override
  String careReviewNotBooked(String when) {
    return '$when · હજી બુક નથી';
  }

  @override
  String careBookedFor(String when) {
    return '$when માટે બુક થયેલ';
  }

  @override
  String get careFindATime => 'સમય શોધો';

  @override
  String get careBetweenSessions => 'સેશનની વચ્ચે';

  @override
  String get careHelpNow => 'હમણાં મદદ';

  @override
  String get careQuestionsAboutPlan =>
      'પ્લાન વિશે પ્રશ્નો છે? તે તમારા આગામી કન્સલ્ટેશનમાં પૂછો.';

  @override
  String get careLeaveConsultationTitle => 'કન્સલ્ટેશન છોડવું છે?';

  @override
  String careLeaveConsultationBody(String time) {
    return 'તમે $time સુધી તમારી એપોઇન્ટમેન્ટમાંથી ફરી જોડાઈ શકો છો.';
  }

  @override
  String get careStay => 'રહો';

  @override
  String get careLeave => 'છોડો';

  @override
  String get careYourCameraPreview => 'તમારા કૅમેરાનું પ્રિવ્યૂ';

  @override
  String get careCameraNotAvailable => 'કૅમેરા ઉપલબ્ધ નથી';

  @override
  String get careStartingCamera => 'તમારો કૅમેરા શરૂ થઈ રહ્યો છે…';

  @override
  String get careCameraIsOff => 'કૅમેરા બંધ છે';

  @override
  String get careCouldntConnect => 'અમે તમને કનેક્ટ કરી શક્યા નથી';

  @override
  String get careCameraNotWorkingTitle => 'તમારો કૅમેરા કામ કરતો નથી';

  @override
  String careCameraNotWorkingBody(String name) {
    return 'તમે તે ઠીક કરો ત્યાં સુધી ફક્ત ઑડિયો સાથે જોડાઈ શકો છો. $name ને જણાવવામાં આવશે કે તમે ઑડિયો પર છો.';
  }

  @override
  String get careCheckCameraMic => 'તમારો કૅમેરા અને માઇક્રોફોન તપાસો';

  @override
  String get careReadyToJoin => 'જોડાવા તૈયાર છો?';

  @override
  String get careDeviceCheckNote =>
      'કંઈ રેકોર્ડ કે મોકલવામાં આવતું નથી. આ ફક્ત તમારા ડિવાઇસ તપાસે છે.';

  @override
  String careReadyToJoinBody(String when, String name) {
    return '$name સાથે $when. સેશન ક્યારેય રેકોર્ડ થતા નથી.';
  }

  @override
  String get careMicPickingUp => 'માઇક્રોફોન અવાજ પકડી રહ્યો છે';

  @override
  String get careMicIsOff => 'માઇક્રોફોન બંધ છે';

  @override
  String get careMuteMic => 'માઇક્રોફોન મ્યૂટ કરો';

  @override
  String get careUnmuteMic => 'માઇક્રોફોન અનમ્યૂટ કરો';

  @override
  String get careTurnCameraOff => 'કૅમેરા બંધ કરો';

  @override
  String get careTurnCameraOn => 'કૅમેરા ચાલુ કરો';

  @override
  String get careJoinWithAudio => 'ઑડિયો સાથે જોડાઓ';

  @override
  String get careTestCameraAgain => 'કૅમેરા ફરી તપાસો';

  @override
  String get careEverythingWorks => 'બધું બરાબર ચાલે છે';

  @override
  String get careMyCameraNotWorking => 'મારો કૅમેરા કામ કરતો નથી';

  @override
  String get careClose => 'બંધ કરો';

  @override
  String get careDeviceCheck => 'ડિવાઇસ તપાસ';

  @override
  String get careVideoConsultation => 'વીડિયો કન્સલ્ટેશન';

  @override
  String get careNetGood => 'સારું કનેક્શન';

  @override
  String get careNetWeak => 'નબળું કનેક્શન';

  @override
  String get careNetReconnecting => 'ફરી કનેક્ટ થઈ રહ્યું છે';

  @override
  String carePrivateSessionElapsed(String clock) {
    return 'ખાનગી સેશન, $clock વીત્યા';
  }

  @override
  String get carePrivateSession => 'ખાનગી સેશન';

  @override
  String carePrivateClock(String clock) {
    return 'ખાનગી · $clock';
  }

  @override
  String get carePrivate => 'ખાનગી';

  @override
  String careNetSemantics(String status) {
    return '$status. કનેક્શનની વિગતો';
  }

  @override
  String careVideoOf(String name) {
    return '$name નો વીડિયો';
  }

  @override
  String carePeerLeft(String name) {
    return '$name કૉલ છોડી ગયા છે';
  }

  @override
  String carePeerTold(String name) {
    return '$name ને જણાવવામાં આવ્યું છે કે તમે અહીં છો';
  }

  @override
  String get careConnecting => 'કનેક્ટ થઈ રહ્યું છે…';

  @override
  String carePeerMutedCamOff(String name) {
    return '$name મ્યૂટ છે · કૅમેરા બંધ';
  }

  @override
  String get careCameraOff => 'કૅમેરા બંધ';

  @override
  String careStayHereRejoin(String name, String time) {
    return 'અહીં જ રહો: $name $time સુધી ફરી જોડાઈ શકે છે.';
  }

  @override
  String careWaitingRoom(String name, String time) {
    return 'તમે વેઇટિંગ રૂમમાં છો. $name તમને $time વાગ્યે અંદર લેશે.';
  }

  @override
  String get careYourCameraIsOff => 'તમારો કૅમેરા બંધ છે';

  @override
  String get careYou => 'તમે';

  @override
  String get careYouAreMuted => 'તમે મ્યૂટ છો';

  @override
  String get careCloseChat => 'ચેટ બંધ કરો';

  @override
  String get careOpenChat => 'ચેટ ખોલો';

  @override
  String get careLeaveConsultation => 'કન્સલ્ટેશન છોડો';

  @override
  String get careLeaveWaitingRoom => 'વેઇટિંગ રૂમ છોડો';

  @override
  String get careSlowConnectionTitle => 'કનેક્શન ધીમું છે';

  @override
  String get careSlowConnectionBody =>
      'વીડિયો અટકી શકે છે. નબળા કનેક્શન પર ફક્ત ઑડિયો સારું ચાલે છે.';

  @override
  String get careAudioOnly => 'ફક્ત ઑડિયો';

  @override
  String get careOnAudio => 'ઑડિયો પર';

  @override
  String get careConnectionProblem => 'કનેક્શનમાં સમસ્યા';

  @override
  String careChatNotReady(String name) {
    return '$name જોડાય તેના થોડા સમય પછી ચેટ કનેક્ટ થાય છે. થોડી વારમાં ફરી પ્રયાસ કરો.';
  }

  @override
  String get careConnection => 'કનેક્શન';

  @override
  String get careNetGoodBody =>
      'તમારું કનેક્શન સારું છે. વીડિયો અને ઑડિયો સ્પષ્ટ હોવા જોઈએ.';

  @override
  String get careNetWeakBody =>
      'તમારું કનેક્શન ધીમું છે. વીડિયો અટકી શકે છે; ફક્ત ઑડિયો પર જવાથી સામાન્ય રીતે મદદ મળે છે.';

  @override
  String get careNetReconnectingBody =>
      'થોડી ક્ષણ માટે કનેક્શન તૂટી ગયું હતું અને અમે ફરી કનેક્ટ કરી રહ્યા છીએ.';

  @override
  String get careSwitchToAudio => 'ફક્ત ઑડિયો પર જાઓ';

  @override
  String get careTurnVideoOn => 'વીડિયો ફરી ચાલુ કરો';

  @override
  String get careReconnectingEllipsis => 'ફરી કનેક્ટ થઈ રહ્યું છે…';

  @override
  String get careReconnectingBody =>
      'તમે હજી સેશનમાં છો. આમાં સામાન્ય રીતે થોડી સેકન્ડ લાગે છે; ગુમાવેલો સમય ગણવામાં આવતો નથી.';

  @override
  String get careLeaveInstead => 'તેના બદલે છોડો';

  @override
  String careFeedbackTitle(String name) {
    return '$name સાથે તમારું સેશન કેવું રહ્યું?';
  }

  @override
  String careFeedbackIntro(String name) {
    return 'તમારો જવાબ Mettafy ને જાય છે, $name ને તમારા નામ સાથે નહીં.';
  }

  @override
  String get careFeedbackRatingGroup => 'સેશન કેવું રહ્યું';

  @override
  String get careFeedbackCommentLabel => 'તમે અમને કંઈ જણાવવા માંગો છો?';

  @override
  String get careOptional => 'વૈકલ્પિક';

  @override
  String careFollowUpSuggested(String name) {
    return '$name એ બે અઠવાડિયામાં ફોલો-અપ સૂચવ્યું છે';
  }

  @override
  String get careCarePlanUnderAppointments =>
      'તમારો કેર પ્લાન એપોઇન્ટમેન્ટ હેઠળ છે';

  @override
  String get careConcernSemantics =>
      'કંઈક ખોટું લાગ્યું. કેર ટીમ મારો સંપર્ક કરે';

  @override
  String get careConcernTitle => 'કંઈક ખોટું લાગ્યું';

  @override
  String careConcernBody(String name) {
    return 'Mettafy ની કેર ટીમ તમારો ખાનગી રીતે સંપર્ક કરશે. $name ને જણાવવામાં આવતું નથી કે આ કોણે ઉઠાવ્યું.';
  }

  @override
  String get careSendFeedback => 'પ્રતિસાદ મોકલો';

  @override
  String get careThankYou => 'આભાર';

  @override
  String get careFeedbackThanksConcern =>
      'અમને તમારો પ્રતિસાદ મળ્યો છે. કેર ટીમમાંથી કોઈ એક કામકાજના દિવસમાં તમારો સંપર્ક કરશે.';

  @override
  String get careFeedbackThanks =>
      'તમારો પ્રતિસાદ Mettafy પરની સંભાળને સુરક્ષિત અને ઉપયોગી રાખવામાં મદદ કરે છે.';

  @override
  String get careViewCarePlan => 'કેર પ્લાન જુઓ';

  @override
  String get careSkip => 'છોડો';

  @override
  String get careSkipFeedback => 'પ્રતિસાદ છોડો';

  @override
  String get commonLoading => 'લોડ થઈ રહ્યું છે';

  @override
  String get commonLoadFailedTitle => 'અમે આ લોડ કરી શક્યા નહીં';

  @override
  String get commonLoadFailedBody => 'તમારું કનેક્શન તપાસો અને ફરી પ્રયાસ કરો.';

  @override
  String get commonRetry => 'ફરી પ્રયાસ કરો';

  @override
  String get commonClose => 'બંધ કરો';

  @override
  String get commonCancel => 'રદ કરો';

  @override
  String get commonConfirm => 'પુષ્ટિ કરો';

  @override
  String get commonCompanionTyping => 'સાથી લખી રહ્યું છે';

  @override
  String get commonScreenBeingBuilt => 'આ સ્ક્રીન હજી બની રહી છે.';

  @override
  String commonNumberCopied(String number) {
    return '$number કૉપિ થયો. તમારા ફોન પરથી કૉલ કરો.';
  }

  @override
  String commonNamedNumberCopied(String name, String number) {
    return '$name · $number કૉપિ થયો. તમારા ફોન પરથી કૉલ કરો.';
  }

  @override
  String get commonMoodPrompt => 'અત્યારે તમે કેમ છો?';

  @override
  String get commonGetHelpNow => 'હમણાં મદદ મેળવો';

  @override
  String get shellNotFoundGoStart => 'શરૂઆત પર જાઓ';

  @override
  String get shellNotFoundBackWorkspace => 'તમારા વર્કસ્પેસ પર પાછા જાઓ';

  @override
  String get shellNotFoundBackAdmin => 'એડમિન ઓવરવ્યૂ પર પાછા જાઓ';

  @override
  String get shellNotFoundBackHome => 'હોમ પર પાછા જાઓ';

  @override
  String get shellNotFoundTitle => 'અમને એ પેજ મળ્યું નહીં';

  @override
  String get shellNotFoundBody =>
      'લિંક જૂની અથવા ખોટી લખાયેલી હોઈ શકે. તમે સેવ કરેલી કોઈ વસ્તુને અસર થઈ નથી.';

  @override
  String get shellOpenCompanion => 'AI સાથી ખોલો';

  @override
  String get commonCategoryYoga => 'યોગ';

  @override
  String get commonCategoryYogaLong => 'યોગ અને હળવી હલનચલન';

  @override
  String get commonCategoryMeditation => 'ધ્યાન';

  @override
  String get commonCategoryBreathing => 'શ્વાસ';

  @override
  String get commonCategorySleep => 'ઊંઘ';

  @override
  String get commonCategorySleepLong => 'ઊંઘમાં સહાય';

  @override
  String get commonCategoryStress => 'તણાવ';

  @override
  String get commonCategoryStressLong => 'તણાવ પર કાબૂ';

  @override
  String get commonCategoryActivation => 'સક્રિયતા';

  @override
  String get commonCategoryActivationLong => 'વર્તણૂકીય સક્રિયતા';

  @override
  String get commonCategoryReflection => 'ચિંતન';

  @override
  String get commonCategoryReflectionLong => 'ચિંતન અને જર્નલિંગ';

  @override
  String get commonCategoryLearning => 'શીખવું';

  @override
  String get commonCategoryLearningLong => 'જીવનશૈલી વિશે જાણકારી';

  @override
  String get commonSlotMorning => 'સવાર';

  @override
  String get commonSlotMidday => 'બપોર';

  @override
  String get commonSlotAfternoon => 'બપોર પછી';

  @override
  String get commonSlotEvening => 'સાંજ';

  @override
  String get commonSlotBeforeSleep => 'સૂતાં પહેલાં';

  @override
  String get commonFormatVideo => 'વીડિયો';

  @override
  String get commonFormatAudioTranscript => 'લખાણ સાથે ઑડિયો';

  @override
  String get commonFormatGuided => 'માર્ગદર્શિત';

  @override
  String commonActivityMeta(int minutes, String format) {
    return '$minutes મિનિટ · $format';
  }

  @override
  String get commonProPsychiatrist => 'સાઇકિયાટ્રિસ્ટ';

  @override
  String get commonProPsychiatristScope =>
      'મૂલ્યાંકન, નિદાન કરી શકે અને દવા લખી શકે.';

  @override
  String get commonProClinicalPsychologist => 'ક્લિનિકલ સાયકોલૉજિસ્ટ';

  @override
  String get commonProClinicalPsychologistScope =>
      'મૂલ્યાંકન કરી શકે અને સાયકોલૉજિકલ થેરાપી આપી શકે.';

  @override
  String get commonProCounsellingPsychologist => 'કાઉન્સેલિંગ સાયકોલૉજિસ્ટ';

  @override
  String get commonProCounsellingPsychologistScope =>
      'વાતચીત દ્વારા થેરાપી અને વ્યવસ્થિત સહાય.';

  @override
  String get commonProCounsellor => 'કાઉન્સેલર';

  @override
  String get commonProCounsellorScope =>
      'રોજબરોજની મુશ્કેલીઓ માટે વાતચીત દ્વારા સહાય.';

  @override
  String commonProTitle(String kind, String credentials) {
    return '$kind · $credentials';
  }

  @override
  String get commonModeVideo => 'વીડિયો';

  @override
  String get commonModeAudio => 'ઑડિયો';

  @override
  String get commonModeInPerson => 'રૂબરૂ';

  @override
  String get commonModeChat => 'ચેટ';

  @override
  String get commonMoodRough => 'ખૂબ ખરાબ';

  @override
  String get commonMoodLow => 'ઉદાસ';

  @override
  String get commonMoodOkay => 'ઠીક';

  @override
  String get commonMoodGood => 'સારું';

  @override
  String get commonMoodGreat => 'ખૂબ સરસ';

  @override
  String get commonBandTypical => 'સામાન્ય રેન્જ';

  @override
  String get commonBandMild => 'થોડાં લક્ષણો';

  @override
  String get commonBandElevated => 'વધુ ધ્યાનથી જોવા જેવું';

  @override
  String get shellNavHome => 'હોમ';

  @override
  String get shellNavExplore => 'શોધો';

  @override
  String get shellNavAssess => 'મૂલ્યાંકન';

  @override
  String get shellNavInsights => 'આંતરદૃષ્ટિ';

  @override
  String get shellNavProfile => 'પ્રોફાઇલ';

  @override
  String get shellNavMyWellness => 'મારી સુખાકારી';

  @override
  String get shellNavAssessments => 'મૂલ્યાંકનો';

  @override
  String get shellNavAiCompanion => 'AI સાથી';

  @override
  String get shellNavDailyRoutine => 'દૈનિક દિનચર્યા';

  @override
  String get shellNavYogaMeditation => 'યોગ અને ધ્યાન';

  @override
  String get shellNavBreathing => 'શ્વાસ';

  @override
  String get shellNavSleepStress => 'ઊંઘ અને તણાવ';

  @override
  String get shellNavProgressInsights => 'પ્રગતિ અને આંતરદૃષ્ટિ';

  @override
  String get shellNavFindProfessional => 'પ્રોફેશનલ શોધો';

  @override
  String get shellNavAppointments => 'એપોઇન્ટમેન્ટ્સ';

  @override
  String get shellNavResources => 'સંસાધનો';

  @override
  String get shellNavSettings => 'સેટિંગ્સ';

  @override
  String get shellNavOverview => 'ઓવરવ્યૂ';

  @override
  String get shellNavMyClients => 'મારા ક્લાયન્ટ્સ';

  @override
  String get shellNavClientInsights => 'ક્લાયન્ટ આંતરદૃષ્ટિ';

  @override
  String get shellNavClinicalNotes => 'ક્લિનિકલ નોંધો';

  @override
  String get shellNavCarePlans => 'કેર પ્લાન';

  @override
  String get shellNavMessages => 'મેસેજ';

  @override
  String get shellNavAvailability => 'ઉપલબ્ધતા';

  @override
  String get shellNavReports => 'રિપોર્ટ્સ';

  @override
  String get shellNavUsers => 'યુઝર્સ';

  @override
  String get shellNavProfessionals => 'પ્રોફેશનલ્સ';

  @override
  String get shellNavClinicalContent => 'ક્લિનિકલ કન્ટેન્ટ';

  @override
  String get shellNavAssessmentInstruments => 'મૂલ્યાંકન સાધનો';

  @override
  String get shellNavWellnessLibrary => 'વેલનેસ લાઇબ્રેરી';

  @override
  String get shellNavAiGovernance => 'AI ગવર્નન્સ';

  @override
  String get shellNavSafetyEvents => 'સલામતી ઘટનાઓ';

  @override
  String get shellNavSubscriptions => 'સબ્સ્ક્રિપ્શન્સ';

  @override
  String get shellNavPayments => 'ચુકવણીઓ';

  @override
  String get shellNavAnalytics => 'એનાલિટિક્સ';

  @override
  String get shellNavAuditLogs => 'ઑડિટ લૉગ્સ';

  @override
  String get shellNavPrimary => 'મુખ્ય';

  @override
  String get shellNavMain => 'મુખ્ય મેનૂ';

  @override
  String get shellSearchHint => 'સેશન, પરિણામો, લોકો શોધો';

  @override
  String get shellSearchHintAdmin => 'લોકો, કન્ટેન્ટ, ઘટનાઓ શોધો';

  @override
  String get shellSearchHintPro => 'ક્લાયન્ટ્સ, નોંધો, એપોઇન્ટમેન્ટ્સ શોધો';

  @override
  String get shellSwitchTheme => 'થીમ બદલો';

  @override
  String get shellNotifications => 'નોટિફિકેશન્સ';

  @override
  String get shellYourProfile => 'તમારી પ્રોફાઇલ';

  @override
  String get shellUrgentHelp => 'તાત્કાલિક મદદ';

  @override
  String get shellRoleAdmin => 'એડમિન';

  @override
  String get shellRoleProfessional => 'પ્રોફેશનલ';

  @override
  String get commonSignOut => 'સાઇન આઉટ';

  @override
  String get apiOffline => 'તમે ઑફલાઇન છો અથવા સર્વર સુધી પહોંચી શકાતું નથી.';

  @override
  String get apiTimeout =>
      'આમાં સામાન્ય કરતાં વધુ સમય લાગી રહ્યો છે. થોડી વાર પછી ફરી પ્રયાસ કરો.';

  @override
  String get apiForbidden => 'તમને આનો ઍક્સેસ નથી.';

  @override
  String get apiNotFound => 'અમને એ મળ્યું નહીં.';

  @override
  String get apiServerError =>
      'અમારી બાજુએ કંઈક ખોટું થયું. થોડી વાર પછી ફરી પ્રયાસ કરો.';

  @override
  String get apiGenericError => 'કંઈક ખોટું થયું. ફરી પ્રયાસ કરો.';

  @override
  String get flagCompanionPausedTitle => 'AI સાથી થોભાવ્યું છે';

  @override
  String get flagCompanionPausedBody =>
      'અમે થોડા સમય માટે સાથીને થોભાવ્યું છે. તમારી વાતચીતો સુરક્ષિત છે. શ્વાસ, અભ્યાસ અને ચેક-ઇન બધું હજી કામ કરે છે.';

  @override
  String get flagCapturePausedTitle => 'વીડિયો ચેક-ઇન થોભાવ્યાં છે';

  @override
  String get flagCapturePausedBody =>
      'અમે થોડા સમય માટે વીડિયો ચેક-ઇન થોભાવ્યાં છે. આજે લેખિત ચેક-ઇન પણ એટલું જ સારું કામ કરે છે.';

  @override
  String get flagVideoCallsPausedTitle => 'વીડિયો કન્સલ્ટેશન થોભાવ્યાં છે';

  @override
  String get flagVideoCallsPausedBody =>
      'અમે થોડા સમય માટે વીડિયો કન્સલ્ટેશન થોભાવ્યાં છે. તમારી એપોઇન્ટમેન્ટને અસર થઈ નથી: કેવી રીતે મળવું તે વિશે તમારા પ્રોફેશનલ તમારો સંપર્ક કરશે.';

  @override
  String get flagBookingPausedTitle => 'નવાં બુકિંગ થોભાવ્યાં છે';

  @override
  String get flagBookingPausedBody =>
      'અમે થોડા સમય માટે નવાં બુકિંગ થોભાવ્યાં છે. તમારી હાલની એપોઇન્ટમેન્ટ્સમાં કોઈ ફેરફાર નથી.';

  @override
  String flagPausedBody(String reason) {
    return '$reason\n\nજો તમને અત્યારે જ મદદની જરૂર હોય, તો સહાય હંમેશા ઉપલબ્ધ છે.';
  }

  @override
  String callChatWith(String name) {
    return '$name સાથે ચેટ કરો';
  }

  @override
  String get callChat => 'ચેટ';

  @override
  String get callCloseChat => 'ચેટ બંધ કરો';

  @override
  String callChatPrivacy(String name) {
    return 'આ મેસેજ ફક્ત તમે અને $name જ જુઓ છો. તે સેવ થતા નથી.';
  }

  @override
  String get callChatEmpty =>
      'જો કંઈક બોલવા કરતાં લખવું સહેલું હોય, તો અહીં લખો.';

  @override
  String get callWriteMessage => 'મેસેજ લખો';

  @override
  String get callSendMessage => 'મેસેજ મોકલો';

  @override
  String get callMicUnavailable =>
      'અમે તમારા માઇક્રોફોન સુધી પહોંચી શકતા નથી. બ્રાઉઝર અથવા ઍપને તેની પરવાનગી છે કે નહીં તે તપાસો, પછી ફરી પ્રયાસ કરો.';

  @override
  String get callStartFailed =>
      'અમે આ ડિવાઇસ પર કૉલ શરૂ કરી શક્યા નહીં. કૃપા કરીને ફરી જોડાવાનો પ્રયાસ કરો.';

  @override
  String get callConnectionLost =>
      'કનેક્શન તૂટી ગયું. બહાર નીકળીને ફરી જોડાઓ, અથવા તમારું ઇન્ટરનેટ તપાસો.';

  @override
  String get commonShowPassword => 'પાસવર્ડ બતાવો';

  @override
  String get commonHidePassword => 'પાસવર્ડ છુપાવો';

  @override
  String get commonSearch => 'શોધો';

  @override
  String get commonBack => 'પાછળ';

  @override
  String get commonBreadcrumb => 'બ્રેડક્રમ્બ';

  @override
  String commonRemoveItem(String item) {
    return '$item દૂર કરો';
  }

  @override
  String commonPositionOf(String position, String duration) {
    return '$duration માંથી $position';
  }

  @override
  String get commonAiCompanion => 'AI સાથી';

  @override
  String commonStepOf(int current, int total) {
    return '$total માંથી પગલું $current';
  }

  @override
  String get compSourceReviewed =>
      'Mettafy માટે લખાયેલી સુખાકારીની સામાન્ય માહિતી · તબીબી સલાહ નથી';

  @override
  String get compSourceFallback => 'સ્રોત';

  @override
  String get compTopicDifficultDay => 'એક મુશ્કેલ દિવસ';

  @override
  String get compTopicDifficultDayOpener =>
      'આજે કામ પર મારો દિવસ મુશ્કેલ રહ્યો.';

  @override
  String get compTopicSleep => 'ઊંઘમાં તકલીફ';

  @override
  String get compTopicSleepOpener => 'મને ઊંઘવામાં તકલીફ થાય છે.';

  @override
  String get compTopicWorry => 'એક ચિંતા જે જતી નથી';

  @override
  String get compTopicWorryOpener => 'એક ચિંતા છે જે મનમાંથી જતી જ નથી.';

  @override
  String get compTopicLow => 'મન ઉદાસ છે';

  @override
  String get compTopicLowOpener => 'મને ઉદાસી લાગે છે.';

  @override
  String get compTopicGood => 'કંઈક સારું થયું';

  @override
  String get compTopicGoodOpener => 'આજે કંઈક સારું થયું.';

  @override
  String get compTopicUnsure => 'ક્યાંથી શરૂ કરું ખબર નથી';

  @override
  String get compTopicUnsureOpener => 'મને ખબર નથી કે ક્યાંથી શરૂ કરું.';

  @override
  String get compPromptCantSwitchOff => 'આજે રાત્રે મન શાંત નથી થતું';

  @override
  String get compPromptPlanTomorrow => 'કાલનું આયોજન કરવામાં મદદ કરો';

  @override
  String get compPromptFeelingLow => 'મને થોડી ઉદાસી લાગે છે';

  @override
  String get compPromptTellMore => 'મને વધુ કહો';

  @override
  String get compPromptGuideMe => 'મને આમાં માર્ગદર્શન આપો';

  @override
  String get compPromptSomethingElse => 'કંઈક બીજું';

  @override
  String get compReflect1 => 'આજના દિવસને તમે થોડા શબ્દોમાં કેવી રીતે વર્ણવશો?';

  @override
  String get compReflect2 => 'આજની એવી કઈ એક વાત છે જે હજી પણ તમારા મનમાં છે?';

  @override
  String get compReflect3 => 'આવું અનુભવતા કોઈ મિત્રને તમે શું કહેશો?';

  @override
  String get compReflect4 => 'કાલે મદદરૂપ થાય એવી કઈ એક નાની વાત છે?';

  @override
  String get compMoodTense => 'તંગ';

  @override
  String get compMoodTired => 'થાકેલું';

  @override
  String get compMoodFlat => 'ઉત્સાહ વગરનું';

  @override
  String get compMoodRestless => 'બેચેન';

  @override
  String get compMoodHopeful => 'આશાવાદી';

  @override
  String get compMoodCalm => 'શાંત';

  @override
  String get compToday => 'આજે';

  @override
  String get compYesterday => 'ગઈકાલે';

  @override
  String get compConversationFallback => 'વાતચીત';

  @override
  String get compVoiceIdleTitle => 'તમે તૈયાર હો ત્યારે';

  @override
  String get compVoiceIdleCaption => 'તમે જે કહેવા માંગો છો તે નીચે લખો.';

  @override
  String get compVoiceMicUnavailable => 'બોલવાની સુવિધા હજી ઉપલબ્ધ નથી';

  @override
  String get compVoiceListeningTitle => 'સાંભળી રહ્યું છે';

  @override
  String get compVoiceListeningCaption => 'સાંભળી રહ્યું છે.';

  @override
  String get compVoiceProcessingTitle => 'વિચારી રહ્યું છે';

  @override
  String get compVoiceProcessingCaption => 'એક ક્ષણ.';

  @override
  String get compVoiceMute => 'માઇક્રોફોન મ્યૂટ કરો';

  @override
  String get compVoiceSpeakingTitle => 'બોલી રહ્યું છે';

  @override
  String get compVoiceSpeakingCaption => 'જવાબ અહીં કૅપ્શન તરીકે દેખાશે.';

  @override
  String get compVoiceInterrupt => 'વચ્ચે રોકીને બોલો';

  @override
  String get compVoiceMutedTitle => 'તમે મ્યૂટ છો';

  @override
  String get compVoiceMutedCaption =>
      'સાથી તમને સાંભળી શકતું નથી. અનમ્યૂટ કરવા માઇક્રોફોન પર ટૅપ કરો.';

  @override
  String get compVoiceUnmute => 'માઇક્રોફોન અનમ્યૂટ કરો';

  @override
  String get compVoiceErrorTitle => 'મને બરાબર સંભળાયું નહીં';

  @override
  String get compVoiceErrorCaption => 'ઑડિયોમાં સમસ્યા આવી. કંઈ ગુમાવ્યું નથી.';

  @override
  String get compVoiceTryAgain => 'ફરી પ્રયાસ કરો';

  @override
  String get compVoiceDisconnectedTitle => 'કનેક્શન તૂટી ગયું';

  @override
  String get compVoiceDisconnectedCaption =>
      'અત્યાર સુધીની તમારી વાતચીત સાચવેલી છે. તમે ફરી કનેક્ટ કરી શકો છો અથવા લખીને ચાલુ રાખી શકો છો.';

  @override
  String get compVoiceReconnect => 'ફરી કનેક્ટ કરો';

  @override
  String get compVoiceModeIdle => 'નિષ્ક્રિય';

  @override
  String get compVoiceModeListening => 'સાંભળે છે';

  @override
  String get compVoiceModeProcessing => 'પ્રક્રિયા ચાલુ';

  @override
  String get compVoiceModeSpeaking => 'બોલે છે';

  @override
  String get compVoiceModeMuted => 'મ્યૂટ';

  @override
  String get compVoiceModeError => 'ભૂલ';

  @override
  String get compVoiceModeDisconnected => 'ડિસ્કનેક્ટ';

  @override
  String get compVoiceTextOnlyNotice =>
      'બોલવાની સુવિધા હજી ચાલુ નથી. તમે જે કહેવા માંગો છો તે નીચે લખો; જવાબ કૅપ્શન તરીકે દેખાશે.';

  @override
  String get compVoiceGreeting =>
      'નમસ્તે. તમે તૈયાર હો ત્યારે મને કહો કે તમારા મનમાં શું છે.';

  @override
  String get compVoiceNeedsConsent =>
      'સાથીને પહેલાં AI વાપરવા માટે તમારી પરવાનગી જોઈએ. પરવાનગી આપવા માટે ‘તેના બદલે લખો’ પર ટૅપ કરો.';

  @override
  String get compVoiceNothingLost =>
      'કંઈ ગુમાવ્યું નથી. થોડી વારમાં ફરી પ્રયાસ કરો.';

  @override
  String get compSourceSheetTitle => 'સ્રોત';

  @override
  String get compExplainsTitle => 'સાથી સમજાવે છે, નિદાન કરતું નથી';

  @override
  String get compExplainsBody =>
      'જવાબો માન્ય સ્રોતોમાંથી લેવાય છે અને AI દ્વારા લખાય છે. ફક્ત લાયક નિષ્ણાત જ નિદાન કરી શકે અથવા સારવારની ભલામણ કરી શકે.';

  @override
  String get compUrgentHelp => 'તાત્કાલિક મદદ';

  @override
  String compUrgentBody(String crisisLine) {
    return 'જો તમે અસુરક્ષિત અનુભવો અથવા કટોકટીમાં હો, તો રાહ જોવાની જરૂર નથી. સ્થાનિક કટોકટી સેવાઓનો સંપર્ક કરો, અથવા $crisisLine પર કૉલ કરો. તેઓ દિવસ-રાત, મફત અને ગોપનીય રીતે જવાબ આપે છે.';
  }

  @override
  String get compUrgentAiNote =>
      'સાથી એક AI છે અને તમારા સુધી મદદ મોકલી શકતું નથી.';

  @override
  String get compOpenHelpNow => 'હમણાં મદદ ખોલો';

  @override
  String get compTalkToProfessional => 'નિષ્ણાત સાથે વાત કરો';

  @override
  String get compMenuTitle => 'વાતચીત અને ગોપનીયતા';

  @override
  String get compPrivateConversation => 'ખાનગી વાતચીત';

  @override
  String get compPrivateOn =>
      'ચાલુ: આ વાતચીત સાચવવામાં આવતી નથી અને કોઈ સારાંશ રાખવામાં આવતો નથી.';

  @override
  String get compPrivateOff =>
      'બંધ: તમારા ઇતિહાસમાં સચવાય છે, ફક્ત તમને દેખાય છે.';

  @override
  String get compConversationHistory => 'વાતચીતનો ઇતિહાસ';

  @override
  String get compNewConversation => 'નવી વાતચીત';

  @override
  String get compEndSummarise => 'પૂરી કરો અને સારાંશ બનાવો';

  @override
  String get compShownOnceDiscarded => 'એક વાર બતાવીને કાઢી નખાય છે';

  @override
  String get compDeleteThisConversation => 'આ વાતચીત ડિલીટ કરો';

  @override
  String get compConversationDeleted => 'વાતચીત ડિલીટ થઈ';

  @override
  String get compDeleteAllTitle => 'બધી વાતચીત ડિલીટ કરવી છે?';

  @override
  String get compDeleteOneTitle => 'આ વાતચીત ડિલીટ કરવી છે?';

  @override
  String get compDeleteAllBody =>
      'દરેક વાતચીત અને સારાંશ તમારા એકાઉન્ટમાંથી તરત જ દૂર થશે. આ પાછું લાવી શકાશે નહીં.';

  @override
  String get compDeleteOneBody =>
      'સંદેશા અને કોઈપણ સારાંશ તમારા એકાઉન્ટમાંથી તરત જ દૂર થશે. આ પાછું લાવી શકાશે નહીં.';

  @override
  String get compDeleteAll => 'બધું ડિલીટ કરો';

  @override
  String get compDelete => 'ડિલીટ કરો';

  @override
  String get compStopSharing => 'સારાંશ શેર કરવાનું બંધ કરો';

  @override
  String compShareWith(String name) {
    return '$name સાથે સારાંશ શેર કરો';
  }

  @override
  String get compYourProfessional => 'તમારા નિષ્ણાત';

  @override
  String get compSharedSubtitle =>
      'તમારા નિષ્ણાત આ સારાંશ જોઈ શકે છે, સંદેશા નહીં.';

  @override
  String get compShareSubtitle =>
      'ફક્ત સારાંશ શેર થાય છે, સંદેશા ક્યારેય નહીં.';

  @override
  String get compShareNeedsSummary =>
      'ફક્ત સાચવેલો સારાંશ જ શેર કરી શકાય. પહેલાં વાતચીત પૂરી કરીને સારાંશ બનાવો.';

  @override
  String get compSharingStopped => 'શેરિંગ બંધ કર્યું';

  @override
  String get compSummaryShared => 'સારાંશ શેર કર્યો';

  @override
  String get compDeleteConversation => 'વાતચીત ડિલીટ કરો';

  @override
  String get compPreviewStateTitle => 'સાથીની સ્થિતિનું પ્રીવ્યૂ';

  @override
  String get compPrevIntro => 'પરિચય';

  @override
  String get compPrevStreaming => 'આવી રહેલો જવાબ';

  @override
  String get compPrevStreamingDesc => 'ટાઇપિંગ ટપકાં, પછી શબ્દો આવે છે';

  @override
  String get compPrevFailed => 'જવાબ નિષ્ફળ';

  @override
  String get compPrevFailedDesc =>
      'ઑફલાઇન અથવા પ્રોવાઇડરની ભૂલ, ફરી પ્રયાસ સાથે';

  @override
  String get compPrevSafety => 'સલામતી સ્ક્રીન';

  @override
  String get compPrevSafetyDesc =>
      'કોઈ સંદેશામાં સલામતીની ચિંતા દેખાય ત્યારે બતાવાય છે';

  @override
  String get compPrevNewDesc => 'સૂચવેલા પ્રશ્નો સાથે ખાલી ચૅટ';

  @override
  String get compPrevPrivateDesc => 'ઇતિહાસમાં સાચવાતું નથી';

  @override
  String get compPrevTopics => 'સૂચવેલા વિષયો';

  @override
  String get compPrevReflectDesc => '4 પ્રશ્નો';

  @override
  String get compPrevSummaryDesc => 'સારાંશ, પ્રવૃત્તિ, રેફરલ';

  @override
  String get compClose => 'બંધ કરો';

  @override
  String get compOrbIntroLabel => 'સાથીનો ગોળો';

  @override
  String get compIntroTitle => 'તમારા સાથીને મળો';

  @override
  String get compIntroBody =>
      'એક AI જેની સાથે તમે મોટેથી વિચારી શકો. તે સાંભળે છે, જે સાંભળે તે તમને પાછું કહે છે અને આગળના નાના પગલાં સૂચવે છે.';

  @override
  String get compDiscAiLead => 'તે એક AI છે, ક્લિનિશિયન નથી.';

  @override
  String get compDiscAiBody =>
      'તે નિદાન કરી શકતું નથી, દવા લખી શકતું નથી કે તમારા નિષ્ણાતનો કેર પ્લાન બદલી શકતું નથી.';

  @override
  String get compDiscPrivateLead => 'વાતચીત ફક્ત તમારા માટે ખાનગી છે.';

  @override
  String get compDiscPrivateBody =>
      'તમે ઇચ્છો ત્યારે કોઈપણ એક અથવા બધી ડિલીટ કરી શકો છો.';

  @override
  String get compDiscUrgentLead => 'જો પરિસ્થિતિ તાત્કાલિક લાગે,';

  @override
  String get compDiscUrgentBody =>
      'તો તે તમને એવા લોકો તરફ દોરશે જે તરત મદદ કરી શકે.';

  @override
  String get compStartTalking => 'વાત શરૂ કરો';

  @override
  String get compUseVoice => 'તેના બદલે અવાજ વાપરો';

  @override
  String get compIntroConsent =>
      'શરૂ કરવાનો અર્થ છે કે તમે જે લખો કે બોલો તેને AI દ્વારા પ્રોસેસ કરવાની તમે મંજૂરી આપો છો. તમે ગમે ત્યારે ગોપનીયતામાં આ બંધ કરી શકો છો.';

  @override
  String get compStartConversation => 'વાતચીત શરૂ કરો';

  @override
  String get compWhatsOnMind => 'તમારા મનમાં શું છે?';

  @override
  String get compFollowGuide => 'અથવા કોઈ ગાઇડ અનુસરો';

  @override
  String get compGuidedReflection => 'માર્ગદર્શિત ચિંતન';

  @override
  String get compReflectMeta => '4 પ્રશ્નો · 5 મિનિટ';

  @override
  String get compMoodCheckIn => 'મૂડ ચેક-ઇન';

  @override
  String get compOneMin => '1 મિનિટ';

  @override
  String get compMoodQuestion => 'અત્યારે તમે કેવું અનુભવો છો?';

  @override
  String get compMoodWordsQuestion => 'કોઈ શબ્દો જે બંધબેસે?';

  @override
  String get compMoodNoteLabel => 'ઇચ્છો તો નોંધ ઉમેરો';

  @override
  String get compMoodNoteHint => 'આની પાછળ શું છે?';

  @override
  String get compMoodNoteHelper => 'આ ફક્ત તમે જ જોઈ શકો છો.';

  @override
  String get compSaveCheckIn => 'ચેક-ઇન સાચવો';

  @override
  String compMoodMessage(String mood) {
    return 'મૂડ ચેક-ઇન: $mood.';
  }

  @override
  String compMoodMessageWords(String mood, String words) {
    return 'મૂડ ચેક-ઇન: $mood. બંધબેસતા શબ્દો: $words.';
  }

  @override
  String get compCheckInSaved => 'ચેક-ઇન સાચવ્યું';

  @override
  String compReflectProgress(int current, int total) {
    return 'માર્ગદર્શિત ચિંતન · $total માંથી $current';
  }

  @override
  String compReflectProgressLabel(int current, int total) {
    return '$total માંથી પ્રશ્ન $current';
  }

  @override
  String get compFinish => 'પૂરું કરો';

  @override
  String get compCompanion => 'સાથી';

  @override
  String get compReflectNote => 'એક વાક્ય પૂરતું છે. કોઈ સાચો જવાબ નથી.';

  @override
  String get compReflectHint => 'ઇચ્છો તેટલું ઓછું કે વધુ લખો';

  @override
  String get compSayItInstead => 'તેના બદલે બોલીને કહો';

  @override
  String get compSkipThis => 'આ છોડી દો';

  @override
  String get compFinishReflection => 'ચિંતન પૂરું કરો';

  @override
  String get compNextPrompt => 'આગળનો પ્રશ્ન';

  @override
  String get compSummaryPrivateBody =>
      'આ સારાંશ એક વાર બતાવાય છે અને સાચવાતો નથી.';

  @override
  String get compSummaryWriting =>
      'ટૂંકો સારાંશ લખાઈ રહ્યો છે. AI Mettafyના પોતાના સર્વર પર ચાલે છે, તેથી આમાં એક મિનિટ સુધી લાગી શકે.';

  @override
  String get compSummaryErrorTitle => 'અમે સારાંશ લખી શક્યા નહીં';

  @override
  String get compNothingToSummarise => 'સારાંશ માટે હજી કંઈ નથી';

  @override
  String get compNothingToSummariseBody =>
      'પહેલાં સાથીને થોડું કહો, પછી અહીં પાછા આવો.';

  @override
  String get compBackToConversation => 'વાતચીત પર પાછા જાઓ';

  @override
  String get compThisConversation => 'આ વાતચીત';

  @override
  String get compRecommendedNext => 'હવે પછી માટે ભલામણ';

  @override
  String compActivityLine(String title, int minutes) {
    return '$title · $minutes મિનિટ';
  }

  @override
  String compActivityLineReason(String title, int minutes, String reason) {
    return '$title · $minutes મિનિટ · $reason';
  }

  @override
  String compMinutes(int minutes) {
    return '$minutes મિનિટ';
  }

  @override
  String compMinutesReason(int minutes, String reason) {
    return '$minutes મિનિટ · $reason';
  }

  @override
  String compActivitySuggested(int minutes) {
    return '$minutes મિનિટ · તમારા સાથીએ સૂચવ્યું';
  }

  @override
  String get compTalkPersonTitle => 'શું કોઈ વ્યક્તિ સાથે વાત કરવાથી મદદ મળશે?';

  @override
  String get compTalkPersonBody =>
      'જો આ વારંવાર પાછું આવતું હોય, તો મનોવૈજ્ઞાનિક અથવા કાઉન્સેલર તમારી સાથે તેના પર કામ કરી શકે. સાથી તેનું સ્થાન લઈ શકતું નથી.';

  @override
  String get compSeeProfessionals => 'નિષ્ણાતો જુઓ';

  @override
  String compSummaryLabelAi(String label) {
    return '$label. આ વાતચીતમાંથી AI દ્વારા લખાયેલું.';
  }

  @override
  String compSummaryLabelTemplate(String label) {
    return '$label. AI ઉપલબ્ધ ન હોવાથી નિશ્ચિત ટેમ્પ્લેટથી લખાયેલું.';
  }

  @override
  String compLabelSentence(String label) {
    return '$label.';
  }

  @override
  String get compSummariesDisclaimer =>
      'સારાંશ AI દ્વારા લખાય છે. તે ક્લિનિકલ મૂલ્યાંકન નથી.';

  @override
  String get compSessionSummary => 'સેશનનો સારાંશ';

  @override
  String get compAutomaticSummary => 'આપમેળે બનેલો સારાંશ';

  @override
  String get compAiSummary => 'AI સારાંશ';

  @override
  String get compSaveToInsights => 'આંતરદૃષ્ટિમાં સાચવો';

  @override
  String get compDone => 'થઈ ગયું';

  @override
  String get compSavedToInsights => 'આંતરદૃષ્ટિમાં સાચવ્યું';

  @override
  String compIdentitySemantics(String title) {
    return '$title. AI, ક્લિનિશિયન નથી.';
  }

  @override
  String get compOrbLabel => 'સાથીનો ગોળો';

  @override
  String get compPrivateAiNotClinician => 'ખાનગી · AI · ક્લિનિશિયન નથી';

  @override
  String get compAiNotClinician => 'AI · ક્લિનિશિયન નથી';

  @override
  String get compSources => 'સ્રોતો';

  @override
  String compSourceSemantics(String label) {
    return 'સ્રોત: $label. વિગતો ખોલે છે';
  }

  @override
  String get compNeedHelpTitle => 'અત્યારે મદદ જોઈએ છે?';

  @override
  String compNeedHelpBody(String crisisLine) {
    return 'જો તમે અસુરક્ષિત અનુભવો અથવા કટોકટીમાં હો, તો સ્થાનિક કટોકટી સેવાઓ અથવા $crisisLineનો સંપર્ક કરો. તેઓ દિવસ-રાત જવાબ આપે છે.';
  }

  @override
  String get compSafetyQuestion => 'શું તમે અત્યારે સુરક્ષિત છો?';

  @override
  String compSafetyBody(String crisisLine) {
    return 'તમારે આનો સામનો એકલા કરવાની જરૂર નથી. તાલીમ પામેલી વ્યક્તિ અત્યારે જ તમારી સાથે મફત અને ગોપનીય રીતે વાત કરી શકે છે: $crisisLine.';
  }

  @override
  String get compGetHelpNow => 'હમણાં મદદ મેળવો';

  @override
  String get compFindProfessional => 'નિષ્ણાત શોધો';

  @override
  String get compSafeForNow => 'હું અત્યારે સુરક્ષિત છું';

  @override
  String get compPrivateNotSaved => 'ખાનગી વાતચીત · ઇતિહાસમાં સાચવાતી નથી';

  @override
  String compPrivateToYou(String when) {
    return 'ફક્ત તમારા માટે · $when';
  }

  @override
  String compStartedAt(String day, String time) {
    return '$day, $time';
  }

  @override
  String get compThinking => 'સાથી વિચારી રહ્યું છે';

  @override
  String get compAiRestingTitle => 'AI અત્યારે આરામ કરી રહ્યું છે';

  @override
  String get compAiRestingBody =>
      'આ નિશ્ચિત જવાબ હતો, AI નો નહીં. તમારો સંદેશ સાચવેલો છે. એક-બે મિનિટમાં ફરી પ્રયાસ કરો.';

  @override
  String get compCouldNotReplyTitle => 'સાથી જવાબ આપી શક્યું નહીં';

  @override
  String get compCouldNotReplyBody =>
      'તમારો સંદેશ સાચવેલો છે. ફરી પ્રયાસ કરો, અથવા પછી પાછા આવો.';

  @override
  String get compRetry => 'ફરી પ્રયાસ કરો';

  @override
  String get compEmptyBody =>
      'લખો, અથવા અવાજ વાપરો. મદદ મળે તો નીચેથી શરૂઆતનો મુદ્દો પસંદ કરો.';

  @override
  String get compSafetyFirst => 'સલામતી પહેલાં';

  @override
  String get compFixedReply => 'નિશ્ચિત જવાબ · AI ઉપલબ્ધ ન હતું';

  @override
  String get compYouSaid => 'તમે કહ્યું';

  @override
  String get compCompanionSaid => 'સાથીએ કહ્યું';

  @override
  String get compConsentTitle => 'AI ને તમારા સંદેશા વાંચવાની મંજૂરી આપવી છે?';

  @override
  String get compConsentBody =>
      'તમે જે લખો તેને AI દ્વારા પ્રોસેસ કરવા માટે સાથીને તમારી પરવાનગી જોઈએ. તે Mettafyના પોતાના સર્વર પર ચાલે છે, ક્યારેય નિદાન માટે વપરાતું નથી, અને તમે ગમે ત્યારે ગોપનીયતામાં તેને બંધ કરી શકો છો.';

  @override
  String get compSaving => 'સાચવી રહ્યા છીએ…';

  @override
  String get compAllowContinue => 'મંજૂરી આપો અને આગળ વધો';

  @override
  String get compHelpNow => 'હમણાં મદદ';

  @override
  String get compMessageField => 'તમારા સાથીને સંદેશ લખો';

  @override
  String get compSwitchToVoice => 'અવાજ પર જાઓ';

  @override
  String get compShowWholeReply => 'આખો જવાબ બતાવો';

  @override
  String get compSend => 'મોકલો';

  @override
  String get compHistoryPrivacy =>
      'આ ફક્ત તમે જ જોઈ શકો છો. તમે કોઈ વાતચીતનો સારાંશ શેર કરો તો જ નિષ્ણાતો તે જોઈ શકે છે.';

  @override
  String get compConvoActions => 'આ વાતચીત ડિલીટ કે શેર કરો';

  @override
  String get compNoConversations => 'કોઈ વાતચીત નથી';

  @override
  String get compNoConversationsBody =>
      'તમે રાખેલી વાતચીત અહીં દેખાશે. ખાનગી વાતચીત ક્યારેય સાચવાતી નથી.';

  @override
  String get compAllDeleted => 'બધી વાતચીત ડિલીટ થઈ';

  @override
  String get compDeleteAllConversations => 'બધી વાતચીત ડિલીટ કરો';

  @override
  String get compNotSummarised => 'હજી સારાંશ નથી બન્યો';

  @override
  String get compNotSummarisedBody =>
      'ટૂંકો સારાંશ ઉમેરવા વાતચીત ખોલો અને ‘પૂરી કરો અને સારાંશ બનાવો’ પસંદ કરો.';

  @override
  String get compContinueConversation => 'વાતચીત ચાલુ રાખો';

  @override
  String get compHistoryLoadError => 'અમે તમારી વાતચીત લોડ કરી શક્યા નહીં';

  @override
  String get compCheckConnection => 'તમારું કનેક્શન તપાસો અને ફરી પ્રયાસ કરો.';

  @override
  String get compConversations => 'વાતચીત';

  @override
  String get compHistorySubtitle =>
      'તમે જે વિશે વાત કરી તેના સારાંશ. તમે ઇચ્છો ત્યારે કોઈપણ ડિલીટ કરી શકો છો.';

  @override
  String get compBackToChat => 'ચૅટ પર પાછા જાઓ';

  @override
  String get compVoicePreviewTitle => 'વૉઇસ મોડનું પ્રીવ્યૂ';

  @override
  String get compPreviewVoiceModes => 'વૉઇસ મોડ્સનું પ્રીવ્યૂ';

  @override
  String get compMinimiseVoice => 'વૉઇસ નાનું કરો';

  @override
  String get compVoiceSemantics => 'વૉઇસ. AI, ક્લિનિશિયન નથી.';

  @override
  String get compVoice => 'વૉઇસ';

  @override
  String get compCaptionsOn => 'કૅપ્શન ચાલુ';

  @override
  String get compCaptionsOff => 'કૅપ્શન બંધ';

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
    return 'હમણાં મદદ મેળવો · $crisisLine';
  }

  @override
  String get compVoiceTypeInstead => 'તેના બદલે લખો';

  @override
  String get compEndVoice => 'વૉઇસ વાતચીત પૂરી કરો';

  @override
  String get compTranscript => 'ટ્રાન્સક્રિપ્ટ';

  @override
  String get compTranscriptNote =>
      'આ વાતચીત સાથે સાચવેલું. ઑડિયો રાખવામાં આવતો નથી.';

  @override
  String get compYou => 'તમે';

  @override
  String get compTypeWhatYouWouldSay => 'તમે જે કહેવા માંગો છો તે લખો';

  @override
  String get compBackToHome => 'હોમ પર પાછા જાઓ';

  @override
  String get compAiCompanion => 'AI સાથી';

  @override
  String get compPreviewStates => 'સાથીની સ્થિતિઓનું પ્રીવ્યૂ';

  @override
  String get compAnAiNotClinician => 'એક AI, ક્લિનિશિયન નહીં';

  @override
  String get compPanelBody =>
      'તે સાંભળે છે અને આગળના નાના પગલાં સૂચવે છે. તે નિદાન કરી શકતું નથી, દવા લખી શકતું નથી કે તમારો કેર પ્લાન બદલી શકતું નથી. જવાબો સાથે તેમના સ્રોત દેખાય છે.';

  @override
  String get compGuides => 'ગાઇડ્સ';

  @override
  String get compSummaryOfConversation => 'આ વાતચીતનો AI સારાંશ';

  @override
  String get compSuggestedForYou => 'તમારા માટે સૂચવેલું';

  @override
  String get compPrivacy => 'ગોપનીયતા';

  @override
  String get compPrivateShort =>
      'ઇતિહાસમાં સાચવાતું નથી, કોઈ સારાંશ રખાતો નથી.';

  @override
  String get compWellbeingDisclaimer =>
      'Mettafy સુખાકારીમાં મદદ કરે છે. તે નિદાન કરતું નથી.';

  @override
  String get appTitle => 'Mettafy';

  @override
  String get languageIndianGroup => 'ભારતીય ભાષાઓ';

  @override
  String get languageGlobalGroup => 'અન્ય ભાષાઓ';

  @override
  String get languageCrisisTitle => 'કટોકટીની માહિતી સ્થાનિક જ રહે છે';

  @override
  String languageCrisisBody(String crisisLine) {
    return 'તમે કોઈ પણ ભાષા પસંદ કરો, હમણાં મદદમાં હંમેશા $crisisLine અને ભારતની કટોકટી સેવાઓ દેખાય છે.';
  }

  @override
  String get languageAiTitle => 'સાથી તમારી ભાષામાં વાત કરે છે';

  @override
  String get languageAiNote =>
      'સાથી તમે પસંદ કરેલી ભાષામાં જવાબ આપે છે. અમે તેને સુધારી રહ્યા છીએ ત્યાં સુધી કેટલાક જવાબો અંગ્રેજી કરતાં થોડા સાદા હોઈ શકે.';

  @override
  String get languageSaveFailed =>
      'આ ડિવાઇસ પર બદલાઈ ગયું. અમે તેને તમારા એકાઉન્ટમાં સેવ કરી શક્યા નહીં; આગલી વખતે ફરી પ્રયાસ થશે.';

  @override
  String engageWelcomeDay(int day, int total) {
    return '$totalમાંથી દિવસ $day';
  }

  @override
  String engageWelcomeProgress(int done, int total) {
    return '$totalમાંથી $done પૂર્ણ';
  }

  @override
  String get engageMilestoneThanks => 'આભાર';

  @override
  String get engageRecapSee => 'તમારી આંતરદૃષ્ટિ જુઓ';

  @override
  String get engageProgrammes => 'કાર્યક્રમો';

  @override
  String get engageProgrammesIntro =>
      'નક્કી દિવસો સુધી રોજ થોડી મિનિટ. તમારી ગતિએ આગળ વધો: તમે તૈયાર ન થાઓ ત્યાં સુધી દરેક દિવસ તમારી રાહ જુએ છે.';

  @override
  String get engageProgrammesExploreBody =>
      'ઊંઘ, શાંતિ અને તણાવ માટે માર્ગદર્શિત દિવસો.';

  @override
  String engageProgrammeMeta(int days, String minutes) {
    return '$days દિવસ · રોજ $minutes મિનિટ';
  }

  @override
  String get engageWhyCheck => 'તમારી તાજેતરની સુખાકારી તપાસ પરથી સૂચવેલ';

  @override
  String get engageWhyGoal => 'તમે પસંદ કરેલા લક્ષ્ય સાથે બંધબેસે છે';

  @override
  String get engageDraft => 'ડ્રાફ્ટ · ક્લિનિકલ સમીક્ષા હેઠળ';

  @override
  String get engageStart => 'કાર્યક્રમ શરૂ કરો';

  @override
  String get engageContinue => 'ચાલુ રાખો';

  @override
  String engageProgress(int done, int total) {
    return '$totalમાંથી $done દિવસ';
  }

  @override
  String engageDay(int n) {
    return 'દિવસ $n';
  }

  @override
  String get engageDayOpens => 'પાછલા દિવસ પછી ખૂલશે';

  @override
  String get engageOpenPractice => 'અભ્યાસ ખોલો';

  @override
  String get engageReflectOn => 'વિચારવા માટે';

  @override
  String engageMarkDone(int n) {
    return 'દિવસ $n પૂર્ણ કરો';
  }

  @override
  String engageDayDone(int n) {
    return 'દિવસ $n પૂર્ણ.';
  }

  @override
  String get engageFinished => 'પૂર્ણ થયું. જે મદદરૂપ લાગ્યું તે સાથે રાખો.';

  @override
  String get engageStartAgain => 'ફરી શરૂ કરો';

  @override
  String get engageLeave => 'આ કાર્યક્રમ બંધ કરો';

  @override
  String engageLeaveTitle(String title) {
    return '$title બંધ કરવો છે?';
  }

  @override
  String get engageLeaveBody => 'પછી ફરી શરૂ કરશો તો તે દિવસ 1થી શરૂ થશે.';

  @override
  String get engageLeaveYes => 'બંધ કરો';

  @override
  String engageSwitchTitle(String title) {
    return '$title શરૂ કરવો છે?';
  }

  @override
  String engageSwitchBody(String current) {
    return 'આનાથી $current બંધ થશે. એક સમયે એક જ કાર્યક્રમ રાખવાથી બધું હળવું રહે છે.';
  }

  @override
  String get engageSwitchYes => 'આ શરૂ કરો';

  @override
  String get engageTodayInProgramme => 'તમારા કાર્યક્રમમાં આજે';

  @override
  String engageTry(String title) {
    return '$title અજમાવો';
  }

  @override
  String get engageNotNow => 'હમણાં નહીં';

  @override
  String get engageNoProgrammes => 'હજી કોઈ કાર્યક્રમ નથી';

  @override
  String get engageNoProgrammesBody =>
      'સમીક્ષા પછી નવા કાર્યક્રમો અહીં દેખાશે.';

  @override
  String homeGoodMorning(String name) {
    return 'સુપ્રભાત, $name';
  }

  @override
  String homeGoodAfternoon(String name) {
    return 'નમસ્તે, $name';
  }

  @override
  String homeGoodEvening(String name) {
    return 'શુભ સાંજ, $name';
  }

  @override
  String homeWelcomeName(String name) {
    return 'સ્વાગત છે, $name';
  }

  @override
  String get homeGoodMorningPlain => 'સુપ્રભાત';

  @override
  String get homeGoodAfternoonPlain => 'નમસ્તે';

  @override
  String get homeGoodEveningPlain => 'શુભ સાંજ';

  @override
  String get homeWelcomePlain => 'સ્વાગત છે';

  @override
  String get homeNotifications => 'સૂચનાઓ';

  @override
  String get homeYourProfile => 'તમારી પ્રોફાઇલ';

  @override
  String get homeWebSubtitleNew =>
      'નાનાં પગલાં Mettafyને તમારું બનાવે છે. કોઈ પણ ક્રમમાં કરો.';

  @override
  String get homeWebSubtitle =>
      'આજે એક પ્રવૃત્તિ બાકી છે, અને ગુરુવારનું કન્સલ્ટેશન કન્ફર્મ છે.';

  @override
  String get homeDailyCheckIn => 'દૈનિક ચેક-ઇન';

  @override
  String get homeContinueRoutine => 'દિનચર્યા ચાલુ રાખો';

  @override
  String get homePreviewStates => 'હોમની સ્થિતિઓ જુઓ';

  @override
  String get homePreviewState => 'હોમની સ્થિતિ જુઓ';

  @override
  String get homeNotDiagnoseFooter =>
      'Mettafy સુખાકારીમાં સાથ આપે છે. તે નિદાન કરતું નથી.';

  @override
  String get homeSignInToContinue => 'ચાલુ રાખવા સાઇન ઇન કરો';

  @override
  String get homeLeadNewUser => 'નવા યુઝર';

  @override
  String get homeLeadReturning => 'પાછા આવેલા યુઝર';

  @override
  String get homeLeadIncomplete => 'અધૂરું મૂલ્યાંકન';

  @override
  String get homeLeadCompleted => 'પૂરું થયેલું મૂલ્યાંકન';

  @override
  String get homeLeadAppointment => 'આવનારી એપોઇન્ટમેન્ટ';

  @override
  String get homeLeadInactive => 'તાજેતરમાં કોઈ પ્રવૃત્તિ નથી';

  @override
  String get homeLeadReview => 'નિષ્ણાતની સલાહ સૂચવેલ';

  @override
  String homeCheckInsThisWeek(int count, int total) {
    return 'આ અઠવાડિયે $totalમાંથી $count ચેક-ઇન';
  }

  @override
  String get homeOverviewEyebrowWide => 'સુખાકારીની ઝલક · આ અઠવાડિયું';

  @override
  String get homeThisWeek => 'આ અઠવાડિયું';

  @override
  String get homeHeroTitle => 'વધુ શાંત સાંજ';

  @override
  String homeHeroBodyWide(int count, int days) {
    return 'છેલ્લા $days દિવસમાંથી $count દિવસ તમે ચેક-ઇન કર્યું, અને બે અઠવાડિયા પહેલાં કરતાં હવે શાંત થવામાં તમને ઓછો સમય લાગે છે.';
  }

  @override
  String homeHeroBody(int count, int days) {
    return 'છેલ્લા $days દિવસમાંથી $count દિવસ તમે ચેક-ઇન કર્યું, અને શાંત થવામાં તમને ઓછો સમય લાગે છે.';
  }

  @override
  String homeCountOfTotal(int count, int total) {
    return '$totalમાંથી $count';
  }

  @override
  String get homeStatCheckIns => 'ચેક-ઇન';

  @override
  String homeMinutes(int minutes) {
    return '$minutes મિનિટ';
  }

  @override
  String get homeStatPractice => 'અભ્યાસ';

  @override
  String get homeStatAverageSleep => 'સરેરાશ ઊંઘ';

  @override
  String get homeSeeInsights => 'આંતરદૃષ્ટિ જુઓ';

  @override
  String get homeFirstStepsTitle => 'આને તમારું બનાવવા ત્રણ નાનાં પગલાં';

  @override
  String get homeFirstStepsBody => 'કોઈ પણ ક્રમમાં કરો, અથવા પછી પાછા આવો.';

  @override
  String get homeFirstStepAccount => 'તમારું એકાઉન્ટ બનાવો';

  @override
  String get homeFirstStepCheck => 'સુખાકારી ચેક કરો';

  @override
  String get homeFirstStepBreathing => 'શ્વાસનો રીસેટ અજમાવો';

  @override
  String homeStepsDone(int done, int total) {
    return '$totalમાંથી $done પગલાં પૂરાં';
  }

  @override
  String get homeResumeCheckTitle => 'તમારો સુખાકારી ચેક ફરી શરૂ કરો';

  @override
  String homeResumeCheckProgress(int answered, int total, int minutes) {
    return '$totalમાંથી $answered જવાબ આપ્યા · લગભગ $minutes મિનિટ બાકી';
  }

  @override
  String homeAnswered(int answered, int total) {
    return '$totalમાંથી $answered જવાબ આપ્યા';
  }

  @override
  String get homeResumeCheckSaved =>
      'અત્યાર સુધીના તમારા જવાબો તમારા એકાઉન્ટમાં સેવ છે.';

  @override
  String get homeResume => 'ફરી શરૂ કરો';

  @override
  String get homeResultReadyTitle => 'તમારો સુખાકારી ચેક તૈયાર છે';

  @override
  String get homeCompletedToday => 'આજે પૂરું થયું';

  @override
  String get homeResultReadyBody =>
      'મોટા ભાગનાં ક્ષેત્રો સામાન્ય શ્રેણીમાં છે. ઊંઘ પર થોડું ધ્યાન આપવા જેવું છે.';

  @override
  String get homeScreeningNotDiagnosis =>
      'આ સ્ક્રીનિંગનું પરિણામ છે, નિદાન નથી.';

  @override
  String get homeViewResults => 'પરિણામ જુઓ';

  @override
  String get homeNoCatchUpTitle => 'કંઈ પૂરું કરવાની જરૂર નથી';

  @override
  String get homeNoCatchUpBody =>
      'થોડો સમય થઈ ગયો છે, અને એ બરાબર છે. કંઈ ગુમાવ્યું નથી. ફક્ત એક મિનિટથી શરૂઆત કરો.';

  @override
  String get homeOneMinuteReset => 'એક મિનિટનો રીસેટ';

  @override
  String get homeLighterPlan => 'હળવો પ્લાન';

  @override
  String get homeLighterPlanToast => 'આજે ફક્ત એક નાની પ્રવૃત્તિ છે';

  @override
  String get homeReviewTitle => 'નિષ્ણાતનો અભિપ્રાય મદદરૂપ થઈ શકે';

  @override
  String get homeReviewBody =>
      'તમારું તાજેતરનું સ્ક્રીનિંગ સૂચવે છે કે કોઈ લાયક નિષ્ણાત સાથે વાત કરવી સારી રહેશે. આ એક સૂચન છે, નિદાન નથી.';

  @override
  String get homeFindProfessional => 'નિષ્ણાત શોધો';

  @override
  String get homeNotNow => 'હમણાં નહીં';

  @override
  String get homeToday => 'આજે';

  @override
  String get homeTomorrow => 'આવતીકાલે';

  @override
  String homeInDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days દિવસમાં',
      one: '1 દિવસમાં',
    );
    return '$_temp0';
  }

  @override
  String homeAppointmentWhen(String when) {
    return 'એપોઇન્ટમેન્ટ · $when';
  }

  @override
  String homeVideoConsultation(int minutes) {
    return 'વિડિયો કન્સલ્ટેશન · $minutes મિનિટ';
  }

  @override
  String homeKindVideo(String kind, int minutes) {
    return '$kind · વિડિયો, $minutes મિનિટ';
  }

  @override
  String get homeDetails => 'વિગતો';

  @override
  String get homeReschedule => 'સમય બદલો';

  @override
  String get homeJoinOpens => 'શરૂ થવાના 10 મિનિટ પહેલાં જોડાઈ શકાશે.';

  @override
  String get homeAppointmentsEyebrow => 'એપોઇન્ટમેન્ટ';

  @override
  String get homeNothingBooked => 'કંઈ બુક નથી';

  @override
  String get homeNothingBookedBody =>
      'જ્યારે તમે કોઈ સાથે વાત કરવા માંગો, ત્યારે અહીં સમય શોધી શકો છો.';

  @override
  String get homeMoodQuestion => 'તમે અત્યારે કેમ છો?';

  @override
  String get homeTapToCheckIn => 'ચેક-ઇન કરવા ટૅપ કરો';

  @override
  String homeCheckInSavedMood(String mood) {
    return 'ચેક-ઇન સેવ થયું · $mood';
  }

  @override
  String get homeAddDetail => 'વિગત ઉમેરો';

  @override
  String get homeRoutineLoadError => 'તમારી દિનચર્યા લોડ ન થઈ';

  @override
  String get homeDailyPlan => 'દૈનિક પ્રવૃત્તિ પ્લાન';

  @override
  String get homeTodaysRoutine => 'આજની દિનચર્યા';

  @override
  String homeDoneCount(int done, int total) {
    return '$totalમાંથી $done પૂરાં';
  }

  @override
  String get homeSeeAll => 'બધું જુઓ';

  @override
  String get homeNothingPlanned => 'આજે કંઈ પ્લાન કરેલું નથી. આરામ પણ ગણાય છે.';

  @override
  String homeRoutineMeta(String slot, int minutes) {
    return '$slot · $minutes મિનિટ';
  }

  @override
  String homeRoutineMetaWeb(String slot, int minutes, String category) {
    return '$slot · $minutes મિનિટ · $category';
  }

  @override
  String homeRoutineRowLabel(String title, String meta) {
    return '$title, $meta';
  }

  @override
  String homeRoutineSkipped(String meta) {
    return '$meta · છોડી દીધું';
  }

  @override
  String get homeReplaceOrSkip => 'બદલો અથવા છોડો';

  @override
  String get homeNotTodayTitle => 'આજે નહીં?';

  @override
  String get homeSwapShorter => 'કંઈક ટૂંકું પસંદ કરો';

  @override
  String get homeSwappedToast => '3 મિનિટના ગ્રાઉન્ડિંગથી બદલ્યું';

  @override
  String get homeSkipKeepWeek => 'આજ માટે છોડો';

  @override
  String get homeSkippedToast => 'છોડી દીધું. આ બિલકુલ ઠીક છે.';

  @override
  String get homeTalkItThrough => 'વાત કરીને હળવા થાઓ';

  @override
  String get homeTalkPrompt => 'આ વિશે વાત કરવી છે?';

  @override
  String get homeAiCompanion => 'AI સાથી';

  @override
  String get homeHumanSupport => 'માણસનો સાથ';

  @override
  String get homeAiNotClinician => 'AI · ક્લિનિશિયન નથી';

  @override
  String get homeCompanionPrompt =>
      'મનમાં જે પણ હોય, તે વિશે અહીં તમારા પોતાના શબ્દોમાં વાત કરી શકો છો.';

  @override
  String get homeContinueConversation => 'વાતચીત ચાલુ રાખો';

  @override
  String get homeTalkByVoice => 'અવાજથી વાત કરો';

  @override
  String get homeMoodWeekFew =>
      'તમારું અઠવાડિયું આકાર લેતું જોવા થોડા વધુ દિવસ ચેક-ઇન કરો.';

  @override
  String get homeMoodWeekSteady => 'તમે ચેક-ઇન કર્યું એ દિવસોમાં સ્થિર રહ્યું.';

  @override
  String homeMoodWeekRange(String low, String high) {
    return '$lowના રોજ સૌથી ઓછું, $highના રોજ સૌથી વધુ.';
  }

  @override
  String get homeMoodMonthFew =>
      'થોડાં વધુ અઠવાડિયાંનાં ચેક-ઇનથી તમારો ટ્રેન્ડ દેખાશે.';

  @override
  String get homeMoodMonthUp => 'છેલ્લાં થોડાં અઠવાડિયાંમાં ધીમો સુધારો.';

  @override
  String get homeMoodMonthDown => 'થોડાં અઠવાડિયાં પહેલાં કરતાં થોડું ઓછું.';

  @override
  String get homeMoodMonthSteady => 'છેલ્લાં થોડાં અઠવાડિયાંમાં લગભગ સ્થિર.';

  @override
  String get homeMoodThisWeek => 'આ અઠવાડિયાનો મૂડ';

  @override
  String get homeMoodThisMonth => 'આ મહિનાનો મૂડ';

  @override
  String get homeRangeWeek => 'અઠવાડિયું';

  @override
  String get homeRangeMonth => 'મહિનો';

  @override
  String homeChartLabel(String title, String summary) {
    return '$title. $summary';
  }

  @override
  String get homeAssessmentSummary => 'મૂલ્યાંકનનો સારાંશ';

  @override
  String get homeMoodCheckTypical => 'મૂડ ચેક · સામાન્ય શ્રેણી';

  @override
  String get homeTodayScreening => 'આજે · સ્ક્રીનિંગ, નિદાન નહીં';

  @override
  String get homeResultTypicalLabel => 'પરિણામ સામાન્ય શ્રેણીમાં છે';

  @override
  String get homeWellbeingCheck => 'સુખાકારી ચેક';

  @override
  String get homeSleepThisWeek => 'આ અઠવાડિયાની ઊંઘ';

  @override
  String get homeSleep => 'ઊંઘ';

  @override
  String get homeAverage => 'સરેરાશ';

  @override
  String homeSleepChartLabel(String average) {
    return 'તમારાં ચેક-ઇન મુજબ આ અઠવાડિયે દરરોજ રાતની ઊંઘ. સરેરાશ $average.';
  }

  @override
  String homeSleepLongest(String day) {
    return 'તમારા ચેક-ઇનના જવાબો મુજબ $dayના રોજ સૌથી લાંબી.';
  }

  @override
  String get homeSleepEmpty =>
      'તમારી રાતો અહીં જોવા ચેક-ઇનમાં ઊંઘનો પ્રશ્ન જવાબ આપો.';

  @override
  String get homeSupportTitle => 'સાથ, જ્યારે તમે ઇચ્છો';

  @override
  String get homeSupportBody =>
      'આ અઠવાડિયે સમય ધરાવતા સાઇકિયાટ્રિસ્ટ, સાઇકોલોજિસ્ટ અને કાઉન્સેલર.';

  @override
  String get homeNeedHelpNow => 'અત્યારે જ મદદ જોઈએ છે?';

  @override
  String homeContactEmergency(String crisisLine) {
    return 'સ્થાનિક કટોકટી સેવાઓ અથવા $crisisLineનો સંપર્ક કરો.';
  }

  @override
  String get homeEyebrow => 'હોમ';

  @override
  String get homeCheckInSubtitle =>
      'તમે કેમ છો તે જોવા માટે એક મિનિટ. ફક્ત મૂડ જરૂરી છે; બાકી બધું વૈકલ્પિક છે.';

  @override
  String get homeCancel => 'રદ કરો';

  @override
  String get homeSaveCheckIn => 'ચેક-ઇન સેવ કરો';

  @override
  String get homeScaleEnergyQuestion => 'તમારી ઊર્જા કેવી છે?';

  @override
  String get homeEnergyLow => 'ઓછી';

  @override
  String get homeEnergySteady => 'સ્થિર';

  @override
  String get homeEnergyHigh => 'વધુ';

  @override
  String get homeScaleSleepQuestion => 'ગઈ રાતે તમારી ઊંઘ કેવી રહી?';

  @override
  String get homeSleepPoorly => 'ખરાબ';

  @override
  String get homeSleepLightly => 'કાચી';

  @override
  String get homeSleepOkay => 'ઠીક';

  @override
  String get homeSleepWell => 'સારી';

  @override
  String get homeScaleStressQuestion => 'આજે તમે કેટલો તણાવ અનુભવ્યો?';

  @override
  String get homeStressVeryLittle => 'બહુ ઓછો';

  @override
  String get homeStressSome => 'થોડો';

  @override
  String get homeStressQuiteALot => 'ઘણો';

  @override
  String get homeChooseOne => 'એક પસંદ કરો';

  @override
  String get homeOptional => 'વૈકલ્પિક';

  @override
  String get homeNoteLabel => 'કંઈ યાદ રાખવું છે? (વૈકલ્પિક)';

  @override
  String get homeNoteHint => 'આજ વિશે એક શબ્દ કે થોડી લીટીઓ';

  @override
  String get homeNoteHelper => 'આ નોંધ ફક્ત તમે જ જોઈ શકો છો.';

  @override
  String get homeCheckInPrivacy =>
      'ચેક-ઇન તમને સમય જતાં પેટર્ન ઓળખવામાં મદદ કરે છે. તે ફક્ત તમારા માટે ખાનગી છે અને નિદાન નથી. જે ઇચ્છો તે છોડી શકો છો.';

  @override
  String get homeSupportSheetTitle => 'તમારે આનો સામનો એકલા કરવાની જરૂર નથી';

  @override
  String get homeSupportSheetBody =>
      'તમારું ચેક-ઇન સેવ થયું છે. તમે જે લખ્યું છે તે ખરેખર બહુ મુશ્કેલ લાગે છે. જો તમે પોતાને નુકસાન પહોંચાડવાના વિચારો પર અમલ કરી શકો એમ હોય, અથવા તમે અત્યારે સલામત ન હો, તો કૃપા કરીને હમણાં જ કોઈની સાથે વાત કરો.';

  @override
  String get homeCall => 'કૉલ કરો';

  @override
  String get homeMoreHelp => 'હમણાં મદદ મેળવવાની બીજી રીતો';

  @override
  String get homeBackToHome => 'હોમ પર પાછા';

  @override
  String get homeNotEmergency =>
      'Mettafy કટોકટી સેવા નથી અને ચેક-ઇન પર નજર રાખતું નથી.';

  @override
  String get homeConnectionError => 'તમારું કનેક્શન તપાસો અને ફરી પ્રયાસ કરો.';

  @override
  String get homeMarkAllRead => 'બધું વાંચેલું ચિહ્નિત કરો';

  @override
  String get homeNotificationSettings => 'સૂચનાનાં સેટિંગ્સ';

  @override
  String get homeNotificationsNew => 'નવી';

  @override
  String get homeNotificationsEarlier => 'પહેલાંની';

  @override
  String get homeAllCaughtUpSentence => 'તમે બધું જોઈ લીધું છે.';

  @override
  String homeNewSinceLastLooked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'તમે છેલ્લે જોયું ત્યાર પછી $count નવી.',
      one: 'તમે છેલ્લે જોયું ત્યાર પછી 1 નવી.',
    );
    return '$_temp0';
  }

  @override
  String homeNotificationLabel(String title, String body, String when) {
    return '$title. $body. $when';
  }

  @override
  String homeNotificationUnreadLabel(String title, String body, String when) {
    return 'ન વાંચેલી. $title. $body. $when';
  }

  @override
  String get homeNotificationPrivacy =>
      'સૂચનાઓ તમારી લૉક સ્ક્રીન પર ક્યારેય પરિણામો, નિષ્ણાતોનાં નામ કે વાતચીતનો ટેક્સ્ટ બતાવતી નથી.';

  @override
  String get homeFilterAll => 'બધી';

  @override
  String get homeFilterUnread => 'ન વાંચેલી';

  @override
  String homeFilterUnreadCount(int count) {
    return 'ન વાંચેલી · $count';
  }

  @override
  String get homeAllCaughtUp => 'તમે બધું જોઈ લીધું છે';

  @override
  String get homeAllCaughtUpBody => 'નવાં રિમાઇન્ડર અને અપડેટ અહીં દેખાશે.';

  @override
  String get homeNothingHereYet => 'હજી અહીં કંઈ નથી';

  @override
  String get homeNothingHereYetBody =>
      'રિમાઇન્ડર, એપોઇન્ટમેન્ટનાં અપડેટ અને તમારી સાપ્તાહિક સમીક્ષા અહીં દેખાશે.';

  @override
  String get homeShowAll => 'બધી બતાવો';

  @override
  String get homeNotificationsLoadError => 'અમે તમારી સૂચનાઓ લોડ કરી શક્યા નથી';

  @override
  String get homeJustNow => 'હમણાં જ';

  @override
  String homeMinutesAgo(int minutes) {
    return '$minutes મિનિટ પહેલાં';
  }

  @override
  String homeHoursAgo(int hours) {
    return '$hours કલાક પહેલાં';
  }

  @override
  String get homeYesterday => 'ગઈકાલે';

  @override
  String get homeSkyNoteWaiting =>
      'ગઈ રાતે તમે તમારા માટે લખેલી નોંધ નીચે તમારી રાહ જુએ છે.';

  @override
  String homeSkyPracticeWeek(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes મિનિટ',
      one: '1 મિનિટ',
    );
    return 'આ અઠવાડિયે $_temp0 અભ્યાસ. દરેક ક્ષણ ઉમેરાતી જાય છે.';
  }

  @override
  String homeSkyCheckInsWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count દિવસ',
      one: '1 દિવસ',
    );
    return 'આ અઠવાડિયે તમે $_temp0 ચેક-ઇન કર્યું.';
  }

  @override
  String get homeSkyFresh => 'આજે એક નાનું પગલું પૂરતું છે.';

  @override
  String get homeSkyCaredToday => 'આજે તમે તમારા માટે સમય કાઢી લીધો છે.';

  @override
  String get homeMoodReplyLow =>
      'જણાવવા બદલ આભાર. આજનો દિવસ નાનો અને કોમળ રાખીએ.';

  @override
  String get homeMoodReplyOkay =>
      'ચેક-ઇન કરવા બદલ આભાર. આ રહ્યું તમારા માટે કંઈક શાંત અને સ્થિર.';

  @override
  String get homeMoodReplyHigh => 'સરસ. ચાલો, એ લાગણીને થોડી વધુ ટકાવીએ.';

  @override
  String get homeSupportStripTitle => 'કોઈની સાથે વાત કરવી છે?';

  @override
  String get homeSupportStripBody => 'મફત, ગોપનીય સાથ ગમે ત્યારે ઉપલબ્ધ છે.';

  @override
  String get homeSupportStripAction => 'સાથ';

  @override
  String get homeMomentEyebrow => 'આજની તમારી ક્ષણ';

  @override
  String get homeMomentWhyLow =>
      'નાનું અને સ્થિર, જ્યારે મન ભારે લાગે. આમાં કંઈ સાચું-ખોટું નથી.';

  @override
  String get homeMomentWhyHigh =>
      'અટકીને ધ્યાન આપો તો સારી ક્ષણો વધુ સમય ટકે છે.';

  @override
  String get homeMomentDone => 'આજનું થઈ ગયું. એનાથી વધુ જે કંઈ થાય, એ બોનસ.';

  @override
  String get homeMomentBegin => 'શરૂ કરો';

  @override
  String get homeMomentOtherIdeas => 'બીજા વિચારો';

  @override
  String get homeMomentFewerIdeas => 'ઓછા વિચારો';

  @override
  String get homeMomentOrIfYouPrefer => 'અથવા, તમને ગમે તો';

  @override
  String get homeMomentAllDone =>
      'આજની યોજના પૂરી થઈ. એનાથી વધુ જે કંઈ થાય, એ બોનસ.';

  @override
  String get homeMomentExplore => 'અભ્યાસ જુઓ';

  @override
  String get homeSkyTitle => 'તમારું આકાશ';

  @override
  String get homeSkyStay => 'તારા રહે છે. હંમેશાં.';

  @override
  String homeSkyMoments(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'અત્યાર સુધી કાળજીની $count ક્ષણો',
      one: 'અત્યાર સુધી કાળજીની 1 ક્ષણ',
      zero: 'તમારો પહેલો તારો બસ એક ક્ષણ દૂર છે',
    );
    return '$_temp0';
  }

  @override
  String homeSkyNext(int next) {
    return 'દરેક અભ્યાસ અને ચેક-ઇનથી એક તારો ઉમેરાય છે. $next તારા થશે ત્યારે નવું નક્ષત્ર બનશે.';
  }

  @override
  String homeSkyLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count તારા',
      one: '1 તારો',
    );
    return '$_temp0, કાળજીની દરેક ક્ષણ માટે એક';
  }

  @override
  String get homeFollowEyebrow => 'છેલ્લી વાતનો દોર આગળ વધારતાં';

  @override
  String get homeFollowBetter => 'ધાર્યું હતું એના કરતાં સારું રહ્યું';

  @override
  String get homeFollowStill => 'હજી મનમાં છે';

  @override
  String get homeFollowTalk => 'એના વિશે વાત કરીએ';

  @override
  String get homeFollowBetterReply =>
      'જેટલો ડર હતો એના કરતાં સારું રહ્યું, એ જાણીને આનંદ થયો. આવતી વખતે યાદ રાખવા જેવું.';

  @override
  String get homeFollowStillReply =>
      'કંઈ વાંધો નહીં. થોડી મિનિટ માટે એને બાજુ પર મૂકવાથી મદદ મળી શકે, અથવા આપણે એના વિશે વાત કરી શકીએ.';

  @override
  String get homePatternEyebrow => 'તમારી પેટર્ન આકાર લઈ રહી છે';

  @override
  String get homePatternBadge =>
      'તમને સૌથી વધુ શેનાથી મદદ મળે છે · ટૂંક સમયમાં';

  @override
  String homePatternBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ચેક-ઇન',
      one: 'એક ચેક-ઇન',
    );
    return 'હજી $_temp0 અને તમારી પહેલી પેટર્ન અહીં દેખાશે, જેમ કે કયો અભ્યાસ તમારી સાંજ સુધારે છે.';
  }

  @override
  String get homePatternReadyTitle => 'તમારી પહેલી પેટર્ન તૈયાર છે';

  @override
  String get homePatternReadyBody =>
      'તમારાં પોતાનાં ચેક-ઇન પરથી જુઓ કે તમારા દિવસો સામાન્ય રીતે શેનાથી સારા બને છે.';

  @override
  String get homeThoughtEyebrow => 'આજનો વિચાર';

  @override
  String get homeThoughtAnother => 'બીજો વિચાર';

  @override
  String get homeThought1Head => 'નામ આપો, તો સંભાળવું સહેલું.';

  @override
  String get homeThought1Body =>
      'કોઈ લાગણીને શબ્દોમાં મૂકવાથી એ થોડી નાની લાગી શકે.';

  @override
  String get homeThought2Head => 'આરામ પણ કામનો જ ભાગ છે.';

  @override
  String get homeThought2Body =>
      'અત્યારે થોડું અટકવું એ જ પછી આગળ વધતા રહેવાની રીત છે.';

  @override
  String get homeThought3Head => 'તમારો શ્વાસ હંમેશાં તમારી સાથે છે.';

  @override
  String get homeThought3Body => 'ધીમે શ્વાસ છોડવાથી શરીર શાંત થવા લાગે છે.';

  @override
  String get homeThought4Head => 'નાનું પણ ગણાય.';

  @override
  String get homeThought4Body => 'પોતાના માટે બે મિનિટની કાળજી પણ કાળજી જ છે.';

  @override
  String get homeThought5Head => 'લાગણીઓ મહેમાન છે.';

  @override
  String get homeThought5Body =>
      'એ આવે છે, થોડી વાર રહે છે, અને પછી આગળ વધી જાય છે.';

  @override
  String get homeThought6Head => 'પોતાના મિત્ર બનો.';

  @override
  String get homeThought6Body =>
      'તમારા જેવો દિવસ ગયો હોય એવા મિત્રને તમે શું કહો? એ જ વાત પોતાને કહી જુઓ.';

  @override
  String get homeThought7Head => 'એક સારી વાત પર ધ્યાન આપો.';

  @override
  String get homeThought7Body =>
      'એ મોટી હોય એ જરૂરી નથી. ગરમ ચાનો કપ, એક પ્રેમાળ શબ્દ, થોડું આકાશ.';

  @override
  String get homeNoteEyebrowWrite => 'આવતીકાલના તમારા માટે એક નોંધ';

  @override
  String get homeNoteEyebrowRead => 'ગઈ રાતની એક નોંધ';

  @override
  String get homeNotePrompt => 'સવાર માટે એક પ્રેમાળ પંક્તિ લખી રાખો';

  @override
  String get homeTomorrowNoteHint =>
      'આજનો દિવસ તમે સંભાળી લીધો. ધીમે ધીમે ચાલો.';

  @override
  String get homeNoteSave => 'આવતીકાલ માટે રાખો';

  @override
  String get homeNoteSaved =>
      'સેવ થઈ ગઈ. તમે જાગશો ત્યારે એ તમારી રાહ જોતી હશે.';

  @override
  String get homeNoteChange => 'નવી લખો';

  @override
  String homeNoteWritten(String time) {
    return 'તમે $time વાગ્યે લખી';
  }

  @override
  String get homeNoteNotSaved =>
      'તમારી નોંધ સેવ ન થઈ. કૃપા કરીને ફરી પ્રયાસ કરો.';

  @override
  String get homeRhythmTitle => 'હળવું ચેક-ઇન ક્યારે ગમશે?';

  @override
  String get homeRhythmBody =>
      'ફક્ત તમે પસંદ કરેલા સમયે, દિવસમાં બે વારથી વધુ ક્યારેય નહીં. સેટિંગ્સમાં ગમે ત્યારે બદલી શકો છો.';

  @override
  String get homeRhythmMornings => 'સવારે';

  @override
  String get homeRhythmEvenings => 'સાંજે';

  @override
  String get homeRhythmBoth => 'બંને';

  @override
  String get homeRhythmNotNow => 'હમણાં નહીં';

  @override
  String get homeRhythmSaved =>
      'થઈ ગયું. સેટિંગ્સમાં સમય ગમે ત્યારે બદલી શકો છો.';

  @override
  String get homeRhythmOff =>
      'કોઈ ચેક-ઇન નહીં. તમે જ્યારે પણ ખોલો, Mettafy અહીં જ છે.';

  @override
  String homeCompany(int count) {
    return 'છેલ્લા એક કલાકમાં $count લોકોએ Mettafy સાથે શાંતિની એક ક્ષણ વિતાવી';
  }

  @override
  String get homeWeekMoodDays => 'તમે ચેક-ઇન કર્યું એ દિવસોનો મૂડ';

  @override
  String homeWeekDayMood(String day, String mood) {
    return '$day: $mood';
  }

  @override
  String get homeWeekNoCheckIn => 'ચેક-ઇન નથી';

  @override
  String homeTomorrowEyebrow(String day) {
    return 'આવતીકાલે · $day';
  }

  @override
  String get homeTomorrowWaits => 'તમે તૈયાર હો ત્યારે આ અહીં જ હશે.';

  @override
  String get insRangeWeek => 'અઠવાડિયું';

  @override
  String get insRangeMonth => 'મહિનો';

  @override
  String get insRangeQuarter => '3 મહિના';

  @override
  String get insRangeWeekPhrase => 'આ અઠવાડિયા';

  @override
  String get insRangeMonthPhrase => 'છેલ્લા ચાર અઠવાડિયા';

  @override
  String get insRangeQuarterPhrase => 'છેલ્લા ત્રણ મહિના';

  @override
  String insPeriod(String start, String end) {
    return '$start થી $end';
  }

  @override
  String get insMetricMood => 'મૂડ';

  @override
  String get insMetricSleep => 'ઊંઘ';

  @override
  String get insMetricStress => 'તણાવ';

  @override
  String get insMetricEnergy => 'ઊર્જા';

  @override
  String get insMetricPractice => 'અભ્યાસ';

  @override
  String get insMetricCheckins => 'ચેક-ઇન';

  @override
  String get insLegendMood => 'મૂડ, તમારું પોતાનું રેટિંગ';

  @override
  String get insLegendSleep => 'ઊંઘ, કલાક (અંદાજિત)';

  @override
  String get insLegendStress => 'તણાવ, તમારું પોતાનું રેટિંગ';

  @override
  String get insLegendEnergy => 'ઊર્જા, તમારું પોતાનું રેટિંગ';

  @override
  String get insLegendPractice => 'અભ્યાસ, મિનિટ';

  @override
  String get insLegendCheckins => 'ચેક-ઇન';

  @override
  String insMinutes(int count) {
    return '$count મિનિટ';
  }

  @override
  String get insCheckedIn => 'ચેક-ઇન કર્યું';

  @override
  String get insNoCheckIn => 'ચેક-ઇન નથી';

  @override
  String insDaysOfTotal(int count, int total) {
    return '$total માંથી $count દિવસ';
  }

  @override
  String insCountOfTotal(int count, int total) {
    return '$total માંથી $count';
  }

  @override
  String insHoursMinutes(int hours, String minutes) {
    return '$hours ક $minutes મિ';
  }

  @override
  String get insYouAddedNote => 'તમે નોંધ ઉમેરી.';

  @override
  String get insUsualForming => 'તમારી સામાન્ય રેન્જ હજી બની રહી છે.';

  @override
  String insUsualClose(String value) {
    return 'તમારા સામાન્ય ($value) ની નજીક.';
  }

  @override
  String insUsualLower(String value) {
    return 'તમારા સામાન્ય ($value) કરતાં થોડું ઓછું.';
  }

  @override
  String insUsualHigher(String value) {
    return 'તમારા સામાન્ય ($value) કરતાં થોડું વધારે.';
  }

  @override
  String insChartNoEntries(String metric, String range) {
    return '$metric: $range માટે કોઈ એન્ટ્રી નથી.';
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
    return '$range દરમિયાન $metric. સૌથી ઓછું $low ($lowDay), સૌથી વધુ $high ($highDay). $baseline';
  }

  @override
  String insChartEvent(String day, String note) {
    return '$day, $note';
  }

  @override
  String insChartWithMarkers(String summary, String markers) {
    return '$summary ચિહ્નિત: $markers';
  }

  @override
  String get insSeeTrend => 'ટ્રેન્ડ જુઓ';

  @override
  String get insFindProfessional => 'નિષ્ણાત શોધો';

  @override
  String get insSignInToContinue => 'ચાલુ રાખવા સાઇન ઇન કરો';

  @override
  String get insStateReady => 'ડેટા સાથે ઝાંખી';

  @override
  String get insStateLoading => 'લોડ થઈ રહ્યું છે';

  @override
  String get insStateEmpty => 'ખાલી · હજી કોઈ ચેક-ઇન નથી';

  @override
  String get insStateInsufficient => 'આધારરેખા બની રહી છે · 3 થી ઓછા ચેક-ઇન';

  @override
  String get insStateConsent => 'ટ્રેન્ડ માટે સંમતિ જરૂરી';

  @override
  String get insStateUpgrade => 'Mettafy Pro જરૂરી · 3 મહિનાનો વ્યૂ';

  @override
  String get insStateError => 'ભૂલ';

  @override
  String get insSectionMoodStress => 'મૂડ અને તણાવ';

  @override
  String get insSectionMoodStressDesc =>
      'સરેરાશ અને કેટલા દિવસ તમે નોંધ ઉમેરી (નોંધ પોતે ક્યારેય નહીં)';

  @override
  String get insSectionSleep => 'ઊંઘ';

  @override
  String get insSectionSleepDesc =>
      'સરેરાશ કલાક અને તમારા સામાન્ય કરતાં ઓછી ઊંઘવાળી રાતો';

  @override
  String get insSectionPractice => 'અભ્યાસ અને દિનચર્યા';

  @override
  String get insSectionPracticeDesc => 'સેશન અને મિનિટ';

  @override
  String get insSectionCheckins => 'ચેક-ઇનની નિયમિતતા';

  @override
  String get insSectionCheckinsDesc => 'તમે કેટલા દિવસ ચેક-ઇન કર્યું';

  @override
  String get insSectionNotes => 'તમારી ચેક-ઇન નોંધો';

  @override
  String get insSectionNotesDesc =>
      'ડિફૉલ્ટ રૂપે બંધ. તમે ઉમેરો નહીં ત્યાં સુધી નોંધો ખાનગી રહે છે';

  @override
  String get insSectionScreenings => 'સ્ક્રીનિંગ પરિણામો';

  @override
  String get insSectionScreeningsDesc =>
      'ફક્ત તાજેતરનાં પરિણામો. આ સ્ક્રીનિંગ પરિણામ છે, નિદાન નથી';

  @override
  String insChartCompared(String summary, String metric, String reading) {
    return '$summary $metric સાથે સરખામણી: $reading';
  }

  @override
  String get insLegendUsualRange => 'તમારી સામાન્ય રેન્જ';

  @override
  String get insLegendNoted => 'તમે નોંધેલું કંઈક';

  @override
  String get insTableUsualForming => 'સામાન્ય હજી બની રહ્યું છે';

  @override
  String get insTableNearUsual => 'તમારા સામાન્યની નજીક';

  @override
  String get insTableAboveUsual => 'તમારા સામાન્યથી વધુ';

  @override
  String get insTableBelowUsual => 'તમારા સામાન્યથી ઓછું';

  @override
  String get insTableDay => 'દિવસ';

  @override
  String get insTableDate => 'તારીખ';

  @override
  String get insTableCompared => 'સામાન્ય સાથે સરખામણી';

  @override
  String get insTableNoEntry => 'કોઈ એન્ટ્રી નથી';

  @override
  String get insTableNotEstimated => 'અંદાજ નથી';

  @override
  String get insTimeRange => 'સમયગાળો';

  @override
  String get insCaptionWeek => 'આ અઠવાડિયું';

  @override
  String get insCaptionMonth => 'છેલ્લા 4 અઠવાડિયા';

  @override
  String get insCaptionQuarter => 'છેલ્લા 3 મહિના';

  @override
  String insOpenTrend(String metric) {
    return '$metric, વિગતવાર ટ્રેન્ડ ખોલો';
  }

  @override
  String insCheckinsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ચેક-ઇન',
      one: '1 ચેક-ઇન',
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
    return 'સામાન્ય રેન્જ બની રહી છે · $progress';
  }

  @override
  String get insHeatLess => 'ઓછું';

  @override
  String get insHeatMoreMinutes => 'વધુ મિનિટ';

  @override
  String insPracticeHeatSemantics(int days, int total) {
    return 'છેલ્લા $total દિવસમાંથી $days દિવસ અભ્યાસ';
  }

  @override
  String get insCheckinConsistency => 'ચેક-ઇનની નિયમિતતા';

  @override
  String insCheckinHeatSemantics(int days, int total) {
    return 'છેલ્લા $total દિવસમાંથી $days દિવસ ચેક-ઇન કર્યું';
  }

  @override
  String get insMissedDaysNote =>
      'દિવસો ચૂકી જાઓ તો કોઈ વાંધો નથી. ટ્રેન્ડ જે ડેટા છે તે જ વાપરે છે અને ખાલી જગ્યા ક્યારેય અંદાજથી ભરતા નથી.';

  @override
  String get insPersonalGoals => 'વ્યક્તિગત લક્ષ્યો';

  @override
  String insGoalSemantics(String title, String caption) {
    return '$title: $caption';
  }

  @override
  String get insHowWorkedOut => 'આ કેવી રીતે ગણ્યું';

  @override
  String get insHideHowWorkedOut => 'આ કેવી રીતે ગણ્યું તે છુપાવો';

  @override
  String get insFactUsed => 'શું વાપર્યું';

  @override
  String get insFactWhen => 'ક્યારે';

  @override
  String get insFactMayMean => 'તેનો અર્થ શું હોઈ શકે';

  @override
  String get insFactCannotTell => 'તે શું કહી શકતું નથી';

  @override
  String get insNotNow => 'હમણાં નહીં';

  @override
  String get insReviewPromptNote =>
      'આ એક સૂચન છે, નિદાન નથી. તમે પસંદ ન કરો ત્યાં સુધી કંઈ શેર થતું નથી.';

  @override
  String get insInsufficientTitle => 'ટ્રેન્ડ માટે લગભગ પૂરતું';

  @override
  String insCheckinsSoFar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ચેક-ઇન',
      two: 'બે ચેક-ઇન',
      one: 'એક ચેક-ઇન',
      zero: 'કોઈ ચેક-ઇન નહીં',
    );
    return '$_temp0';
  }

  @override
  String insMoreToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'વધુ $count',
      one: 'વધુ એક',
    );
    return '$_temp0';
  }

  @override
  String insInsufficientBody(String soFar, String more) {
    return 'અત્યાર સુધી $soFar. $more થાય એટલે અમે અંદાજ વગર તમારી પહેલી રેખા દોરી શકીશું.';
  }

  @override
  String get insCheckInNow => 'હમણાં ચેક-ઇન કરો';

  @override
  String get insInsufficientNote => 'અમે ખાલી જગ્યા ક્યારેય અંદાજથી ભરતા નથી.';

  @override
  String get insConsentTitle => 'ટ્રેન્ડ અને આંતરદૃષ્ટિ ચાલુ કરો';

  @override
  String get insConsentBody =>
      'આંતરદૃષ્ટિ તમારા પોતાના ચેક-ઇન અને અભ્યાસને તમારા સામાન્ય સાથે સરખાવે છે અને પેટર્ન બતાવે છે. કોઈની સાથે કંઈ શેર થતું નથી.';

  @override
  String get insConsentCta => 'આંતરદૃષ્ટિ ચાલુ કરો';

  @override
  String get insConsentNote =>
      'તમે ગોપનીયતા સેટિંગ્સમાં ગમે ત્યારે આ બંધ કરી શકો છો.';

  @override
  String get insErrorTitle => 'અમે તમારી આંતરદૃષ્ટિ લોડ કરી શક્યા નહીં';

  @override
  String get insErrorBody =>
      'આ અમારી બાજુની અથવા કનેક્શનની સમસ્યા છે. તમારો ડેટા સુરક્ષિત છે.';

  @override
  String get insTryAgain => 'ફરી પ્રયાસ કરો';

  @override
  String get insErrorNote =>
      'હજી પણ કામ નથી કરતું? તમે હમણાં કરેલા ચેક-ઇન અમે પાછા ચાલુ થઈએ ત્યારે ઉમેરાઈ જશે.';

  @override
  String get insEmptyTitle => 'તમારા ટ્રેન્ડ અહીંથી શરૂ થાય છે';

  @override
  String get insEmptyBody =>
      'થોડી વાર ચેક-ઇન કરો અને આ પેજ તમારી પોતાની પેટર્નથી ભરાઈ જશે: મૂડ, ઊંઘ અને અભ્યાસ.';

  @override
  String get insEmptyCta => 'પહેલું ચેક-ઇન કરો';

  @override
  String get insEmptyNote => 'તેમાં લગભગ દસ સેકન્ડ લાગે છે.';

  @override
  String insCheckinsDone(int done, int total) {
    return '$total માંથી $done ચેક-ઇન પૂરા';
  }

  @override
  String get insLoading => 'તમારી આંતરદૃષ્ટિ લોડ થઈ રહી છે';

  @override
  String get insStatePickerTitle => 'આંતરદૃષ્ટિની સ્થિતિનું પ્રીવ્યૂ';

  @override
  String insMetricAndMetric(String first, String second) {
    return '$first અને $second';
  }

  @override
  String insEventLine(String day, String note) {
    return '$day: $note';
  }

  @override
  String get insCompareWith => 'આની સાથે સરખાવો';

  @override
  String get insUsualFormingTitle => 'તમારી સામાન્ય રેન્જ હજી બની રહી છે';

  @override
  String insUsualFormingBody(String metric) {
    return 'અમે તેને $metricના 14 દિવસના રેટિંગ પરથી નક્કી કરીએ છીએ. ત્યાં સુધી રેખા ફક્ત તમે દાખલ કરેલું જ બતાવે છે, અને અમે કોઈ સરખામણી કરતા નથી.';
  }

  @override
  String insUsualRangeProgress(String progress) {
    return 'સામાન્ય રેન્જ: $progress';
  }

  @override
  String insDaysAWeek(String count) {
    return 'અઠવાડિયામાં $count દિવસ';
  }

  @override
  String insPerWeek(String value) {
    return 'અઠવાડિયામાં $value';
  }

  @override
  String get insComparedWithUsual => 'તમારા સામાન્ય સાથે સરખામણી';

  @override
  String get insYourUsual => 'તમારું સામાન્ય';

  @override
  String get insUsualExplained =>
      'તમારું સામાન્ય એટલે આ અઠવાડિયા પહેલાંના ચાર અઠવાડિયાની તમારી પોતાની એન્ટ્રીઓનું મધ્યમ મૂલ્ય.';

  @override
  String get insExplainShows => 'આ શું બતાવે છે';

  @override
  String get insExplainNotShow => 'આ શું નથી બતાવતું';

  @override
  String get insExplainNext => 'હવે તમે શું કરી શકો';

  @override
  String get insThingsNoted => 'તમે નોંધેલી બાબતો';

  @override
  String get insNothingNoted =>
      'આ સમયગાળામાં કંઈ નોંધ્યું નથી. જે દિવસોમાં તમે ચેક-ઇન સાથે નોંધ ઉમેરો તે અહીં અને ચાર્ટ પર ચિહ્નિત થાય છે; નોંધ પોતે ખાનગી રહે છે.';

  @override
  String get insKeepItGoing => 'આમ જ ચાલુ રાખો';

  @override
  String get insRelatedActivities => 'સંબંધિત પ્રવૃત્તિઓ';

  @override
  String insActivityMeta(int minutes, String category) {
    return '$minutes મિનિટ · $category';
  }

  @override
  String get insShareView => 'આ વ્યૂ કોઈ નિષ્ણાત સાથે શેર કરો';

  @override
  String get insReportWeekly => 'સાપ્તાહિક રિપોર્ટ';

  @override
  String get insReportMonthly => 'માસિક રિપોર્ટ';

  @override
  String get insReportQuarterly => 'ત્રણ મહિનાનો સારાંશ';

  @override
  String get insExportCopied =>
      'સારાંશ કૉપિ થયો. આ વર્ઝનમાં PDF એક્સપોર્ટ હજી તૈયાર નથી.';

  @override
  String get insQuarterlyUpgradeTitle =>
      'ત્રિમાસિક રિપોર્ટ Mettafy Pro સાથે મળે છે';

  @override
  String get insUseMonthlyReport => 'માસિક રિપોર્ટ વાપરો';

  @override
  String get insReportLoadFailed => 'અમે તમારો રિપોર્ટ લોડ કરી શક્યા નહીં';

  @override
  String get insCheckConnection => 'તમારું કનેક્શન તપાસો અને ફરી પ્રયાસ કરો.';

  @override
  String get insReportLoading => 'તમારો રિપોર્ટ લોડ થઈ રહ્યો છે';

  @override
  String get insStatCheckins => 'ચેક-ઇન';

  @override
  String get insStatPractice => 'અભ્યાસ';

  @override
  String get insStatAvgSleep => 'સરેરાશ ઊંઘ';

  @override
  String get insWentWell => 'શું સારું રહ્યું';

  @override
  String get insWorthNoticing => 'ધ્યાન આપવા જેવું';

  @override
  String get insSuggestionNextWeek => 'આવતા અઠવાડિયા માટે સૂચન';

  @override
  String get insSuggestion => 'સૂચન';

  @override
  String get insUpdateRoutine => 'મારી દિનચર્યા અપડેટ કરો';

  @override
  String get insTryIt => 'અજમાવી જુઓ';

  @override
  String get insReportFootnote =>
      'તમારા પોતાના ચેક-ઇન અને પ્રવૃત્તિ પરથી બનાવેલું. ક્લિનિકલ મૂલ્યાંકન નથી. સાપ્તાહિક, માસિક અને ત્રણ મહિનાના રિપોર્ટ એક જ ફોર્મેટમાં હોય છે.';

  @override
  String get insShareWithPro => 'નિષ્ણાત સાથે શેર કરો';

  @override
  String get insShareIntro =>
      'શું સામેલ કરવું તે પસંદ કરો. નીચે તમે સંમતિ ન આપો ત્યાં સુધી કંઈ મોકલાતું નથી, અને પછીથી તમે ઍક્સેસ પાછો ખેંચી શકો છો.';

  @override
  String insSharedWith(String name) {
    return '$name સાથે શેર કર્યું';
  }

  @override
  String get insSharedWithGeneric => 'તમારા નિષ્ણાત સાથે શેર કર્યું';

  @override
  String insSharedBody(int count, String period) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'તેઓ $period માટે ફક્ત તમે પસંદ કરેલા $count વિભાગ જ જુએ છે.',
      one: 'તેઓ $period માટે ફક્ત તમે પસંદ કરેલો 1 વિભાગ જ જુએ છે.',
    );
    return '$_temp0';
  }

  @override
  String get insWithdraw => 'પાછું ખેંચો';

  @override
  String get insWithdrawn => 'ઍક્સેસ પાછો ખેંચ્યો. સારાંશ હવે શેર થયેલો નથી.';

  @override
  String get insWhatToInclude => 'શું સામેલ કરવું';

  @override
  String get insSendTo => 'કોને મોકલવું';

  @override
  String insCareTeamMember(String kind) {
    return '$kind · તમારી કેર ટીમ';
  }

  @override
  String get insNobodyDownload => 'કોઈને નહીં, હું ડાઉનલોડ કરીશ';

  @override
  String get insKeepCopy => 'તમારા માટે એક નકલ રાખો';

  @override
  String get insPreviewWhatTheySee => 'તેઓ શું જોશે તેનું પ્રીવ્યૂ';

  @override
  String get insPreview => 'પ્રીવ્યૂ';

  @override
  String get insChooseOneSection => 'આગળ વધવા ઓછામાં ઓછો એક વિભાગ પસંદ કરો.';

  @override
  String get insShareSummary => 'સારાંશ શેર કરો';

  @override
  String get insExportPdf => 'PDF એક્સપોર્ટ કરો';

  @override
  String insConsentAgree(String name) {
    return 'હું આ સારાંશ $name સાથે શેર કરવા સંમત છું.';
  }

  @override
  String get insConsentDetail =>
      'તેઓ ફક્ત ઉપરના વિભાગો જ જોશે. હું ગોપનીયતા સેટિંગ્સમાં ગમે ત્યારે ઍક્સેસ પાછો ખેંચી શકું છું.';

  @override
  String insConsentSemantics(String agree, String state) {
    return '$agree $state';
  }

  @override
  String get insChecked => 'પસંદ કરેલું';

  @override
  String get insNotChecked => 'પસંદ નથી કર્યું';

  @override
  String get insPreviewNotes =>
      'આ સમયગાળાની તમારી ચેક-ઇન નોંધો, પૂરેપૂરી બતાવેલી.';

  @override
  String get insPreviewScreenings =>
      'તમારાં તાજેતરનાં સ્ક્રીનિંગ પરિણામો. આ સ્ક્રીનિંગ પરિણામ છે, નિદાન નથી.';

  @override
  String insPreviewHeader(String name, String title) {
    return '$name · $title';
  }

  @override
  String insPreviewFootnote(String name) {
    return '$name દ્વારા સંમતિથી શેર કરાયેલો સ્વ-નોંધાયેલો ડેટા. ક્લિનિકલ મૂલ્યાંકન નથી.';
  }

  @override
  String insNotIncluded(String sections) {
    return 'સામેલ નથી: $sections.';
  }

  @override
  String get insNotIncludedNothing => 'સામેલ નથી: કંઈ બાકી રાખ્યું નથી.';

  @override
  String get insTitle => 'આંતરદૃષ્ટિ';

  @override
  String get insWhatWeNoticed => 'અમે શું જોયું';

  @override
  String get insOverviewFootnote =>
      'તમારા પોતાના ચેક-ઇન અને પ્રવૃત્તિ પરથી બનાવેલું. ક્લિનિકલ મૂલ્યાંકન નથી.';

  @override
  String get insViewAsChart => 'ચાર્ટ તરીકે જુઓ';

  @override
  String get insViewAsTable => 'ટેબલ તરીકે જુઓ';

  @override
  String get insDownloadPdf => 'PDF તરીકે ડાઉનલોડ કરો';

  @override
  String get insWebSubtitle =>
      'તમારી પોતાની પેટર્ન, તમારા સામાન્ય સાથે સરખાવેલી. તમારા ચેક-ઇન અને પ્રવૃત્તિ પરથી બનાવેલી.';

  @override
  String get insPreviewStates => 'આંતરદૃષ્ટિની સ્થિતિઓનું પ્રીવ્યૂ';

  @override
  String get insStatCheckinDays => 'ચેક-ઇનના દિવસો';

  @override
  String get insStatAverageSleep => 'સરેરાશ ઊંઘ';

  @override
  String get insStatAverageMood => 'સરેરાશ મૂડ, 5 માંથી';

  @override
  String insDetailSubtitle(String source, String period) {
    return '$source. $period.';
  }

  @override
  String insReportSubtitle(String period) {
    return '$period. તમારા માટે રાખો અથવા તમારી કેર ટીમમાં કોઈની સાથે શેર કરો.';
  }

  @override
  String get insDownloadPdfShort => 'PDF ડાઉનલોડ કરો';

  @override
  String get onbTagline => 'દરરોજ થોડું વધુ સ્થિર અનુભવો';

  @override
  String get onbSplashOpening => 'Mettafy ખૂલી રહ્યું છે';

  @override
  String onbStepOf(int step, int total) {
    return '$totalમાંથી પગલું $step';
  }

  @override
  String get onbBack => 'પાછળ';

  @override
  String get onbSkip => 'છોડો';

  @override
  String get onbContinue => 'આગળ વધો';

  @override
  String get onbOptional => 'વૈકલ્પિક';

  @override
  String get onbDone => 'થઈ ગયું';

  @override
  String get onbWelcomeOrbLabel => 'Mettafy સાથી';

  @override
  String get onbWelcomeBody =>
      'તમારા મન માટે એક સાથી: ચેક-ઇન કરો, અભ્યાસ કરો, અને જ્યારે ઇચ્છો ત્યારે નિષ્ણાત સુધી પહોંચો.';

  @override
  String get onbCreateAccount => 'તમારું એકાઉન્ટ બનાવો';

  @override
  String get onbHaveAccount => 'મારું એકાઉન્ટ પહેલેથી છે';

  @override
  String get onbWelcomeAdultsNote =>
      '18 વર્ષ અને તેથી વધુ ઉંમરના પુખ્ત વયના લોકો માટે. Mettafy તમારી સુખાકારીમાં સાથ આપે છે અને નિષ્ણાતની સારવારનું સ્થાન લેતું નથી.';

  @override
  String get onbProSignInLink => 'નિષ્ણાત સાઇન-ઇન';

  @override
  String get onbAdminSignInLink => 'એડમિન સાઇન-ઇન';

  @override
  String get onbWelcomeStoryTitle =>
      'રોજબરોજની માનસિક સુખાકારી માટે એક સમજદાર સાથી';

  @override
  String get onbWelcomeStoryBody =>
      'સ્ક્રીનિંગ, દૈનિક અભ્યાસ અને માણસની સંભાળ, એક શાંત જગ્યાએ. તમારા ફોન, ટેબ્લેટ કે કમ્પ્યુટર પર વાપરો.';

  @override
  String get onbStoryTitle => 'થોડા પ્રશ્નો, જેથી આ તમારું પોતાનું લાગે';

  @override
  String get onbStoryBody =>
      'લગભગ પાંચ મિનિટ. જેનો જવાબ ન આપવો હોય તે છોડી દો, અને પછી તમારા ફોન પર ચાલુ રાખો.';

  @override
  String get onbStoryPointPrivate => 'તમારા જવાબો ફક્ત તમારા માટે ખાનગી છે';

  @override
  String get onbStoryPointScreening =>
      'સ્ક્રીનિંગ તમને મદદ કરે છે. તે ક્યારેય નિદાન કરતું નથી';

  @override
  String get onbStoryPointDevices => 'અહીં શરૂ કરો, કોઈ પણ ડિવાઇસ પર પૂરું કરો';

  @override
  String get onbStoryPointTwoStep => 'દરેક સાઇન-ઇન પર ટુ-સ્ટેપ વેરિફિકેશન';

  @override
  String get onbAccountEye => 'એકાઉન્ટ';

  @override
  String get onbAccountTitle => 'તમારું એકાઉન્ટ બનાવો';

  @override
  String get onbAccountBody =>
      'તમારા ઇમેઇલથી તમે સાઇન ઇન કરો છો અને એકાઉન્ટ પાછું મેળવો છો. બીજું કોઈ તે જોતું નથી.';

  @override
  String get onbAccountCta => 'એકાઉન્ટ બનાવો';

  @override
  String get onbAccountErrorTitle => 'અમે તમારું એકાઉન્ટ બનાવી શક્યા નથી';

  @override
  String get onbFirstNameLabel => 'પહેલું નામ';

  @override
  String get onbFirstNameHint => 'અમે તમને શું કહીને બોલાવીએ?';

  @override
  String get onbEmailLabel => 'ઇમેઇલ સરનામું';

  @override
  String get onbEmailHint => 'you@example.com';

  @override
  String get onbPasswordLabel => 'પાસવર્ડ';

  @override
  String get onbPasswordHint => 'પાસવર્ડ પસંદ કરો';

  @override
  String get onbPasswordHelper =>
      'ઓછામાં ઓછા 12 અક્ષર. નાનું વાક્ય સારું કામ કરે છે.';

  @override
  String get onbNameError => 'અમને જણાવો કે તમને શું કહીને બોલાવીએ';

  @override
  String get onbEmailRequired => 'તમારું ઇમેઇલ સરનામું દાખલ કરો';

  @override
  String get onbEmailInvalid =>
      'ઇમેઇલ સરનામું તપાસો. તે you@example.com જેવું હોવું જોઈએ';

  @override
  String get onbPasswordError =>
      'ઓછામાં ઓછા 12 અક્ષર વાપરો. નાનું વાક્ય સારું કામ કરે છે.';

  @override
  String get onbLoginEye => 'લૉગ ઇન';

  @override
  String get onbLoginTitle => 'ફરી સ્વાગત છે';

  @override
  String get onbLoginBody => 'જ્યાં છોડ્યું હતું ત્યાંથી ચાલુ કરો.';

  @override
  String get onbLoginCta => 'લૉગ ઇન';

  @override
  String get onbLoginForgot => 'પાસવર્ડ ભૂલી ગયા?';

  @override
  String get onbSignInStoryBody =>
      'જ્યાં છોડ્યું હતું ત્યાંથી ચાલુ કરો: તમારી દિનચર્યા, તમારાં ચેક-ઇન અને તમે સેવ કરેલું બધું.';

  @override
  String get onbSignInEmailInvalid => 'ઇમેઇલ સરનામું તપાસો';

  @override
  String get onbPasswordRequired => 'તમારો પાસવર્ડ દાખલ કરો';

  @override
  String get onbRecoveryCodeError => 'પૂરો રિકવરી કોડ દાખલ કરો';

  @override
  String get onbCodeError => 'તમારી ઓથેન્ટિકેટર ઍપમાંથી 6 અંક દાખલ કરો';

  @override
  String get onbForgotToast =>
      'જો એ ઇમેઇલનું એકાઉન્ટ હશે, તો રીસેટ લિંક મોકલાઈ રહી છે.';

  @override
  String get onbProStoryTitle =>
      'તમારા ક્લાયન્ટ, ફક્ત તેમણે શેર કરવાનું પસંદ કર્યું હોય તેટલી માહિતી સાથે';

  @override
  String get onbProStoryBody =>
      'એપોઇન્ટમેન્ટ, શેર કરેલાં સ્ક્રીનિંગ અને કેર પ્લાન જોવા તમારા Mettafy વર્કસ્પેસમાં સાઇન ઇન કરો.';

  @override
  String get onbProStoryPointClients =>
      'તમે શું જોઈ શકો તે ક્લાયન્ટ નક્કી કરે છે';

  @override
  String get onbProStoryPointRecorded => 'દરેક ઍક્સેસ નોંધાય છે';

  @override
  String get onbAdminStoryTitle => 'Mettafyને સલામત રીતે ચલાવો';

  @override
  String get onbAdminStoryBody =>
      'કન્ટેન્ટ, સાધનો, લોકો અને નીતિઓ. એડમિન ક્યારેય નોંધ કે વાતચીતનો ટેક્સ્ટ જોતા નથી.';

  @override
  String get onbAdminStoryPointRoles => 'ભૂમિકા આધારિત ઍક્સેસ, સર્વર પર લાગુ';

  @override
  String get onbAdminStoryPointAudit => 'દરેક ક્રિયા ઑડિટ લૉગમાં નોંધાય છે';

  @override
  String get onbProSignInEye => 'નિષ્ણાત વર્કસ્પેસ';

  @override
  String get onbProSignInTitle => 'તમારા વર્કસ્પેસમાં સાઇન ઇન કરો';

  @override
  String get onbProSignInBody =>
      'તમારું વેરિફાઇડ વર્ક એકાઉન્ટ વાપરો. તમારા ક્લાયન્ટને સલામત રાખવા બીજું પગલું આવશે.';

  @override
  String get onbAdminSignInEye => 'વહીવટ';

  @override
  String get onbAdminSignInTitle => 'એડમિન કન્સોલમાં સાઇન ઇન કરો';

  @override
  String get onbAdminSignInBody =>
      'તમારું એડમિનિસ્ટ્રેટર એકાઉન્ટ વાપરો. દરેક સાઇન-ઇન પર બીજું પગલું આવશે.';

  @override
  String get onbSignInErrorTitle => 'એ ન ચાલ્યું';

  @override
  String get onbWorkEmailLabel => 'વર્ક ઇમેઇલ';

  @override
  String get onbSignInPasswordHint => 'તમારો પાસવર્ડ';

  @override
  String get onbNewToMettafy => 'Mettafy પર નવા છો?';

  @override
  String get onbCreateAnAccount => 'એકાઉન્ટ બનાવો';

  @override
  String get onbWorkspaceAccountsNote =>
      'વર્કસ્પેસ એકાઉન્ટ વેરિફિકેશન પછી Mettafy બનાવે છે. જો તમને ઍક્સેસ જોઈએ, તો તમારી સંસ્થાના એડમિનિસ્ટ્રેટરને પૂછો.';

  @override
  String get onbTwoStepTitle => 'ટુ-સ્ટેપ વેરિફિકેશન';

  @override
  String get onbVerifyAndSignIn => 'વેરિફાઇ કરીને સાઇન ઇન કરો';

  @override
  String get onbUseAuthenticator => 'તેના બદલે મારી ઓથેન્ટિકેટર ઍપ વાપરો';

  @override
  String get onbUseRecoveryCode => 'તેના બદલે રિકવરી કોડ વાપરો';

  @override
  String get onbSecondStepEye => 'બીજું પગલું';

  @override
  String get onbRecoveryTitle => 'રિકવરી કોડ દાખલ કરો';

  @override
  String get onbCodeTitle => 'તમારી ઍપમાંથી કોડ દાખલ કરો';

  @override
  String get onbRecoveryBody =>
      'વેરિફિકેશન સેટ કરતી વખતે સેવ કરેલા રિકવરી કોડમાંથી એક વાપરો. દરેક કોડ એક જ વાર ચાલે છે.';

  @override
  String get onbCodeBody =>
      'તમારી ઓથેન્ટિકેટર ઍપ ખોલો અને Mettafy માટે બતાવેલો 6 અંકનો કોડ લખો.';

  @override
  String get onbRecoveryCodeLabel => 'રિકવરી કોડ';

  @override
  String get onbCodeLabel => '6 અંકનો કોડ';

  @override
  String get onbAdminTwoStepNote =>
      'એડમિન એકાઉન્ટ હંમેશાં ટુ-સ્ટેપ વેરિફિકેશન વાપરે છે. નવા ડિવાઇસથી સાઇન ઇન કરવું ઑડિટ લૉગમાં નોંધાય છે.';

  @override
  String get onbProTwoStepNote =>
      'નિષ્ણાત એકાઉન્ટ હંમેશાં ટુ-સ્ટેપ વેરિફિકેશન વાપરે છે, કારણ કે તે બીજા લોકોએ શેર કરેલી માહિતી ખોલે છે.';

  @override
  String get onbAgeEye => 'પાત્રતા';

  @override
  String get onbAgeTitle => 'શું તમારી ઉંમર 18 કે તેથી વધુ છે?';

  @override
  String get onbAgeBody =>
      'Mettafy પુખ્ત વયના લોકો માટે બનાવાયું છે. અમે એક જ વાર પૂછીએ છીએ અને ફક્ત તમારો જવાબ રાખીએ છીએ.';

  @override
  String get onbAgeYes => 'હા, મારી ઉંમર 18 કે તેથી વધુ છે';

  @override
  String get onbAgeNo => 'ના, મારી ઉંમર 18થી ઓછી છે';

  @override
  String get onbUnderageTitle => 'Mettafy પુખ્ત વયના લોકો માટે છે';

  @override
  String get onbUnderageBody =>
      'અમને જણાવવા બદલ આભાર. Mettafy 18 વર્ષ અને તેથી વધુ ઉંમરના લોકો માટે બનાવાયું છે, તેથી અમે તમારું એકાઉન્ટ બનાવી શકતા નથી. તમે દાખલ કરેલી વિગતો અમે રાખી નથી.';

  @override
  String get onbUnderageSupportTitle => 'કોઈ પણ સમયે વાત કરવા કોઈક';

  @override
  String get onbUnderageSupportBody =>
      'જો બધું ભારે લાગતું હોય, તો મફત અને ગોપનીય મદદ અત્યારે જ ઉપલબ્ધ છે.';

  @override
  String get onbGetHelp => 'મદદ મેળવો';

  @override
  String get onbUnderageBackToStart => 'શરૂઆતમાં પાછા';

  @override
  String get onbUnderageWrongAnswer => 'મેં ખોટો જવાબ પસંદ કર્યો';

  @override
  String get onbLanguageEye => 'ભાષા';

  @override
  String get onbLanguageTitle => 'કઈ ભાષા તમને સૌથી સહજ લાગે છે?';

  @override
  String get onbLanguageBody => 'તમે સેટિંગ્સમાં ગમે ત્યારે આ બદલી શકો છો.';

  @override
  String get onbAccessTitle => 'સુવિધા અને ઍક્સેસ';

  @override
  String get onbAccessBody => 'આ હમણાં અથવા ગમે ત્યારે સેટિંગ્સમાં સેટ કરો.';

  @override
  String get onbAccessLargerText => 'મોટું લખાણ';

  @override
  String get onbAccessLargerTextBody => 'આખી ઍપમાં મોટા અક્ષર';

  @override
  String get onbAccessReduceMotion => 'ઓછું એનિમેશન';

  @override
  String get onbAccessReduceMotionBody => 'ઓછાં એનિમેશન સાથે શાંત સ્ક્રીન';

  @override
  String get onbAccessCaptions => 'કૅપ્શન અને ટ્રાન્સક્રિપ્ટ';

  @override
  String get onbAccessCaptionsBody => 'દરેક ઑડિયો અને વિડિયો સેશનમાં બતાવાય છે';

  @override
  String get onbIntroEye => 'તે કેવી રીતે કામ કરે છે';

  @override
  String get onbIntroTitle => 'Mettafy તમારી સાથે શું કરી શકે';

  @override
  String get onbIntroBody => 'ચાર પ્રકારનો સાથ, સાથે અથવા એક પછી એક વાપરો.';

  @override
  String get onbIntroUnderstandTitle => 'તમે ક્યાં છો તે સમજો';

  @override
  String get onbIntroUnderstandBody =>
      'ટૂંકા સુખાકારી ચેક જે તમને એક ચિત્ર આપે છે, ક્યારેય નિદાન નહીં.';

  @override
  String get onbIntroPractiseTitle => 'દરરોજ થોડો અભ્યાસ કરો';

  @override
  String get onbIntroPractiseBody =>
      'તમારા દિવસ મુજબ યોગ, શ્વાસ, ધ્યાન અને ઊંઘમાં મદદ.';

  @override
  String get onbIntroThinkTitle => 'મનની વાત કહો';

  @override
  String get onbIntroThinkBody => 'કોઈ પણ સમયે વાત કરવા માટે AI સાથી.';

  @override
  String get onbIntroPersonTitle => 'કોઈ વ્યક્તિ સુધી પહોંચો';

  @override
  String get onbIntroPersonBody =>
      'જ્યારે તમને માણસની સંભાળ જોઈએ ત્યારે સાઇકિયાટ્રિસ્ટ, સાઇકોલોજિસ્ટ અને કાઉન્સેલર.';

  @override
  String get onbGoalsEye => 'તમારાં લક્ષ્યો';

  @override
  String get onbGoalsTitle => 'તમને શું વધુ જોઈએ છે?';

  @override
  String get onbGoalsBody =>
      'જેટલાં બંધબેસે તેટલાં પસંદ કરો. આનાથી તમારી પહેલી દિનચર્યા ઘડાય છે.';

  @override
  String get onbGoalSleep => 'સારી ઊંઘ';

  @override
  String get onbGoalCalm => 'વધુ શાંતિ';

  @override
  String get onbGoalStress => 'તણાવ સંભાળવો';

  @override
  String get onbGoalMood => 'મૂડ સુધારવો';

  @override
  String get onbGoalFocus => 'વધુ ધ્યાન કેન્દ્રિત કરવું';

  @override
  String get onbGoalHabit => 'દૈનિક ટેવ બનાવવી';

  @override
  String get onbConcernsEye => 'અત્યારે';

  @override
  String get onbConcernsTitle => 'તાજેતરમાં કોઈ વાત તમને પરેશાન કરે છે?';

  @override
  String get onbConcernsBody => 'વૈકલ્પિક. જે લાગુ પડે તે પસંદ કરો.';

  @override
  String get onbConcernsWhy =>
      'અમે કેમ પૂછીએ છીએ: આ જવાબો ફક્ત સૂચનોને તમારા મુજબ બનાવે છે. તે નિદાન નથી અને તમે પસંદ ન કરો ત્યાં સુધી ક્યારેય શેર થતા નથી.';

  @override
  String get onbConcernWindingDown => 'મન શાંત કરવામાં તકલીફ';

  @override
  String get onbConcernWorry => 'ચિંતા જે મનમાંથી જતી નથી';

  @override
  String get onbConcernLowEnergy => 'ઓછી ઊર્જા કે ઉદાસ મૂડ';

  @override
  String get onbConcernLonely => 'એકલતા અનુભવવી';

  @override
  String get onbConcernPressure => 'કામ કે અભ્યાસનું દબાણ';

  @override
  String get onbDayEye => 'તમારો દિવસ';

  @override
  String get onbDayTitle => 'તમારો સામાન્ય દિવસ કેવો હોય છે?';

  @override
  String get onbDayBody => 'જેથી સૂચનો તમને અનુકૂળ સમયે આવે.';

  @override
  String get onbDayDesk => 'મોટા ભાગે ડેસ્ક પર';

  @override
  String get onbDayOnFeet => 'દિવસનો મોટો ભાગ ઊભા રહીને';

  @override
  String get onbDayShifts => 'શિફ્ટ કે અનિયમિત સમય';

  @override
  String get onbDayCaring => 'ઘરે બીજાની સંભાળ';

  @override
  String get onbDayStudying => 'અભ્યાસ';

  @override
  String get onbSleepEye => 'ઊંઘ';

  @override
  String get onbSleepTitle => 'આ મહિને તમારી ઊંઘ કેવી રહી છે?';

  @override
  String get onbSleepBody => 'જે તમારા જેવું સૌથી વધુ લાગે તે પસંદ કરો.';

  @override
  String get onbSleepWhy =>
      'ઊંઘના જવાબો અમને તમારા સૂતાં પહેલાં શાંત થવાનો સમય નક્કી કરવામાં મદદ કરે છે. તમે આ છોડીને પછી ઉમેરી શકો છો.';

  @override
  String get onbSleepEasily => 'મને સહેલાઈથી ઊંઘ આવી જાય છે';

  @override
  String get onbSleepSlow => 'મને ઊંઘ આવતાં વાર લાગે છે';

  @override
  String get onbSleepWakeNight => 'હું રાત્રે જાગી જાઉં છું';

  @override
  String get onbSleepWakeEarly => 'મારી ઊંઘ બહુ વહેલી ઊડી જાય છે';

  @override
  String get onbSleepVaries => 'તે ઘણું બદલાતું રહે છે';

  @override
  String get onbExperienceEye => 'અનુભવ';

  @override
  String get onbExperienceTitle => 'શું તમે યોગ કે ધ્યાન અજમાવ્યું છે?';

  @override
  String get onbExperienceBody =>
      'કોઈ સાચું સ્તર નથી. તમે જ્યાં છો ત્યાંથી અમે શરૂ કરીશું.';

  @override
  String get onbExperienceNew => 'બંને નવાં છે';

  @override
  String get onbExperienceYoga => 'થોડો યોગ';

  @override
  String get onbExperienceMeditation => 'થોડું ધ્યાન';

  @override
  String get onbExperienceRegular => 'હું નિયમિત અભ્યાસ કરું છું';

  @override
  String get onbExperienceChair => 'મને બેસીને કે ખુરશી પર અભ્યાસ ગમે છે';

  @override
  String get onbExperienceChairNote => 'અમે પહેલાં ખુરશીના વિકલ્પો આપીશું';

  @override
  String get onbPrefsEye => 'પસંદગીઓ';

  @override
  String get onbPrefsTitle => 'તમને શું કરવું ગમશે?';

  @override
  String get onbPrefsBody =>
      'શરૂઆત માટે થોડાં પસંદ કરો. તમારી દિનચર્યા આના પર આધારિત રહેશે.';

  @override
  String get onbPrefBreathing => 'શ્વાસની કસરતો';

  @override
  String get onbPrefMeditation => 'માર્ગદર્શિત ધ્યાન';

  @override
  String get onbPrefYoga => 'હળવો યોગ';

  @override
  String get onbPrefSleepAudio => 'ઊંઘ માટે ઑડિયો';

  @override
  String get onbPrefJournalling => 'જર્નલ માટે પ્રશ્નો';

  @override
  String get onbPrefWalks => 'ટૂંકી ચાલ';

  @override
  String get onbCheckEye => 'સુખાકારી ચેક';

  @override
  String get onbAssessTitle => 'શરૂઆત માટે એક ટૂંકો ચેક';

  @override
  String get onbAssessBody =>
      'સોળ પ્રશ્નો, લગભગ પાંચ મિનિટ. તે તમને પહેલું ચિત્ર આપે છે અને તમારો પ્લાન તમારા મુજબ બનાવે છે.';

  @override
  String get onbAssessCta => 'ચેક શરૂ કરો';

  @override
  String get onbAssessLater => 'આ પછી કરો';

  @override
  String get onbAssessScreeningTitle => 'સ્ક્રીનિંગ, નિદાન નહીં';

  @override
  String get onbAssessScreeningBody => 'ફક્ત લાયક નિષ્ણાત જ નિદાન કરી શકે છે.';

  @override
  String get onbAssessPauseTitle => 'જરૂર લાગે ત્યારે થોભો';

  @override
  String get onbAssessPauseBody =>
      'તમારા જવાબો સેવ રહે છે અને તમે પાછા આવી શકો છો.';

  @override
  String get onbAssessPrivateTitle => 'ફક્ત તમારા માટે ખાનગી';

  @override
  String get onbAssessPrivateBody =>
      'તમે શેર ન કરો ત્યાં સુધી કોઈ તમારા જવાબો જોતું નથી.';

  @override
  String get onbConsentEye => 'સંમતિ અને ગોપનીયતા';

  @override
  String get onbConsentTitle => 'તમારો ડેટા, તમારી પસંદગી';

  @override
  String get onbConsentBody =>
      'ચેક કામ કરે તે માટે પહેલી બે જરૂરી છે. બાકીની તમારી મરજી.';

  @override
  String get onbConsentCta => 'સંમત થાઓ અને આગળ વધો';

  @override
  String get onbConsentWhy =>
      'તમે સેટિંગ્સમાં આમાંથી કોઈ પણ બદલી શકો છો અને ગમે ત્યારે તમારો ડેટા ડિલીટ કરી શકો છો.';

  @override
  String get onbConsentProcess => 'મારાં પરિણામો બતાવવા મારા જવાબો પ્રોસેસ કરો';

  @override
  String get onbConsentProcessNote => 'સુખાકારી ચેક માટે જરૂરી';

  @override
  String get onbConsentPersonalise => 'સૂચનો મારા મુજબ બનાવવા મારા જવાબો વાપરો';

  @override
  String get onbConsentPersonaliseNote => 'પર્સનલાઇઝેશન માટે જરૂરી';

  @override
  String get onbConsentCompanion => 'AI સાથીને મારાં પરિણામોનો ઉલ્લેખ કરવા દો';

  @override
  String get onbConsentResearch => 'અનામી ડેટાથી Mettafyને સુધારવામાં મદદ કરો';

  @override
  String get onbConsentNeeded =>
      'સુખાકારી ચેક માટે પહેલી બે જરૂરી છે. ચેક વિના પણ તમે આગળ વધી શકો છો.';

  @override
  String get onbContinueWithoutCheck => 'ચેક વિના આગળ વધો';

  @override
  String get onbMediaConsentTitle => 'અવાજ અને વિડિયો ચેક-ઇન';

  @override
  String get onbMediaConsentNote => 'વૈકલ્પિક · અલગથી પૂછાય છે';

  @override
  String get onbMediaConsentBody =>
      'આનાથી તમે પછી ટૂંકાં માર્ગદર્શિત રેકોર્ડિંગ અજમાવી શકો છો. તમે શરૂ ન કરો ત્યાં સુધી કંઈ રેકોર્ડ થતું નથી, રેકોર્ડિંગ ન હોય તો કંઈ અટકતું નથી, અને તમે ગમે ત્યારે સેટિંગ્સમાં આ પાછું ખેંચી શકો છો.';

  @override
  String onbQuestionOf(int number, int total) {
    return '$totalમાંથી પ્રશ્ન $number';
  }

  @override
  String get onbNextQuestion => 'આગલો પ્રશ્ન';

  @override
  String get onbPauseCheck => 'થોભો અને પછી પૂરું કરો';

  @override
  String get onbSkipQuestion => 'આ પ્રશ્ન છોડો';

  @override
  String get onbFinishCheck => 'ચેક પૂરો કરો';

  @override
  String get onbCheckPausedToast =>
      'તમારા જવાબો સેવ છે. મૂલ્યાંકન વિભાગમાંથી ગમે ત્યારે ચેક ચાલુ કરો.';

  @override
  String get onbAnalysingTitle => 'તમારા જવાબો એકસાથે જોઈ રહ્યા છીએ';

  @override
  String get onbAnalysingBody =>
      'આમાં થોડી સેકન્ડ લાગે છે. કંઈ પણ તમારા એકાઉન્ટની બહાર જતું નથી.';

  @override
  String get onbAnalysingCta => 'મારું શરૂઆતનું ચિત્ર જુઓ';

  @override
  String get onbAnalysingReadyLabel => 'તમારું શરૂઆતનું ચિત્ર તૈયાર છે';

  @override
  String get onbAnalysingWorking => 'કામ ચાલુ છે';

  @override
  String get onbAnalysingReady => 'તૈયાર';

  @override
  String get onbProfileEye => 'તમારી સુખાકારી પ્રોફાઇલ';

  @override
  String get onbProfileTitle => 'તમારું શરૂઆતનું ચિત્ર';

  @override
  String get onbProfileBody =>
      'તમે આજે અમને જે કહ્યું તેના આધારે. આ સ્ક્રીનિંગ છે, નિદાન નથી.';

  @override
  String get onbProfileUnavailable =>
      'અત્યારે તમારા ચેકનો સ્કોર કાઢી શકાયો નહીં. મૂલ્યાંકન વિભાગમાંથી તમે તે ગમે ત્યારે કરી શકો છો.';

  @override
  String get onbRecsEye => 'તમારા માટે સૂચવેલ';

  @override
  String get onbRecsTitle => 'અમે સૂચવીએ છીએ કે તમે અહીંથી શરૂ કરો';

  @override
  String get onbRecsBody =>
      'તમે અમને જે કહ્યું તેમાંથી તમારી રોજની યોજના શરૂ થાય છે. તેમાંનું દરેક સૂચન જણાવે છે કે તે ત્યાં કેમ છે.';

  @override
  String get onbRecsGoalBody =>
      'તમે આ પસંદ કર્યું. તમારી રોજની યોજના તેને ધ્યાનમાં રાખે છે.';

  @override
  String get onbRecsNoGoals =>
      'તમે કોઈ લક્ષ્ય પસંદ કર્યું નથી, તેથી તમારી યોજના હળવા મિશ્રણથી શરૂ થાય છે. છતાં દરેક સૂચન જણાવે છે કે તે ત્યાં કેમ છે.';

  @override
  String get onbRoutineEye => 'તમારી પહેલી દિનચર્યા';

  @override
  String onbRoutineTitle(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes મિનિટમાં સમાતો દિવસ',
      one: '1 મિનિટમાં સમાતો દિવસ',
    );
    return '$_temp0';
  }

  @override
  String get onbRoutineLighter => 'હાલ પૂરતો હળવો દિવસ';

  @override
  String get onbRoutineBody =>
      'કોઈ પણ દિવસે, કંઈ પણ બદલો કે છોડો. હળવો પ્લાન હંમેશાં એક ટૅપ દૂર છે.';

  @override
  String onbRoutineSlotBody(int minutes) {
    return 'લગભગ $minutes મિનિટ';
  }

  @override
  String get onbRoutineCta => 'બરાબર છે';

  @override
  String get onbRoutineEdit => 'દિનચર્યા બદલો';

  @override
  String get onbRoutineEmpty =>
      'હજી કંઈ પ્લાન કરેલું નથી. મારી સુખાકારીમાંથી જ્યારે ઇચ્છો ત્યારે એક નાની વસ્તુ ઉમેરો.';

  @override
  String get onbEditRoutineTitle => 'તમારી પહેલી દિનચર્યા બદલો';

  @override
  String get onbEditRoutineBody =>
      'જે મદદ કરે તે રાખો. પછી કોઈ પણ દિવસે કંઈ પણ બદલી કે છોડી શકો છો.';

  @override
  String get onbDoneEye => 'બધું તૈયાર';

  @override
  String get onbDoneTitleShort => 'તમે તૈયાર છો';

  @override
  String onbDoneTitle(String name) {
    return 'તમે તૈયાર છો, $name';
  }

  @override
  String get onbDoneBody =>
      'તમારી દિનચર્યા આજથી શરૂ થાય છે, અને જ્યારે પણ તમે વાત કરવા ઇચ્છો ત્યારે સાથી અહીં છે.';

  @override
  String get onbGoHome => 'હોમ પર જાઓ';

  @override
  String get onbChapterAccount => 'ખાતું';

  @override
  String get onbChapterAboutYou => 'તમારા વિશે';

  @override
  String get onbChapterCheck => 'ચેક-ઇન';

  @override
  String get onbChapterPlan => 'તમારી યોજના';

  @override
  String get setupCardTitle => 'Mettafy ને તમારું બનાવો';

  @override
  String get setupCardBody =>
      'ત્રણ નાના ભાગ, જેથી સૂચનો તમને અનુરૂપ બને. કોઈપણ ક્રમમાં, અનુકૂળ હોય ત્યારે કરો.';

  @override
  String get setupAboutTime => 'લગભગ 2 મિનિટ';

  @override
  String get setupCheckTime => 'લગભગ 5 મિનિટ';

  @override
  String get setupRoutineTime => 'લગભગ 1 મિનિટ';

  @override
  String setupProgress(int done, int total) {
    return '$total માંથી $done પૂર્ણ';
  }

  @override
  String get setupNotNow => 'હમણાં નહીં';

  @override
  String get setupDoneTitle => 'બધું તૈયાર છે';

  @override
  String get setupDoneBody =>
      'Mettafy હવે તમે જણાવ્યા મુજબ છે. સેટિંગ્સમાં ગમે ત્યારે બદલી શકો છો.';

  @override
  String get setupGotIt => 'સમજાયું';

  @override
  String get setupSaved => 'સાચવ્યું. તમારા સૂચનો હવે આનો ઉપયોગ કરે છે.';

  @override
  String get profSlotMorning => 'સવાર';

  @override
  String get profSlotMorningDetail => 'હળવું સ્ટ્રેચિંગ અને ચેક-ઇન';

  @override
  String get profSlotMidday => 'બપોર';

  @override
  String get profSlotMiddayDetail => 'શ્વાસનો ટૂંકો રીસેટ';

  @override
  String get profSlotEvening => 'સાંજ';

  @override
  String get profSlotEveningDetail => 'આજનો દિવસ કેવો રહ્યો?';

  @override
  String get profSlotWindDown => 'આરામનો સમય';

  @override
  String get profSlotWindDownDetail => 'ઊંઘ માટે બોડી સ્કેન';

  @override
  String get profTopicAppointments => 'એપોઇન્ટમેન્ટ રિમાઇન્ડર';

  @override
  String get profTopicAppointmentsDetail => 'આગલા દિવસે અને 10 મિનિટ પહેલાં';

  @override
  String get profTopicResults => 'પરિણામો તૈયાર છે';

  @override
  String get profTopicResultsDetail =>
      'જ્યારે કોઈ ચકાસણી કે રિપોર્ટ વાંચવા માટે તૈયાર હોય';

  @override
  String get profTopicInsights => 'સાપ્તાહિક સમીક્ષા';

  @override
  String get profTopicInsightsDetail =>
      'રવિવારની સાંજે, તમારા અઠવાડિયા પર એક ટૂંકી નજર';

  @override
  String get profTopicCompanion => 'સાથીના ચેક-ઇન';

  @override
  String get profTopicCompanionDetail =>
      'વાતચીત ફરી શરૂ કરવા માટે ક્યારેક હળવું યાદ અપાવવું';

  @override
  String get profConsentAccountTitle => 'મારું એકાઉન્ટ ચલાવવું';

  @override
  String get profConsentAccountBody =>
      'મારી પ્રોફાઇલ, ચેક-ઇન અને પરિણામો સાચવવા, જેથી Mettafy મારા માટે કામ કરે.';

  @override
  String get profConsentPersonalisationTitle => 'સૂચનો વ્યક્તિગત બનાવવાં';

  @override
  String get profConsentPersonalisationBody =>
      'દિનચર્યા, સૂચનો અને વલણો ઘડવા માટે મારા જવાબો અને પ્રવૃત્તિનો ઉપયોગ કરવો.';

  @override
  String get profConsentClinicalTitle => 'મારા પ્રોફેશનલ સાથે શેર કરવું';

  @override
  String profConsentClinicalBody(String pro) {
    return 'હું પસંદ કરું તે પરિણામો અને સારાંશ $pro ને જોવા દેવા, ફક્ત બુક કરેલા કન્સલ્ટેશન માટે.';
  }

  @override
  String get profConsentAiTitle => 'AI પ્રોસેસિંગ';

  @override
  String get profConsentAiBody =>
      'મને જવાબ આપવા માટે AI સાથીને મારાં પરિણામો અને ચેક-ઇન વાંચવા દેવા. તે ક્લિનિશિયન નથી.';

  @override
  String get profConsentAudioTitle => 'અવાજનું રેકોર્ડિંગ';

  @override
  String get profConsentAudioBody =>
      'વૉઇસ ચેક-ઇન માટે મારો અવાજ રેકોર્ડ કરવો. હું પસંદ ન કરું ત્યાં સુધી સાચવવામાં આવતો નથી, અને પછી 7 દિવસ બાદ ડિલીટ થાય છે.';

  @override
  String get profConsentVideoTitle => 'વીડિયો રેકોર્ડિંગ';

  @override
  String get profConsentVideoBody =>
      'ચેક-ઇન માટે વીડિયો રેકોર્ડ કરવો. ફક્ત એ સેશન માટે વપરાય છે, લાગણીઓ માટે ક્યારેય વિશ્લેષણ થતું નથી.';

  @override
  String get profConsentRemindersTitle => 'રિમાઇન્ડર';

  @override
  String get profConsentRemindersBody =>
      'મારી દિનચર્યા અને એપોઇન્ટમેન્ટ માટે મને હળવા રિમાઇન્ડર મોકલવા.';

  @override
  String get profConsentImprovementTitle => 'Mettafyને બહેતર બનાવવામાં મદદ';

  @override
  String get profConsentImprovementBody =>
      'સંશોધન અને પ્રોડક્ટ સુધારવા માટે ઓળખ દૂર કરેલો, એકત્રિત ડેટા વાપરવો. મારા ક્લિનિકલ કે મીડિયા ડેટા પર મૉડલ તાલીમ માટે ક્યારેય ઉપયોગ થતો નથી.';

  @override
  String get profYourProfessional => 'તમારા પ્રોફેશનલ';

  @override
  String get profViaOnboarding => 'શરૂઆતનું સેટઅપ';

  @override
  String get profViaSettings => 'સેટિંગ્સ';

  @override
  String get profViaVoiceCheckIn => 'વૉઇસ ચેક-ઇન';

  @override
  String get profViaBooking => 'બુકિંગ';

  @override
  String get profViaCompanion => 'સાથી';

  @override
  String get profRetRecordings => 'અવાજ અને વીડિયો રેકોર્ડિંગ';

  @override
  String get profRetRecordingsKept => 'તમે પસંદ ન કરો ત્યાં સુધી સાચવાતાં નથી';

  @override
  String get profRetRecordingsDetail =>
      'જો તમે રેકોર્ડિંગ સાચવો, તો તે 7 દિવસ પછી ડિલીટ થાય છે.';

  @override
  String get profRetConversations => 'સાથી સાથેની વાતચીત';

  @override
  String get profRetConversationsKept => 'તમે ડિલીટ ન કરો ત્યાં સુધી';

  @override
  String get profRetConversationsDetail => 'કોઈ પણ સમયે એક કે બધી ડિલીટ કરો.';

  @override
  String get profRetCheckIns => 'ચેક-ઇન અને મૂડ';

  @override
  String get profRetWhileOpen => 'તમારું એકાઉન્ટ ચાલુ હોય ત્યાં સુધી';

  @override
  String get profRetDeletedWithAccount => 'તમારા એકાઉન્ટ સાથે ડિલીટ થાય છે.';

  @override
  String get profRetScreening => 'સ્ક્રીનિંગનાં પરિણામો';

  @override
  String get profRetClinicalNotes => 'ક્લિનિકલ નોંધો';

  @override
  String get profRetClinicalNotesKept => 'કાયદો જેટલું કહે તેટલું';

  @override
  String get profRetClinicalNotesDetail =>
      'તબીબી રેકોર્ડના નિયમો હેઠળ તમારા પ્રોફેશનલ દ્વારા લખાય અને રાખવામાં આવે છે.';

  @override
  String get profSeeYou => 'તમે';

  @override
  String get profSeeYouSees => 'તમારા એકાઉન્ટમાંનું બધું.';

  @override
  String get profSeePro => 'તમારા પ્રોફેશનલ';

  @override
  String get profSeeProSees =>
      'બુક કરેલા કન્સલ્ટેશન માટે તમે શેર કરો એટલું જ. તમે શેર કરવાનું બંધ કરો ત્યારે ઍક્સેસ પૂરો થાય છે.';

  @override
  String get profSeeProNever =>
      'સાથી સાથેની તમારી વાતચીત, સિવાય કે તમે સારાંશ શેર કરો.';

  @override
  String get profSeeAi => 'AI સાથી';

  @override
  String get profSeeAiSees =>
      'AI પ્રોસેસિંગ ચાલુ હોય ત્યાં સુધી તમારાં પરિણામો અને ચેક-ઇન.';

  @override
  String get profSeeAiNever =>
      'ક્લિનિકલ નોંધો. તે શેર કરેલો કેર પ્લાન વાંચી શકે છે, પણ ક્યારેય બદલી શકતું નથી.';

  @override
  String get profSeeAdmins => 'Mettafy એડમિનિસ્ટ્રેટર';

  @override
  String get profSeeAdminsSees =>
      'સંચાલન માટે એકાઉન્ટની સ્થિતિ અને સલામતી સંબંધિત ઘટનાઓ.';

  @override
  String get profSeeAdminsNever =>
      'કોઈ પણ નોંધ, પરિણામ કે વાતચીતની અંદરની વિગતો.';

  @override
  String get profSeeOthers => 'નોકરીદાતા અને અન્ય';

  @override
  String get profSeeOthersSees => 'તમારા વિશે કંઈ જ નહીં.';

  @override
  String get profSeeOthersNever => 'કોઈ પણ વ્યક્તિગત ડેટા, ક્યારેય નહીં.';

  @override
  String get profGrantNothing => 'અત્યારે કંઈ નહીં';

  @override
  String get profGrantCatScreening => 'સ્ક્રીનિંગનાં પરિણામો';

  @override
  String get profGrantCatTrends => 'વલણો';

  @override
  String get profGrantCatAiSummaries => 'AI સારાંશ';

  @override
  String get profGrantCatCheckIns => 'ચેક-ઇન';

  @override
  String get profGoalSleep => 'વધુ સારી ઊંઘ';

  @override
  String get profGoalCalm => 'વધુ શાંતિ અનુભવવી';

  @override
  String get profGoalStress => 'તણાવ સંભાળવો';

  @override
  String get profGoalMood => 'મૂડ સુધારવો';

  @override
  String get profGoalFocus => 'વધુ સારું ધ્યાન કેન્દ્રિત કરવું';

  @override
  String get profGoalHabit => 'રોજની આદત બનાવવી';

  @override
  String get profDeviceBrowser => 'આ બ્રાઉઝર';

  @override
  String get profDevicePhone => 'આ ફોન';

  @override
  String get profDeviceIos => 'આ iPhone કે iPad';

  @override
  String get profDeviceWindows => 'આ Windows કમ્પ્યુટર';

  @override
  String get profDeviceMac => 'આ Mac';

  @override
  String get profDeviceOther => 'આ ડિવાઇસ';

  @override
  String get profDeviceActiveNow => 'હમણાં સક્રિય';

  @override
  String get profTopicAll => 'બધું';

  @override
  String get profTopicSleep => 'ઊંઘ';

  @override
  String get profTopicStress => 'તણાવ';

  @override
  String get profTopicMood => 'મૂડ';

  @override
  String get profTopicCare => 'સારવાર મેળવવી';

  @override
  String get profTopicPrivacy => 'ગોપનીયતા';

  @override
  String get profGuideSleepTitle =>
      'આરામ કરીને ઊંઘ સુધી પહોંચવામાં સમય કેમ લાગે છે';

  @override
  String get profGuideSleepSummary =>
      'ઊંઘ પહેલાંના કલાકમાં શું થાય છે, અને તેમાં મદદ કરવાની ત્રણ નાની રીતો.';

  @override
  String get profGuideSleepBody1 =>
      'તમે સૂઈ જાઓ તેના ઘણા પહેલાંથી તમારું શરીર ઊંઘની તૈયારી શરૂ કરી દે છે. તેજ સ્ક્રીન, કામના મેસેજ અને દોડતા વિચારો આ પ્રક્રિયાને મોડી કરી શકે છે.';

  @override
  String get profGuideSleepBody2 =>
      'આરામ કરવાનો એક નક્કી સમય રાખો, ત્યાર પછી લાઇટ ધીમી કરો, અને પથારીમાં ગયા પછી ટૂંકું બોડી સ્કેન કરો.';

  @override
  String get profGuideSleepBody3 =>
      'જો ઊંઘની તકલીફ ઘણાં અઠવાડિયાં સુધી રહે કે તમારા દિવસોને અસર કરે, તો કોઈ પ્રોફેશનલ સાથે વાત કરો.';

  @override
  String get profGuideStressTitle => 'તણાવ: તે શું છે અને શું મદદ કરે છે';

  @override
  String get profGuideStressSummary =>
      'તણાવ એક સામાન્ય પ્રતિક્રિયા છે. તેને વહેલો ઓળખવાની અને ઓછો કરવાની રીત અહીં છે.';

  @override
  String get profGuideStressBody1 =>
      'થોડા સમયનો તણાવ આપણને પગલાં લેવામાં મદદ કરે છે. જ્યારે તે સતત ચાલુ રહે, ત્યારે ઊંઘ, મૂડ અને ધ્યાન પર અસર થઈ શકે છે.';

  @override
  String get profGuideStressBody2 =>
      'લાંબા ઉચ્છ્વાસ સાથે ધીમો શ્વાસ, ટૂંકું ચાલવું, કે તમે જે અનુભવો છો તેને નામ આપવું, થોડી મિનિટોમાં તેને ઓછો કરી શકે છે.';

  @override
  String get profGuideLowTitle => 'ઉદાસ દિવસો અને તેમનો સામનો કેવી રીતે કરવો';

  @override
  String get profGuideLowSummary =>
      'જ્યારે બધું ભારે લાગે ત્યારે માટે નાનાં પગલાં.';

  @override
  String get profGuideLowBody1 =>
      'ઉદાસ દિવસે નાનું લક્ષ્ય રાખો: એક ગ્લાસ પાણી, કોઈ મિત્રને એક મેસેજ, બહાર પાંચ મિનિટ.';

  @override
  String get profGuideLowBody2 =>
      'જો બે અઠવાડિયાં કે તેથી વધુ સમય સુધી મોટા ભાગના દિવસો મન ઉદાસ રહે, તો કોઈ પ્રોફેશનલ મદદ કરી શકે છે.';

  @override
  String get profGuideChooseTitle => 'પ્રોફેશનલ પસંદ કરવા';

  @override
  String get profGuideChooseSummary =>
      'મનોચિકિત્સક, સાયકોલોજિસ્ટ કે કાઉન્સેલર? દરેક શું કરે છે અને કેવી રીતે પસંદ કરવું.';

  @override
  String get profGuideChooseBody1 =>
      'મનોચિકિત્સકો તબીબી ડૉક્ટર છે, જે નિદાન કરી શકે છે અને દવા લખી શકે છે. સાયકોલોજિસ્ટ અને કાઉન્સેલર વાતચીત દ્વારા થેરાપી આપે છે.';

  @override
  String get profGuideChooseBody2 =>
      'તમે ભાષા, દિવસનો સમય અને રીત પ્રમાણે ફિલ્ટર કરી શકો છો, અને કોઈ પણ સમયે પ્રોફેશનલ બદલી શકો છો.';

  @override
  String get profGuideScreeningTitle => 'સ્ક્રીનિંગ પરિણામનો અર્થ શું છે';

  @override
  String get profGuideScreeningSummary =>
      'સ્ક્રીનિંગ પરિણામ વાતચીતની શરૂઆત છે, નિદાન નથી.';

  @override
  String get profGuideScreeningBody1 =>
      'પ્રશ્નાવલિઓ એવાં ક્ષેત્રો બતાવે છે જેના પર ધ્યાન આપવા જેવું છે. ફક્ત લાયક પ્રોફેશનલ જ નિદાન કરી શકે છે.';

  @override
  String get profGuideScreeningBody2 =>
      'પરિણામો તટસ્થ શ્રેણીઓમાં બતાવવામાં આવે છે અને તે કોણ જુએ તે તમે નક્કી કરો છો.';

  @override
  String get profGuideDataTitle => 'તમારો ડેટા, તમારી પસંદગી';

  @override
  String get profGuideDataSummary =>
      'Mettafy શું રાખે છે, કેટલા સમય માટે, અને તેને તમારી સાથે કેવી રીતે લઈ જવો.';

  @override
  String get profGuideDataBody1 =>
      'તમારા ડેટાના દરેક ઉપયોગ માટે અલગ સંમતિ છે, અને કોઈ પણ વૈકલ્પિક સંમતિ તમે બંધ કરી શકો છો.';

  @override
  String get profGuideDataBody2 =>
      'સેટિંગ્સ, ગોપનીયતા અને ડેટામાં જઈને કૉપિ એક્સપોર્ટ કરો કે ડિલીટ કરવાની વિનંતી કરો.';

  @override
  String get profFaqTherapyQ => 'શું Mettafy થેરાપીનો વિકલ્પ છે?';

  @override
  String get profFaqTherapyA =>
      'ના. Mettafy રોજબરોજ તમારી સુખાકારીમાં સાથ આપે છે અને લાયક પ્રોફેશનલ સુધી પહોંચવામાં મદદ કરે છે. તે નિદાન કે સારવાર કરતું નથી.';

  @override
  String get profFaqClinicianQ => 'શું AI સાથી ક્લિનિશિયન છે?';

  @override
  String get profFaqClinicianA =>
      'ના. સાથી એક AI છે. તે તમને વિચારવામાં અને પ્રવૃત્તિઓ શોધવામાં મદદ કરી શકે છે, અને જ્યારે મદદરૂપ થાય ત્યારે તમને લોકો તરફ દોરશે.';

  @override
  String get profFaqWatchQ => 'શું કોઈ મારી વાતચીત જુએ છે?';

  @override
  String get profFaqWatchA =>
      'કોઈ તમારી વાતચીત પર રિયલ ટાઇમમાં નજર રાખતું નથી. Mettafy કટોકટી સેવા નથી. જો તમને તાત્કાલિક મદદની જરૂર હોય, તો હમણાં મદદનો ઉપયોગ કરો.';

  @override
  String get profFaqResultsQ => 'મારાં પરિણામો કોણ જોઈ શકે?';

  @override
  String get profFaqResultsA =>
      'ફક્ત તમે, સિવાય કે તમે બુક કરેલા કન્સલ્ટેશન માટે કોઈ પ્રોફેશનલ સાથે શેર કરવાનું પસંદ કરો. તમે કોઈ પણ સમયે શેર કરવાનું બંધ કરી શકો છો.';

  @override
  String get profFaqCrisisQ => 'શું કટોકટી સહાય Proનો ભાગ છે?';

  @override
  String get profFaqCrisisA =>
      'ના. હમણાં મદદ, કટોકટી હેલ્પલાઇન અને ગ્રાઉન્ડિંગ કસરતો દરેક માટે હંમેશાં મફત છે.';

  @override
  String get profFaqDeleteQ => 'હું મારો ડેટા કેવી રીતે ડિલીટ કરું?';

  @override
  String get profFaqDeleteA =>
      'સેટિંગ્સ, ગોપનીયતા અને ડેટામાં જાઓ. રેકોર્ડિંગ, વાતચીત અને પરિણામો દરેક એક જ પગલામાં ડિલીટ કરી શકાય છે, અથવા તમે આખું એકાઉન્ટ ડિલીટ કરી શકો છો.';

  @override
  String get profProfileTitle => 'પ્રોફાઇલ';

  @override
  String get profSettingsTitle => 'સેટિંગ્સ';

  @override
  String get profDisclaimer =>
      'Mettafy સુખાકારીમાં સાથ આપે છે. તે નિદાન કરતું નથી.';

  @override
  String get profResourcesTitle => 'સંસાધનો';

  @override
  String get profResourcesSubtitle =>
      'માર્ગદર્શિકાઓ, જવાબો અને જેમને કૉલ કરી શકાય તેવા લોકો.';

  @override
  String get profGuidesHeader => 'માર્ગદર્શિકાઓ';

  @override
  String get profCommonQuestions => 'સામાન્ય પ્રશ્નો';

  @override
  String profAccountCardLabel(String name) {
    return 'એકાઉન્ટ, $name';
  }

  @override
  String get profGroupAccount => 'એકાઉન્ટ';

  @override
  String get profPlanProSubtitle => 'Mettafy Pro. હમણાં મદદ હંમેશાં મફત છે';

  @override
  String get profPlanFreeSubtitle => 'મફત પ્લાન. હમણાં મદદ હંમેશાં મફત છે';

  @override
  String get profGroupPrivacy => 'ગોપનીયતા';

  @override
  String get profGroupPreferences => 'પસંદગીઓ';

  @override
  String get profAppearance => 'દેખાવ';

  @override
  String get profGroupSupport => 'સહાય';

  @override
  String get profHelpNow => 'હમણાં મદદ';

  @override
  String get profHelpNowSubtitle =>
      'કટોકટી હેલ્પલાઇન અને ગ્રાઉન્ડિંગ. હંમેશાં મફત.';

  @override
  String get profSecAccount => 'એકાઉન્ટ';

  @override
  String get profSecAccountSub => 'નામ, ઇમેઇલ, સાઇન-ઇન અને ડિવાઇસ';

  @override
  String get profSecAccountIntro =>
      'તમારી ઓળખ આપતી વિગતો, અને સાઇન ઇન કરેલાં ડિવાઇસ.';

  @override
  String get profSecNotifications => 'નોટિફિકેશન';

  @override
  String get profSecNotificationsSub => 'રિમાઇન્ડર, શાંત સમય, બધું થોભાવો';

  @override
  String get profSecNotificationsIntro =>
      'Mettafy તમને ક્યારે યાદ અપાવી શકે તે પસંદ કરો. નોટિફિકેશન લૉક સ્ક્રીન પર ક્યારેય પરિણામો, પ્રોફેશનલનાં નામ કે વાતચીતનું લખાણ બતાવતાં નથી.';

  @override
  String get profSecPrivacy => 'ગોપનીયતા અને ડેટા';

  @override
  String get profSecPrivacySub => 'ઍક્સેસ, એક્સપોર્ટ, ડિલીટ અને સંગ્રહ';

  @override
  String get profSecPrivacyIntro =>
      'તમારો ડેટા તમારો છે. શું રાખવામાં આવ્યું છે તે જુઓ, કૉપિ લો, અથવા અમને ડિલીટ કરવા કહો.';

  @override
  String get profSecConsents => 'સંમતિઓ';

  @override
  String get profSecConsentsSub =>
      'તમે શેના માટે સંમતિ આપી, ક્યારે, અને તેને કેવી રીતે બદલવી';

  @override
  String get profSecConsentsIntro =>
      'તમારા ડેટાના દરેક ઉપયોગ માટે અલગ સંમતિ છે. વૈકલ્પિક સંમતિઓ કોઈ પણ સમયે બંધ કરી શકાય છે, અને દરેક ફેરફાર નોંધાય છે.';

  @override
  String get profSecAccessibility => 'સુલભતા';

  @override
  String get profSecAccessibilitySub => 'લખાણનું કદ, ગતિ, કૅપ્શન, કૉન્ટ્રાસ્ટ';

  @override
  String get profSecAccessibilityIntro =>
      'Mettafyને વાંચવા, સાંભળવા અને વાપરવામાં સરળ બનાવો. તમારા ડિવાઇસનાં સેટિંગ્સનું પણ હંમેશાં ધ્યાન રાખવામાં આવે છે.';

  @override
  String get profSecSubscription => 'સબ્સ્ક્રિપ્શન';

  @override
  String get profSecSubscriptionSub => 'તમારો પ્લાન. હમણાં મદદ હંમેશાં મફત છે';

  @override
  String get profSecSubscriptionIntro =>
      'તમને અનુકૂળ પ્લાન પસંદ કરો. સલામતી સહાય ક્યારેય કોઈ પ્લાનનો ભાગ નથી.';

  @override
  String get profSecLanguage => 'ભાષા';

  @override
  String get profSecLanguageSub => 'Mettafy જે ભાષા બોલે છે';

  @override
  String get profSecLanguageIntro =>
      'જે સામગ્રીનો હજી અનુવાદ થયો નથી તે અંગ્રેજીમાં બતાવવામાં આવે છે.';

  @override
  String get profSecAppearance => 'દેખાવ';

  @override
  String get profSecAppearanceSub => 'લાઇટ, ડાર્ક કે તમારા ડિવાઇસ મુજબ';

  @override
  String get profSecAppearanceIntro =>
      'ડાર્ક એક પૂરી થીમ છે, ફક્ત રંગો ઉલટાવેલા નથી.';

  @override
  String get profSecHelp => 'મદદ અને કાનૂની';

  @override
  String get profSecHelpSub => 'સહાય, શરતો અને ગોપનીયતા સૂચના';

  @override
  String get profSecHelpIntro =>
      'જવાબો, વાત કરવા માટે લોકો, અને Mettafyને લાગુ પડતા દસ્તાવેજો.';

  @override
  String get profSaveIdle => 'તમારા એકાઉન્ટમાં, દરેક ડિવાઇસ પર સેવ થયું.';

  @override
  String get profSaveSaving => 'સેવ થઈ રહ્યું છે…';

  @override
  String get profSaveSaved => 'તમારા એકાઉન્ટમાં સેવ થયું.';

  @override
  String get profSaveFailed =>
      'હજી તમારા એકાઉન્ટમાં સેવ થયું નથી. આ ડિવાઇસ પર તે લાગુ છે; ફરી ઑનલાઇન થાઓ ત્યારે તેને ફરીથી બદલો.';

  @override
  String get profSearchGuides => 'માર્ગદર્શિકાઓ શોધો';

  @override
  String get profA11yTextSize => 'લખાણનું કદ';

  @override
  String profPercent(int percent) {
    return '$percent%';
  }

  @override
  String profPercentSpoken(int percent) {
    return '$percent ટકા';
  }

  @override
  String profA11yScaleNote(int percent) {
    return '$percent%. તમારા ડિવાઇસનું લખાણ કદ તેની ઉપર ઉમેરાય છે.';
  }

  @override
  String profA11yScaleNoteDefault(int percent) {
    return '$percent% · ડિફૉલ્ટ. તમારા ડિવાઇસનું લખાણ કદ તેની ઉપર ઉમેરાય છે.';
  }

  @override
  String get profA11yMotion => 'ગતિ';

  @override
  String get profA11yReduceMotion => 'ગતિ ઓછી કરો';

  @override
  String get profA11yReduceMotionSystem =>
      'તમારા ડિવાઇસનાં સેટિંગ્સમાં ચાલુ છે, તેથી Mettafy પહેલેથી સ્થિર રહે છે.';

  @override
  String get profA11yReduceMotionBody =>
      'વારંવાર ચાલતાં એનિમેશન બંધ કરે છે અને સ્લાઇડને બદલે હળવું ફેડ વાપરે છે.';

  @override
  String get profA11yBreathCount => 'સ્ક્રીન પર શ્વાસ ગણો';

  @override
  String get profA11yBreathCountBody => 'શ્વાસના વર્તુળની સાથે દેખાતી ગણતરી.';

  @override
  String get profA11yHearing => 'સાંભળવું';

  @override
  String get profA11yCaptions => 'કૅપ્શન ડિફૉલ્ટ રીતે ચાલુ';

  @override
  String get profA11yCaptionsBody =>
      'દરેક વીડિયો સેશન અને કન્સલ્ટેશન રેકોર્ડિંગ માટે.';

  @override
  String get profA11yTranscripts => 'ટ્રાન્સક્રિપ્ટ બતાવો';

  @override
  String get profA11yTranscriptsBody =>
      'દરેક ઑડિયો સેશન નીચે વાંચી શકાય તેવી ટ્રાન્સક્રિપ્ટ.';

  @override
  String get profA11ySeeing => 'જોવું અને સ્પર્શ';

  @override
  String get profA11yContrast => 'હાઈ કૉન્ટ્રાસ્ટ';

  @override
  String get profA11yContrastBody =>
      'વધુ ઘેરી કિનારીઓ અને લખાણ. ફક્ત રંગ પરથી ક્યારેય અર્થ નક્કી થતો નથી.';

  @override
  String get profA11yHaptics => 'હૅપ્ટિક્સ';

  @override
  String get profA11yHapticsBody =>
      'શ્વાસના સંકેતો અને પુષ્ટિ માટે હળવું વાઇબ્રેશન.';

  @override
  String get profA11yScreenReaders =>
      'Mettafy TalkBack, VoiceOver અને કીબોર્ડ નેવિગેશન સાથે કામ કરે છે. દરેક કંટ્રોલનું લેબલ અને દેખાતી ફોકસ રિંગ હોય છે.';

  @override
  String profA11yPreviewLabel(int percent) {
    return '$percent ટકા પર પ્રીવ્યૂ';
  }

  @override
  String get profA11yPreview => 'પ્રીવ્યૂ';

  @override
  String get profA11yPreviewTitle => 'વધુ સ્થિર સાંજ';

  @override
  String get profA11yPreviewBody =>
      'છેલ્લા 7 માંથી 5 દિવસ તમે ચેક-ઇન કર્યું, અને આરામ કરવામાં તમને હવે ઓછો સમય લાગે છે.';

  @override
  String get profErrorGeneric => 'કંઈક ખોટું થયું. ફરી પ્રયાસ કરો.';

  @override
  String get profYourDetails => 'તમારી વિગતો';

  @override
  String get profChangePassword => 'પાસવર્ડ બદલો';

  @override
  String get profTwoStepSetupTitle => 'ટુ-સ્ટેપ વેરિફિકેશન સેટ કરો';

  @override
  String get profNameRequired => 'અમે તમને શું કહીને બોલાવીએ તે જણાવો';

  @override
  String get profDetailsSaved => 'વિગતો સેવ થઈ';

  @override
  String get profCallYouLabel => 'અમે તમને શું કહીને બોલાવીએ?';

  @override
  String get profFullName => 'પૂરું નામ';

  @override
  String get profFullNameHelper =>
      'તમે જે પ્રોફેશનલ સાથે બુક કરો તેમને બતાવવામાં આવે છે.';

  @override
  String get profChangeEmailNote => 'તમારો ઇમેઇલ બદલવા માટે સહાયનો સંપર્ક કરો.';

  @override
  String get profSave => 'સેવ કરો';

  @override
  String get profCurrentPasswordRequired => 'તમારો હાલનો પાસવર્ડ દાખલ કરો';

  @override
  String get profPasswordRule =>
      'ઓછામાં ઓછા 12 અક્ષર. એક નાનું વાક્ય સારું કામ કરે છે.';

  @override
  String get profPasswordsDiffer => 'બંને નવા પાસવર્ડ અલગ છે';

  @override
  String get profPasswordChanged => 'પાસવર્ડ બદલાયો';

  @override
  String get profCurrentPassword => 'હાલનો પાસવર્ડ';

  @override
  String get profNewPassword => 'નવો પાસવર્ડ';

  @override
  String get profNewPasswordAgain => 'નવો પાસવર્ડ ફરીથી';

  @override
  String get profCodeRequired => '6 અંકનો કોડ દાખલ કરો';

  @override
  String get profTwoStepOn => 'ટુ-સ્ટેપ વેરિફિકેશન ચાલુ છે';

  @override
  String get profTwoStepLoadError => 'અમે સેટઅપ શરૂ કરી શક્યા નહીં';

  @override
  String get profTwoStepStep1 =>
      '1. ઑથેન્ટિકેટર ઍપમાં (જેમ કે Google Authenticator કે Microsoft Authenticator) એકાઉન્ટ ઉમેરો અને સેટઅપ કી દાખલ કરવાનું પસંદ કરો.';

  @override
  String get profSetupKeyCaption => 'સેટઅપ કી · Mettafy';

  @override
  String profSetupKeyLabel(String key) {
    return 'સેટઅપ કી $key';
  }

  @override
  String get profCopySetupKey => 'સેટઅપ કી કૉપિ કરો';

  @override
  String get profKeyCopied => 'કી કૉપિ થઈ';

  @override
  String get profTwoStepTimeBased =>
      'પૂછવામાં આવે તો \"time based\" પસંદ કરો. આ કી ખાનગી રાખો.';

  @override
  String get profTwoStepStep2 => '2. ઍપ જે 6 અંકનો કોડ બતાવે તે દાખલ કરો.';

  @override
  String get profCode => 'કોડ';

  @override
  String get profChecking => 'ચકાસી રહ્યા છીએ…';

  @override
  String get profTurnOn => 'ચાલુ કરો';

  @override
  String get profConsentsLoadError => 'અમે તમારી સંમતિઓ લોડ કરી શક્યા નહીં';

  @override
  String get profCheckConnection => 'તમારું કનેક્શન તપાસો અને ફરી પ્રયાસ કરો.';

  @override
  String get profConsentsIntro =>
      'કોઈ સંમતિ બંધ કરવાથી હવેથી એ ઉપયોગ બંધ થાય છે. પહેલેથી સાચવેલું ડિલીટ થતું નથી; તે તમે ગોપનીયતા અને ડેટામાં કરી શકો છો.';

  @override
  String get profAuditTrail => 'ફેરફારોનો રેકોર્ડ';

  @override
  String get profAuditTrailBody => 'તમે કરેલી દરેક પસંદગી, સૌથી નવી પહેલાં.';

  @override
  String get profShowFewer => 'ઓછું બતાવો';

  @override
  String profShowAllChanges(int count) {
    return 'બધા $count ફેરફારો બતાવો';
  }

  @override
  String get profConsentOffPersonalisation =>
      'સૂચનો અને દિનચર્યા તમારા પ્રમાણે બદલાવાનું બંધ થશે, અને વલણો અપડેટ થવાનું બંધ થશે. તમારી દિનચર્યા જેમ છે તેમ રહેશે.';

  @override
  String profConsentOffClinical(String pro) {
    return '$pro હવે તમે શેર કરેલું કંઈ જોઈ શકશે નહીં. તમારી એપોઇન્ટમેન્ટ બુક જ રહેશે.';
  }

  @override
  String get profConsentOffAi =>
      'સાથી તમારાં પરિણામો અને ચેક-ઇન વાંચવાનું બંધ કરશે. તે હજી પણ તમારી સાથે સામાન્ય વાતચીત કરી શકે છે.';

  @override
  String get profConsentOffAudio =>
      'વૉઇસ ચેક-ઇન ઉપલબ્ધ નહીં રહે. તમે હંમેશાં ટાઇપ કરી શકો છો.';

  @override
  String get profConsentOffVideo =>
      'વીડિયો ચેક-ઇન ઉપલબ્ધ નહીં રહે. બીજું કંઈ બદલાતું નથી.';

  @override
  String get profConsentOffReminders =>
      'Mettafy તમને રિમાઇન્ડર મોકલવાનું બંધ કરશે. બુકિંગની પુષ્ટિ હજી પણ ઇમેઇલ પર આવશે.';

  @override
  String get profConsentOffImprovement =>
      'તમારો ઓળખ દૂર કરેલો ડેટા હવે સંશોધન કે Mettafy સુધારવા માટે વપરાશે નહીં.';

  @override
  String profConsentTurnOffTitle(String consent) {
    return '$consent બંધ કરીએ?';
  }

  @override
  String get profTurnOff => 'બંધ કરો';

  @override
  String get profKeepOn => 'ચાલુ રાખો';

  @override
  String profConsentTurnedOnToast(String consent) {
    return '$consent ચાલુ થયું. ફેરફારોના રેકોર્ડમાં નોંધાયું.';
  }

  @override
  String profConsentTurnedOffToast(String consent) {
    return '$consent બંધ થયું. ફેરફારોના રેકોર્ડમાં નોંધાયું.';
  }

  @override
  String get profRequired => 'જરૂરી';

  @override
  String get profStatusOn => 'ચાલુ';

  @override
  String get profStatusOff => 'બંધ';

  @override
  String profStatusOnSince(String stamp, String via) {
    return '$stamp થી ચાલુ · $via';
  }

  @override
  String profStatusOffSince(String stamp, String via) {
    return '$stamp થી બંધ · $via';
  }

  @override
  String profHideHistoryOf(String consent) {
    return '$consent નો ઇતિહાસ છુપાવો';
  }

  @override
  String profShowHistoryOf(String consent) {
    return '$consent નો ઇતિહાસ બતાવો';
  }

  @override
  String get profHistory => 'ઇતિહાસ';

  @override
  String get profConsentRequiredNote =>
      'તમારું એકાઉન્ટ હોય ત્યાં સુધી જરૂરી છે. તેને પાછી ખેંચવા માટે ગોપનીયતા અને ડેટામાં તમારું એકાઉન્ટ ડિલીટ કરો.';

  @override
  String get profTurnedOn => 'ચાલુ કર્યું';

  @override
  String get profTurnedOff => 'બંધ કર્યું';

  @override
  String profConsentTurnedOn(String consent) {
    return '$consent ચાલુ કર્યું';
  }

  @override
  String profConsentTurnedOff(String consent) {
    return '$consent બંધ કર્યું';
  }

  @override
  String profStampVia(String stamp, String via) {
    return '$stamp · $via';
  }

  @override
  String get profPauseAll => 'બધા રિમાઇન્ડર થોભાવો';

  @override
  String get profPauseAllOn =>
      'તમે ફરી ચાલુ ન કરો ત્યાં સુધી થોભાવેલું છે. બુકિંગની પુષ્ટિ હજી પણ ઇમેઇલ પર આવશે.';

  @override
  String get profPauseAllOff =>
      'દરેક યાદ અપાવવામાંથી વિરામ લો. કંઈ ગુમાવાશે નહીં.';

  @override
  String get profRoutineReminders => 'દિનચર્યાના રિમાઇન્ડર';

  @override
  String get profRoutineRemindersBody =>
      'તમારા દિવસના દરેક ભાગ માટે એક હળવું રિમાઇન્ડર.';

  @override
  String profSlotReminder(String slot) {
    return '$slot રિમાઇન્ડર';
  }

  @override
  String get profOtherNotifications => 'અન્ય નોટિફિકેશન';

  @override
  String get profQuietHours => 'શાંત સમય';

  @override
  String get profQuietHoursBody => 'આ સમય દરમિયાન કોઈ રિમાઇન્ડર નહીં.';

  @override
  String get profQuietFrom => 'થી';

  @override
  String get profQuietStart => 'શાંત સમયની શરૂઆત';

  @override
  String get profQuietUntil => 'સુધી';

  @override
  String get profQuietEnd => 'શાંત સમયનો અંત';

  @override
  String get profLockScreenNote =>
      'નોટિફિકેશન લૉક સ્ક્રીન પર ક્યારેય પરિણામો, પ્રોફેશનલનાં નામ કે વાતચીતનું લખાણ બતાવતાં નથી.';

  @override
  String profSlotTimeLabel(String slot, String time) {
    return '$slot રિમાઇન્ડરનો સમય, $time. બદલો';
  }

  @override
  String get profOwnDataTitle => 'તમારો ડેટા તમારો છે';

  @override
  String get profOwnDataBody =>
      'બુક કરેલા કન્સલ્ટેશન માટે તમે શેર કરો તે પછી જ પ્રોફેશનલ તમારાં પરિણામો જુએ છે, અને તમે શેર કરવાનું બંધ કરો ત્યારે ઍક્સેસ ગુમાવે છે.';

  @override
  String get profRequestsLoadError =>
      'અમે તમારી ડેટા વિનંતીઓ લોડ કરી શક્યા નહીં';

  @override
  String get profYourData => 'તમારો ડેટા';

  @override
  String get profSeeWhatWeHold => 'અમારી પાસે શું છે તે જુઓ';

  @override
  String get profSeeWhatWeHoldSub => 'તમારા એકાઉન્ટમાંનો દરેક પ્રકારનો ડેટા';

  @override
  String get profManageConsents => 'સંમતિઓ મેનેજ કરો';

  @override
  String get profManageConsentsSub => 'તમારા ડેટાનો દરેક ઉપયોગ ચાલુ કે બંધ કરો';

  @override
  String get profDeleteOneStep => 'એક પગલામાં ડિલીટ કરો';

  @override
  String get profDeleteOneStepBody =>
      'આમાંનું દરેક હમણાં જ, આ ડિવાઇસ અને અમારાં સર્વર પરથી ડિલીટ થાય છે.';

  @override
  String get profKeptRecordings => 'સાચવેલાં રેકોર્ડિંગ';

  @override
  String profDeleteRecordingsSub(String summary) {
    return '$summary. ચેક-ઇનના સારાંશ રહેશે';
  }

  @override
  String get profEverySavedConversation => 'દરેક સેવ કરેલી વાતચીત';

  @override
  String get profEveryResult => 'દરેક પરિણામ';

  @override
  String profDeleteResultsSub(String summary) {
    return '$summary. શેર કરેલી કૉપિ પણ પાછી ખેંચાશે';
  }

  @override
  String get profDeletionRequested => 'ડિલીટ કરવાની વિનંતી થઈ';

  @override
  String get profDeleteAccountData => 'મારું એકાઉન્ટ અને ડેટા ડિલીટ કરો';

  @override
  String profCancelBefore(String date) {
    return '$date પહેલાં ક્યારેય પણ રદ કરો';
  }

  @override
  String get profDeleteAccountDataSub =>
      'તમે વિનંતી કરો તેના 30 દિવસ પછી પૂર્ણ થાય છે, સિવાય કે તમે રદ કરો';

  @override
  String get profDeleteConfirmTitle => 'તમારું એકાઉન્ટ અને ડેટા ડિલીટ કરીએ?';

  @override
  String get profDeleteConfirmBody =>
      'આજથી 30 દિવસ પછી અમે તમારું એકાઉન્ટ કાઢી નાખીશું. ત્યાં સુધી તમે સાઇન ઇન કરીને તેને રદ કરી શકો છો. તે પછી તમારો ડેટા Mettafyમાંથી સુરક્ષિત સંગ્રહમાં જશે: એ જ ઇમેઇલ અને પાસવર્ડથી સાઇન ઇન કરીને તેને પાછો લાવો, અથવા તેને કાયમ માટે ભૂંસી નાખવા અમને કહો.';

  @override
  String get profRequestDeletion => 'ડિલીટ કરવાની વિનંતી કરો';

  @override
  String get profKeepMyAccount => 'મારું એકાઉન્ટ રાખો';

  @override
  String get profDeletionRequestedToast =>
      'ડિલીટ કરવાની વિનંતી થઈ. રદ કરવા માટે 30 દિવસમાં સાઇન ઇન કરો.';

  @override
  String get profWhatWeHold => 'અમારી પાસે શું છે';

  @override
  String get profLoadErrorThis => 'અમે આ લોડ કરી શક્યા નહીં';

  @override
  String get profWhatWeHoldNote =>
      'અંદર શું છે તે જોવા માટે કૉપિ એક્સપોર્ટ કરો. અહીંનું કંઈ પણ AI મૉડલને તાલીમ આપવા માટે વપરાતું નથી.';

  @override
  String get profYourExport => 'તમારું એક્સપોર્ટ';

  @override
  String profExportCopied(int kb) {
    return 'તમારા ડેટાની કૉપિ (JSON, $kb KB) તમારા ક્લિપબોર્ડ પર છે. તેને સાચવવા માટે કોઈ ફાઇલમાં પેસ્ટ કરો.';
  }

  @override
  String get profNotIncludedYet => 'હજી સામેલ નથી';

  @override
  String get profDone => 'થઈ ગયું';

  @override
  String get profExportCopy => 'કૉપિ એક્સપોર્ટ કરો';

  @override
  String get profExportCopySub => 'તમારા એકાઉન્ટની બધી વિગતો સાથેની ફાઇલ';

  @override
  String get profExportRequested => 'એક્સપોર્ટની વિનંતી થઈ';

  @override
  String get profExportPreparing => 'તમારું એક્સપોર્ટ તૈયાર થઈ રહ્યું છે';

  @override
  String profExportPreparingSub(String date) {
    return '$date એ વિનંતી કરી. તૈયાર છે કે નહીં તે જોવા ટૅપ કરો.';
  }

  @override
  String get profCancel => 'રદ કરો';

  @override
  String get profCancelExport => 'એક્સપોર્ટ રદ કરો';

  @override
  String get profExportCancelled => 'એક્સપોર્ટ રદ થયું';

  @override
  String get profExportReady => 'તમારું એક્સપોર્ટ તૈયાર છે';

  @override
  String get profExportAvailable7 => '7 દિવસ માટે ઉપલબ્ધ';

  @override
  String profExportAvailableUntil(String date) {
    return '$date સુધી ઉપલબ્ધ';
  }

  @override
  String get profRemove => 'દૂર કરો';

  @override
  String get profRemoveExport => 'આ એક્સપોર્ટ દૂર કરો';

  @override
  String get profExportRemoved => 'એક્સપોર્ટ દૂર કર્યું';

  @override
  String get profDownload => 'ડાઉનલોડ કરો';

  @override
  String profDeleteWhatTitle(String what) {
    return '$what ડિલીટ કરીએ?';
  }

  @override
  String get profDeleteWhatBody =>
      'આ પાછું ફેરવી શકાશે નહીં. બાકીનું બધું જેમ છે તેમ રહેશે.';

  @override
  String get profDelete => 'ડિલીટ કરો';

  @override
  String profDeletedToast(String what) {
    return '$what ડિલીટ થયું';
  }

  @override
  String get profDeleting => 'ડિલીટ થઈ રહ્યું છે…';

  @override
  String profDeleteWhatLabel(String what) {
    return '$what ડિલીટ કરો';
  }

  @override
  String get profDeletionCancelled =>
      'ડિલીટ કરવાનું રદ થયું. કંઈ દૂર કરવામાં આવ્યું નથી.';

  @override
  String profDeletionPendingTitle(String date) {
    return 'તમારું એકાઉન્ટ $date એ ડિલીટ થશે';
  }

  @override
  String get profDeletionPendingBody =>
      'ત્યાં સુધી બધું સામાન્ય રીતે ચાલશે. તમારો વિચાર બદલાય તો રદ કરો.';

  @override
  String get profCancelDeletion => 'ડિલીટ કરવાની વિનંતી રદ કરો';

  @override
  String get profRetentionTitle => 'અમે વસ્તુઓ કેટલો સમય રાખીએ છીએ';

  @override
  String get profWhoSeesTitle => 'કોણ શું જોઈ શકે છે';

  @override
  String profSees(String what) {
    return 'જુએ છે: $what';
  }

  @override
  String profNever(String what) {
    return 'ક્યારેય નહીં: $what';
  }

  @override
  String get profNoGrants =>
      'અત્યારે કોઈ પ્રોફેશનલ તમારું કંઈ પણ જોઈ શકતા નથી.';

  @override
  String get profGrantPaused =>
      'થોભાવેલું. સંમતિઓમાં પ્રોફેશનલ સાથે શેરિંગ બંધ છે';

  @override
  String profGrantSees(String categories) {
    return '$categories જુએ છે';
  }

  @override
  String profGrantSeesUntil(String categories, String date) {
    return '$categories જુએ છે · $date સુધી';
  }

  @override
  String get profGrantsError =>
      'કોની પાસે ઍક્સેસ છે તે તપાસી શક્યા નહીં. ફરી પ્રયાસ કરો';

  @override
  String get profFreePlan => 'મફત પ્લાન';

  @override
  String profSince(String date) {
    return '$date થી';
  }

  @override
  String get profEditProfile => 'પ્રોફાઇલ એડિટ કરો';

  @override
  String get profPrivacyButton => 'ગોપનીયતા';

  @override
  String get profYourGoals => 'તમારાં લક્ષ્યો';

  @override
  String get profEdit => 'એડિટ કરો';

  @override
  String get profGoalsBody => 'આ તમારી દિનચર્યા અને સૂચનોને ઘડે છે.';

  @override
  String get profGoalsEmpty =>
      'કોઈ લક્ષ્ય પસંદ કર્યું નથી. તમે એક પસંદ ન કરો ત્યાં સુધી સૂચનો સામાન્ય રહેશે.';

  @override
  String get profGoalsSheetTitle => 'તમને શું વધુ જોઈએ છે?';

  @override
  String get profGoalsSheetBody =>
      'જેટલાં બંધબેસે તેટલાં પસંદ કરો. આ તમારી દિનચર્યાને ઘડે છે.';

  @override
  String get profYourCare => 'તમારી સારવાર';

  @override
  String get profAppointments => 'એપોઇન્ટમેન્ટ';

  @override
  String get profNothingBooked => 'કંઈ બુક કર્યું નથી';

  @override
  String profNextAppointment(String day, String time, String name) {
    return '$day, $time, $name સાથે';
  }

  @override
  String get profCarePlan => 'કેર પ્લાન';

  @override
  String get profCarePlanNone =>
      'કન્સલ્ટેશન પછી તમારા પ્રોફેશનલ એક પ્લાન શેર કરી શકે છે';

  @override
  String profSharedBy(String name) {
    return '$name દ્વારા શેર કરેલું';
  }

  @override
  String get profFindProfessional => 'પ્રોફેશનલ શોધો';

  @override
  String get profFindProfessionalSub =>
      'મનોચિકિત્સકો, સાયકોલોજિસ્ટ અને કાઉન્સેલર';

  @override
  String get profMore => 'વધુ';

  @override
  String get profResourcesLinkSub =>
      'માર્ગદર્શિકાઓ, પ્રશ્નો અને કટોકટી હેલ્પલાઇન';

  @override
  String get profSettingsLinkSub => 'એકાઉન્ટ, ગોપનીયતા, નોટિફિકેશન, સુલભતા';

  @override
  String get profSignOut => 'સાઇન આઉટ';

  @override
  String get profSignOutTitle => 'Mettafyમાંથી સાઇન આઉટ કરીએ?';

  @override
  String get profSignOutBody =>
      'બધું તમારા એકાઉન્ટમાં સેવ રહે છે. હમણાં મદદ સાઇન ઇન કર્યા વગર પણ કામ કરે છે.';

  @override
  String get profNeedHelpNow => 'અત્યારે જ મદદ જોઈએ છે?';

  @override
  String get profFreeOnEveryPlan => 'દરેક પ્લાનમાં મફત, હંમેશાં.';

  @override
  String profCrisisLine(String name, String number) {
    return '$name · $number';
  }

  @override
  String profCallLine(String name, String number) {
    return '$name ને કૉલ કરો, $number';
  }

  @override
  String get profOpenHelpNow => 'હમણાં મદદ ખોલો';

  @override
  String profGuideLabel(String title, int minutes) {
    return '$title. $minutes મિનિટનું વાંચન.';
  }

  @override
  String profMinRead(int minutes) {
    return '$minutes મિનિટનું વાંચન';
  }

  @override
  String get profNotMedicalAdvice => 'સામાન્ય માહિતી, તબીબી સલાહ નહીં.';

  @override
  String get profClose => 'બંધ કરો';

  @override
  String get profNoGuidesTitle => 'તેને મળતી કોઈ માર્ગદર્શિકા નથી';

  @override
  String get profNoGuidesBody =>
      'કોઈ બીજો શબ્દ કે વિષય અજમાવો. હમણાં મદદ હંમેશાં એક ટૅપ દૂર છે.';

  @override
  String get profClearSearch => 'શોધ સાફ કરો';

  @override
  String get profCancelProTitle => 'Mettafy Pro રદ કરીએ?';

  @override
  String get profCancelProNoRenew => 'તમારો પ્લાન રિન્યૂ થશે નહીં.';

  @override
  String profCancelProBody(String date) {
    return 'Pro $date સુધી ચાલુ રહેશે, પછી તમારું એકાઉન્ટ મફત પ્લાન પર જશે. કંઈ ડિલીટ થતું નથી, અને કટોકટી મદદ મફત જ રહે છે.';
  }

  @override
  String get profKeepPro => 'Pro રાખો';

  @override
  String get profCancelPro => 'Pro રદ કરો';

  @override
  String get profProCancelled => 'Pro રદ થયું';

  @override
  String profProCancelledUntil(String date) {
    return 'Pro રદ થયું. તે $date સુધી ચાલુ રહેશે.';
  }

  @override
  String get profCrisisFreeTitle => 'કટોકટી મદદ હંમેશાં મફત છે';

  @override
  String get profCrisisFreeBody =>
      'હમણાં મદદ, કટોકટી હેલ્પલાઇન અને ગ્રાઉન્ડિંગ કસરતો માટે ક્યારેય સબ્સ્ક્રિપ્શનની જરૂર નથી, કોઈ પણ પ્લાન પર, સાઇન ઇન કર્યું હોય કે નહીં. ચેક-ઇન, તમારી એપોઇન્ટમેન્ટ અને તમારો ડેટા એક્સપોર્ટ કે ડિલીટ કરવાનું પણ ક્યારેય Pro પાછળ નથી.';

  @override
  String profYearlySave(int percent) {
    return 'વાર્ષિક · $percent% બચાવો';
  }

  @override
  String get profYearly => 'વાર્ષિક';

  @override
  String get profMonthly => 'માસિક';

  @override
  String get profPlanFree => 'મફત';

  @override
  String get profPerAlways => 'હંમેશાં';

  @override
  String get profPerYear => 'પ્રતિ વર્ષ';

  @override
  String get profPerMonth => 'પ્રતિ મહિને';

  @override
  String profAboutPerMonth(String amount) {
    return 'મહિને આશરે $amount';
  }

  @override
  String profYouSaveVsMonthly(String amount) {
    return 'માસિકની તુલનામાં તમે $amount બચાવો છો';
  }

  @override
  String profYouSaveVs12(String amount, String monthly) {
    return '12 × $monthly ની તુલનામાં તમે $amount બચાવો છો';
  }

  @override
  String get profPrepaidNote => 'પ્રીપેડ: તે આપમેળે રિન્યૂ થતું નથી.';

  @override
  String get profPaymentsUnavailable => 'અત્યારે ચુકવણી ઉપલબ્ધ નથી.';

  @override
  String profAddMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months મહિના ઉમેરો',
      one: '1 મહિનો ઉમેરો',
    );
    return '$_temp0';
  }

  @override
  String get profGetProYearly => 'વાર્ષિક Pro લો';

  @override
  String get profGetProMonthly => 'માસિક Pro લો';

  @override
  String get profConsultSeparate => 'કન્સલ્ટેશન અલગ છે';

  @override
  String profConsultSubPro(String percent) {
    return 'દરેક બુકિંગ માટે ચુકવણી. Pro માં $percent% ઓછું લાગે છે; પ્રોફેશનલને પૂરી ફી મળે છે.';
  }

  @override
  String profConsultSubFree(String percent) {
    return 'કોઈ પણ પ્લાન પર, દરેક બુકિંગ માટે ચુકવણી. Pro માં $percent% ઓછું લાગે છે.';
  }

  @override
  String profEndsRenewYearly(String date) {
    return '$date એ પૂરો થશે · વાર્ષિક રિન્યૂ કરો';
  }

  @override
  String profEndsRenewMonthly(String date) {
    return '$date એ પૂરો થશે · માસિક રિન્યૂ કરો';
  }

  @override
  String profPlanEndsAsChosen(String date) {
    return 'તમારી પસંદગી મુજબ, તમારો પ્લાન $date એ પૂરો થશે.';
  }

  @override
  String profRenewingAdds(int months, String date, String percent) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months મહિના',
      one: '1 મહિનો',
    );
    return 'રિન્યૂ કરવાથી $date થી $_temp0 ઉમેરાશે અને કન્સલ્ટેશન પર $percent% છૂટ ચાલુ રહેશે. બંને રીતે તમે સેવ કરેલું કંઈ ગુમાવાશે નહીં.';
  }

  @override
  String profRenewYearlyPrice(String price) {
    return 'વાર્ષિક રિન્યૂ કરો · $price';
  }

  @override
  String profRenewMonthlyPrice(String price) {
    return 'માસિક રિન્યૂ કરો · $price';
  }

  @override
  String profProCancelledStatus(String date) {
    return 'રદ થયું. Pro $date સુધી ચાલુ રહેશે, પછી તમારું એકાઉન્ટ મફત પ્લાન પર જશે.';
  }

  @override
  String profPaidUntilYearly(String date) {
    return '$date સુધી ચૂકવેલું (વાર્ષિક પ્લાન). તે આપમેળે રિન્યૂ થતું નથી; જ્યારે ઇચ્છો ત્યારે સમય ઉમેરો.';
  }

  @override
  String profPaidUntilMonthly(String date) {
    return '$date સુધી ચૂકવેલું (માસિક પ્લાન). તે આપમેળે રિન્યૂ થતું નથી; જ્યારે ઇચ્છો ત્યારે સમય ઉમેરો.';
  }

  @override
  String get profBillingHistory => 'બિલિંગ ઇતિહાસ';

  @override
  String get profNoPayments =>
      'હજી કોઈ ચુકવણી નથી. Pro અને કન્સલ્ટેશનની રસીદો અહીં દેખાશે.';

  @override
  String profReceipt(String id) {
    return 'રસીદ $id';
  }

  @override
  String get profDemoNoMoney => 'ડેમો, કોઈ પૈસા કપાયા નથી';

  @override
  String get profStatusPaid => 'ચૂકવેલું';

  @override
  String get profStatusRefunded => 'રિફંડ થયું';

  @override
  String get profStatusFailed => 'નિષ્ફળ';

  @override
  String get profStatusPending => 'પુષ્ટિ થઈ રહી છે';

  @override
  String get profYourPlan => 'તમારો પ્લાન';

  @override
  String get profMoreSupport => 'વધુ સહાય';

  @override
  String get profProfileWebSubtitle =>
      'તમારી વિગતો, તમારાં લક્ષ્યો અને તમારી સારવાર સંબંધિત બધું.';

  @override
  String get profResourcesWebSubtitle =>
      'ક્લિનિશિયન દ્વારા સમીક્ષા કરેલી માર્ગદર્શિકાઓ, સામાન્ય પ્રશ્નોના જવાબો, અને જેમને કૉલ કરી શકાય તેવા લોકો.';

  @override
  String get profHelpNowAlwaysFree => 'હમણાં મદદ, હંમેશાં મફત';

  @override
  String get profSettingsWebSubtitle =>
      'તમારું એકાઉન્ટ, તમારી ગોપનીયતા, અને Mettafy તમારા માટે કેવી રીતે કામ કરે છે.';

  @override
  String get profDetailName => 'નામ';

  @override
  String get profDetailEmail => 'ઇમેઇલ';

  @override
  String get profDetailPhone => 'ફોન';

  @override
  String get profDetailAge => 'ઉંમર';

  @override
  String get profNotAdded => 'ઉમેર્યું નથી';

  @override
  String get profAgeConfirmed => 'પુખ્ત, 18 કે તેથી વધુ (પુષ્ટિ થયેલ)';

  @override
  String get profAgeNotConfirmed => 'પુષ્ટિ થયેલ નથી';

  @override
  String get profMemberSince => 'સભ્ય બન્યાની તારીખ';

  @override
  String get profSignInSecurity => 'સાઇન-ઇન અને સુરક્ષા';

  @override
  String get profTwoStep => 'ટુ-સ્ટેપ વેરિફિકેશન';

  @override
  String get profTwoStepOnBody =>
      'ચાલુ. તમે સાઇન ઇન કરો ત્યારે અમે તમારી ઑથેન્ટિકેટર ઍપમાંથી કોડ માગીએ છીએ.';

  @override
  String get profTwoStepOffBody =>
      'સાઇન ઇન કરતી વખતે ઑથેન્ટિકેટર ઍપમાંથી કોડ માગો.';

  @override
  String get profTwoStepOffToast =>
      'ટુ-સ્ટેપ બંધ કરવા માટે સહાયનો સંપર્ક કરો. તે તમારા એકાઉન્ટને વધુ સુરક્ષિત રાખે છે.';

  @override
  String get profAppLock => 'નિષ્ક્રિયતા પછી લૉક કરો';

  @override
  String get profAppLockBody =>
      '5 મિનિટ દૂર રહ્યા પછી તમારી ફિંગરપ્રિન્ટ કે PIN માગો.';

  @override
  String get profBlurPreview => 'ઍપ સ્વિચરમાં છુપાવો';

  @override
  String get profBlurPreviewBody =>
      'ઍપ વચ્ચે સ્વિચ કરો ત્યારે Mettafyને ઝાંખું કરો.';

  @override
  String get profSignedInDevices => 'સાઇન ઇન કરેલાં ડિવાઇસ';

  @override
  String get profThisDevice => 'આ ડિવાઇસ';

  @override
  String get profDeleteAccount => 'એકાઉન્ટ ડિલીટ કરો';

  @override
  String get profDeleteAccountSub =>
      'તમારું એકાઉન્ટ અને ડેટા ડિલીટ કરવાની વિનંતી કરો';

  @override
  String get profThemeLight => 'લાઇટ';

  @override
  String get profThemeLightBody => 'દિવસ માટે, ઊજળી સપાટીઓ';

  @override
  String get profThemeDark => 'ડાર્ક';

  @override
  String get profThemeDarkBody =>
      'ઘેરી સ્તરવાળી સપાટીઓ, રાત્રે આંખોને વધુ આરામદાયક';

  @override
  String get profThemeMatchDevice => 'મારા ડિવાઇસ મુજબ';

  @override
  String get profThemeMatchDeviceBody =>
      'તમારા ફોન કે કમ્પ્યુટરનું સેટિંગ અનુસરે છે';

  @override
  String get profThemeSystem => 'સિસ્ટમ';

  @override
  String profOpensHere(String what) {
    return '$what અહીં ખૂલે છે';
  }

  @override
  String get profGuidesAndQuestions => 'માર્ગદર્શિકાઓ અને પ્રશ્નો';

  @override
  String get profGuidesAndQuestionsSub => 'લેખો, જવાબો અને કટોકટી સંસાધનો';

  @override
  String get profContactSupport => 'સહાયનો સંપર્ક કરો';

  @override
  String get profContactSupportSub =>
      'અમે સામાન્ય રીતે એક કામકાજના દિવસમાં જવાબ આપીએ છીએ';

  @override
  String get profReportProblem => 'સમસ્યાની જાણ કરો';

  @override
  String get profLegal => 'કાનૂની';

  @override
  String get profTerms => 'ઉપયોગની શરતો';

  @override
  String get profPrivacyNotice => 'ગોપનીયતા સૂચના';

  @override
  String get profClinicalSafety => 'ક્લિનિકલ સલામતી નિવેદન';

  @override
  String get profLicences => 'ઓપન-સોર્સ લાઇસન્સ';

  @override
  String profVersion(String version) {
    return 'વર્ઝન $version';
  }

  @override
  String get safetyEmergencyServicesName => 'કટોકટી સેવાઓ';

  @override
  String get safetyEmergencyServicesDetail =>
      'જો તમે અત્યારે જોખમમાં હો, અથવા પોતાને નુકસાન પહોંચાડવાના વિચારો પર અમલ કરી બેસો એવું લાગે.';

  @override
  String get safetyCrisisLineDetail =>
      'તાલીમ પામેલા કાઉન્સેલરો તરફથી મફત, ગોપનીય સહાય, ભારત સરકાર દ્વારા સંચાલિત. તમારી પોતાની ભાષામાં વાત કરો.';

  @override
  String safetyCallNumber(String number) {
    return '$number પર કૉલ કરો';
  }

  @override
  String get safetyTrustedMessage =>
      'હું અત્યારે ઠીક નથી અને મને કોઈનો સાથ જોઈએ છે. શું તમે મને ફોન કરી શકો કે મારી પાસે આવી શકો?';

  @override
  String get safetyCrisisTitle => 'તમે એકલા નથી';

  @override
  String get safetyCrisisIntro =>
      'જો અત્યારે બધું ખૂબ ભારે લાગતું હોય, તો કોઈ વ્યક્તિનો સંપર્ક કરો. તમારે સાચા શબ્દોની જરૂર નથી, અને બધું સમજાવવાની પણ જરૂર નથી.';

  @override
  String get safetyCrisisHeader => 'હમણાં મદદ';

  @override
  String get safetyCrisisClose => 'હમણાં મદદ બંધ કરો';

  @override
  String safetyNumberSemantics(String digits) {
    return 'નંબર $digits';
  }

  @override
  String safetyCallSemantics(String action, String name) {
    return '$action, $name';
  }

  @override
  String get safetyTrustedTitle => 'તમે જેના પર ભરોસો કરો છો તેની સાથે વાત કરો';

  @override
  String get safetyTrustedBody =>
      'કોઈ મિત્ર, પરિવારના સભ્ય, પડોશી કે સાથી કર્મચારી. તેમને કહો કે તમને ફોન કરે અથવા થોડી વાર તમારી સાથે રહે.';

  @override
  String get safetyTrustedEyebrow => 'તમે આ મોકલી શકો';

  @override
  String safetyQuoted(String text) {
    return '“$text”';
  }

  @override
  String get safetyTrustedCopy => 'આ મેસેજ કૉપિ કરો';

  @override
  String get safetyTrustedCopied =>
      'મેસેજ કૉપિ થયો. તેને કોઈ પણ ચેટમાં પેસ્ટ કરો.';

  @override
  String get safetyGroundTitle => 'એક ક્ષણ માટે પોતાને સ્થિર કરો';

  @override
  String get safetyGroundBody =>
      'પાંચ વસ્તુઓ જે તમે જોઈ શકો, ચાર જે સાંભળી શકો, ત્રણ જેને સ્પર્શી શકો. 3 મિનિટ, આંખો ખુલ્લી રાખીને.';

  @override
  String get safetyGroundSemantics =>
      'એક ક્ષણ માટે પોતાને સ્થિર કરો. પાંચ ઇન્દ્રિયો, 3 મિનિટ.';

  @override
  String get safetyNoteFree =>
      'હમણાં મદદ દરેક માટે, દરેક પ્લાનમાં મફત છે. તેના માટે ક્યારેય સબ્સ્ક્રિપ્શનની જરૂર નથી.';

  @override
  String get safetyNoteNotEmergency =>
      'Mettafy કટોકટી સેવા નથી અને વાતચીતો પર નજર રાખતું નથી. ભારતની બહાર હો તો, તમારા સ્થાનિક કટોકટી નંબર પર કૉલ કરો.';

  @override
  String get wellTagBeginner => 'શરૂઆત કરનાર';

  @override
  String get wellTagGentle => 'હળવું';

  @override
  String get wellTagChair => 'ખુરશી';

  @override
  String get wellTagRestorative => 'આરામદાયક';

  @override
  String get wellTagMobility => 'લવચીકતા';

  @override
  String get wellTagMorning => 'સવાર';

  @override
  String get wellTagEvening => 'સાંજ';

  @override
  String get wellCatYoga => 'યોગ';

  @override
  String get wellCatMeditation => 'ધ્યાન';

  @override
  String get wellCatBreathing => 'શ્વાસ';

  @override
  String wellStageOwnPace(String step) {
    return '$step. તમારી પોતાની ગતિએ કરો.';
  }

  @override
  String wellBreathPattern(int inhale, int exhale) {
    return '$inhale સે. અંદર · $exhale સે. બહાર';
  }

  @override
  String get wellNeedsYoga =>
      'એક મેટ અથવા મજબૂત ખુરશી, અને હાથ ફેલાવી શકાય એટલી જગ્યા.';

  @override
  String get wellNeedsMeditation =>
      'એવી જગ્યા જ્યાં તમે આરામથી બેસી કે સૂઈ શકો. હેડફોન મદદરૂપ થાય છે.';

  @override
  String get wellNeedsBreathing =>
      'કંઈ નહીં. જે રીતે આરામદાયક લાગે તે રીતે બેસો કે ઊભા રહો.';

  @override
  String get wellNeedsReflection => 'લખવા માટે કંઈક, અથવા ફક્ત તમારા વિચારો.';

  @override
  String get wellNeedsOther =>
      'કંઈ ખાસ નહીં. તમારી જગ્યા અને ઊર્જા મુજબ ફેરફાર કરો.';

  @override
  String get wellSafetyYoga =>
      'જેટલું આરામદાયક લાગે એટલું જ હલનચલન કરો. જો કંઈ દુખે, તો ધીમા પડો અથવા તે આસન છોડી દો.';

  @override
  String get wellSafetyBreathing =>
      'શ્વાસ હળવો રાખો અને તેને ક્યારેય રોકશો નહીં. જો ચક્કર આવે, માથું હળવું લાગે કે વધુ બેચેની થાય, તો અટકી જાઓ અને સામાન્ય રીતે શ્વાસ લો.';

  @override
  String get wellSafetyMeditation =>
      'તમે ગમે ત્યારે આંખો ખુલ્લી રાખી શકો, હલનચલન કરી શકો અથવા અટકી શકો. જો અંદર ધ્યાન કેન્દ્રિત કરવું અસહજ લાગે, તો આંખો ખુલ્લી રાખવાનો વિકલ્પ અજમાવો.';

  @override
  String get wellSafetySleep =>
      'જો ઊંઘની તકલીફ અઠવાડિયાઓ સુધી ચાલે અથવા તમારા દિવસો પર અસર કરે, તો કોઈ નિષ્ણાત સાથે વાત કરવી યોગ્ય છે.';

  @override
  String get wellSafetyOther =>
      'આજે તમારું શરીર અને ઊર્જા જેટલું સાથ આપે, તે મુજબ બધું ગોઠવો.';

  @override
  String wellSafetyFull(String lead, String stopIf) {
    return '$lead $stopIf આ અભ્યાસ સામાન્ય સુખાકારીમાં મદદ કરે છે અને તે સારવાર નથી.';
  }

  @override
  String get wellPracticeFallback => 'અભ્યાસ';

  @override
  String get wellOfflineNotSaved => 'તમે ઓફલાઇન છો. તે ફેરફાર સેવ થયો નથી.';

  @override
  String get wellDurationAny => 'કોઈપણ સમયગાળો';

  @override
  String get wellDurationShort => '5 મિનિટથી ઓછું';

  @override
  String get wellDurationMedium => '5 થી 15 મિનિટ';

  @override
  String get wellDurationLong => '15 મિનિટથી વધુ';

  @override
  String get wellFormatAny => 'કોઈપણ ફોર્મેટ';

  @override
  String get wellFormatVideo => 'વિડિયો';

  @override
  String get wellFormatAudio => 'ઓડિયો';

  @override
  String get wellFormatGuided => 'માર્ગદર્શિત';

  @override
  String get wellFormatRead => 'વાંચવા માટે';

  @override
  String get wellFeedbackHelpful => 'મદદરૂપ';

  @override
  String get wellFeedbackNotHelpful => 'મદદરૂપ નથી';

  @override
  String get wellFeedbackUncomfortable => 'અસહજ';

  @override
  String get wellFeedbackWorse => 'મને વધુ ખરાબ લાગ્યું';

  @override
  String get wellSleepRestless => 'બેચેન';

  @override
  String get wellSleepOkay => 'ઠીક';

  @override
  String get wellSleepRested => 'તાજગીભર્યું';

  @override
  String get wellBreathingTitle => 'શ્વાસ';

  @override
  String get wellForSleep => 'ઊંઘ માટે';

  @override
  String get wellDayFeelsHeavy => 'જ્યારે દિવસ ભારે લાગે';

  @override
  String get wellDayFeelsHeavySub =>
      'તણાવ માટે ટૂંકા ઉપાયો, મોટાભાગના આંખો ખુલ્લી રાખીને.';

  @override
  String get wellSleepStressTitle => 'ઊંઘ અને તણાવ';

  @override
  String get wellSleepSettings => 'ઊંઘ સેટિંગ્સ';

  @override
  String get wellBack => 'પાછા';

  @override
  String get wellOtherWays => 'અભ્યાસની અન્ય રીતો';

  @override
  String get wellPreferDifferent => 'કંઈક અલગ જોઈએ છે?';

  @override
  String get wellNotToday => 'આજે નહીં?';

  @override
  String get wellStartSession => 'સેશન શરૂ કરો';

  @override
  String get wellExploreTitle => 'શોધો';

  @override
  String get wellSavedSessions => 'સેવ કરેલા સેશન';

  @override
  String get wellSearchHint => 'યોગ, શ્વાસ, ઊંઘ શોધો';

  @override
  String get wellSearching => 'શોધી રહ્યા છીએ…';

  @override
  String get wellNoSessionsFound => 'કોઈ સેશન મળ્યા નથી';

  @override
  String wellSessionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count સેશન',
      one: '1 સેશન',
    );
    return '$_temp0';
  }

  @override
  String wellNothingMatches(String query) {
    return '“$query” સાથે કંઈ મેળ ખાતું નથી';
  }

  @override
  String get wellNothingMatchesBody =>
      'નાનો શબ્દ અજમાવો, અથવા શ્રેણી મુજબ લાઇબ્રેરી જુઓ.';

  @override
  String get wellOpenLibrary => 'લાઇબ્રેરી ખોલો';

  @override
  String get wellLoadPracticesFailed => 'અમે અભ્યાસો લોડ કરી શક્યા નહીં';

  @override
  String wellNothingTagged(String tag) {
    return 'અત્યારે “$tag” ટેગવાળું કંઈ નથી';
  }

  @override
  String get wellNothingTaggedBody =>
      'બીજો ટેગ અજમાવો, અથવા આખી લાઇબ્રેરી જુઓ.';

  @override
  String get wellBrowseLibrary => 'આખી લાઇબ્રેરી જુઓ';

  @override
  String wellRoutineLinkSemantic(int done, int total) {
    return 'આજની દિનચર્યા, $totalમાંથી $done પૂર્ણ';
  }

  @override
  String get wellTodaysRoutine => 'આજની દિનચર્યા';

  @override
  String wellDoneOf(int done, int total) {
    return '$totalમાંથી $done પૂર્ણ';
  }

  @override
  String wellDoneOfMinLeft(int done, int total, int minutes) {
    return '$totalમાંથી $done પૂર્ણ · લગભગ $minutes મિનિટ બાકી';
  }

  @override
  String get wellLibraryTitle => 'યોગ અને ધ્યાન';

  @override
  String get wellSearchLibrary => 'લાઇબ્રેરીમાં શોધો';

  @override
  String get wellFilters => 'ફિલ્ટર';

  @override
  String wellFiltersCount(int count) {
    return 'ફિલ્ટર · $count';
  }

  @override
  String get wellChairFriendly => 'ખુરશી પર થઈ શકે';

  @override
  String get wellEyesOpen => 'આંખો ખુલ્લી';

  @override
  String get wellLoadLibraryFailed => 'અમે લાઇબ્રેરી લોડ કરી શક્યા નહીં';

  @override
  String get wellEditRoutine => 'દિનચર્યા બદલો';

  @override
  String get wellDone => 'થઈ ગયું';

  @override
  String get wellEditRoutineIntro =>
      'દિવસના દરેક ભાગ માટે જે યોગ્ય લાગે તે પસંદ કરો. કોઈ સમય ખાલી રાખવો પણ ઠીક છે.';

  @override
  String get wellSaveRoutine => 'દિનચર્યા સેવ કરો';

  @override
  String get wellNothingPlanned => 'આજે કંઈ આયોજિત નથી';

  @override
  String get wellNothingPlannedBody =>
      'ખાલી દિવસ પણ ઠીક છે. ઇચ્છા હોય તો કંઈક નાનું ઉમેરો.';

  @override
  String get wellPlanSomething => 'કંઈક આયોજન કરો';

  @override
  String get wellNotTodaySwapSkip => 'આજે નહીં? બદલો કે છોડો';

  @override
  String get wellMyWellness => 'મારી સુખાકારી';

  @override
  String get wellBreathingSubtitle =>
      'ટૂંકી, હળવી ગતિ જે તમે ગમે ત્યારે બદલી શકો. શ્વાસ રોકવાનો નથી, કંઈ સાચું-ખોટું નથી.';

  @override
  String get wellExercises => 'કસરતો';

  @override
  String get wellSleepStressSubtitle =>
      'શાંતિથી દિવસ પૂરો કરવાની રીત, તમારા અઠવાડિયા પર એક નજર, અને ભારે ક્ષણો માટે ટૂંકા ઉપાયો.';

  @override
  String get wellWindDownTime => 'શાંત થવાનો સમય';

  @override
  String get wellExploreWebSubtitle =>
      'આજનો તમારો પ્લાન, અને જ્યારે ઇચ્છો ત્યારે શોધવા માટે અભ્યાસો.';

  @override
  String get wellSaved => 'સેવ કરેલા';

  @override
  String get wellExploreByNeed => 'તમારી જરૂરિયાત મુજબ શોધો';

  @override
  String get wellSessions => 'સેશન';

  @override
  String get wellSeeAll => 'બધું જુઓ';

  @override
  String get wellTodaysPlan => 'આજનો પ્લાન';

  @override
  String get wellOpenRoutine => 'દિનચર્યા ખોલો';

  @override
  String get wellNothingPlannedShort =>
      'આજે કંઈ આયોજિત નથી. ખાલી દિવસ પણ ઠીક છે.';

  @override
  String get wellForThisEvening => 'આજની સાંજ માટે';

  @override
  String get wellGentleClose => 'દિવસ પૂરો કરવાની એક હળવી રીત.';

  @override
  String get wellStart => 'શરૂ કરો';

  @override
  String wellStartNamed(String title) {
    return '$title શરૂ કરો';
  }

  @override
  String get wellDetails => 'વિગતો';

  @override
  String wellDetailsFor(String title) {
    return '$title ની વિગતો';
  }

  @override
  String get wellClear => 'સાફ કરો';

  @override
  String get wellLibrary => 'લાઇબ્રેરી';

  @override
  String get wellLibrarySubtitle =>
      'મૂળભૂત રીતે શરૂઆત કરનારાઓ માટે સરળ, દરેકમાં ખુરશી પર અને આંખો ખુલ્લી રાખીને કરી શકાય તેવા વિકલ્પો સાથે.';

  @override
  String get wellEditEachPart => 'દિવસનો દરેક ભાગ બદલો';

  @override
  String get wellYourDay => 'તમારો દિવસ';

  @override
  String get wellDailyRoutine => 'દૈનિક દિનચર્યા';

  @override
  String get wellDailyRoutineSubtitle =>
      'આજ માટે એક ટૂંકો પ્લાન, તમારા સમય અને ઊર્જા મુજબ. કંઈ પણ બદલો કે છોડો.';

  @override
  String wellEyebrow(String category, String detail) {
    return '$category · $detail';
  }

  @override
  String wellMinutesShort(int minutes) {
    return '$minutes મિનિટ';
  }

  @override
  String get wellYouWillNeed => 'તમારે જોઈશે';

  @override
  String get wellThePoses => 'આસનો';

  @override
  String get wellWhatHappens => 'શું થાય છે';

  @override
  String get wellComfortSafety => 'આરામ અને સલામતી';

  @override
  String get wellRemoveFromSaved => 'સેવ કરેલામાંથી દૂર કરો';

  @override
  String get wellSaveForLater => 'પછી માટે સેવ કરો';

  @override
  String get wellSavedForLater => 'પછી માટે સેવ કર્યું';

  @override
  String get wellRemovedFromSaved => 'સેવ કરેલામાંથી દૂર કર્યું';

  @override
  String get wellLoadPracticeFailed => 'અમે આ અભ્યાસ લોડ કરી શક્યા નહીં';

  @override
  String get wellPracticeUnavailable => 'આ અભ્યાસ ઉપલબ્ધ નથી';

  @override
  String get wellPracticeUnavailableBody =>
      'સમીક્ષા પછી તેને અપડેટ અથવા દૂર કરવામાં આવ્યો હોઈ શકે. લાઇબ્રેરીમાં આના જેવા સેશન છે.';

  @override
  String get wellOneMinute => 'એક મિનિટ';

  @override
  String get wellPauseAnywhere => 'ગમે ત્યાં લઈ શકાય એવો વિરામ';

  @override
  String get wellSixBreaths =>
      'છ ધીમા શ્વાસ. આંખો ખુલ્લી કે બંધ, બેસીને કે ઊભા રહીને.';

  @override
  String get wellStartOneMinuteReset => 'એક મિનિટનો રીસેટ શરૂ કરો';

  @override
  String wellBreathCardSemantic(String title, String pattern, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes મિનિટ',
      one: '1 મિનિટ',
    );
    return '$title, $pattern, $_temp0';
  }

  @override
  String wellPatternMinutes(String pattern, int minutes) {
    return '$pattern · $minutes મિનિટ';
  }

  @override
  String get wellGentleByDesign => 'હળવું જ બનાવેલું';

  @override
  String get wellGentleByDesignBody =>
      'શ્વાસ રોકવાનો નથી અને કંઈ જોર કરવાનું નથી. જો ચક્કર આવે, માથું હળવું લાગે કે વધુ બેચેની થાય, તો અટકી જાઓ અને સામાન્ય રીતે શ્વાસ લો.';

  @override
  String get wellPreferNotBreath => 'શ્વાસ પર ધ્યાન આપવું નથી ગમતું?';

  @override
  String get wellPreferNotBreathBody =>
      'એ સામાન્ય છે. ઇન્દ્રિયો દ્વારા ગ્રાઉન્ડિંગ કરવાથી ધ્યાન શરીરની બહાર રહે છે.';

  @override
  String get wellAll => 'બધું';

  @override
  String get wellLength => 'સમયગાળો';

  @override
  String get wellFormat => 'ફોર્મેટ';

  @override
  String get wellComfort => 'આરામ';

  @override
  String get wellChairFriendlyDesc => 'દરેક હલનચલન બેસીને પણ કરી શકાય છે.';

  @override
  String get wellEyesOpenDesc =>
      'ક્યાંય આંખો બંધ કરવા કે અંદર ધ્યાન આપવા કહેવામાં આવતું નથી.';

  @override
  String wellShowSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count સેશન બતાવો',
      one: '1 સેશન બતાવો',
    );
    return '$_temp0';
  }

  @override
  String get wellNoFilterMatches => 'આ ફિલ્ટર સાથે કંઈ મેળ ખાતું નથી';

  @override
  String get wellNoFilterMatchesBody =>
      'ઓછા ફિલ્ટર અથવા બીજો શબ્દ અજમાવો. મોટાભાગના સેશન ખુરશી પર અને આંખો ખુલ્લી રાખીને પણ કરી શકાય છે.';

  @override
  String get wellClearFilters => 'ફિલ્ટર સાફ કરો';

  @override
  String get wellLoading => 'લોડ થઈ રહ્યું છે';

  @override
  String get wellOffline => 'તમે ઓફલાઇન છો';

  @override
  String get wellLoadFailed => 'અમે આ લોડ કરી શક્યા નહીં';

  @override
  String get wellCheckConnection => 'તમારું કનેક્શન તપાસો અને ફરી પ્રયાસ કરો.';

  @override
  String get wellLoadRoutineFailed => 'અમે આજની દિનચર્યા લોડ કરી શક્યા નહીં';

  @override
  String get wellMetaAudioTranscript => 'ટ્રાન્સક્રિપ્ટ સાથે ઓડિયો';

  @override
  String get wellMetaChairOption => 'ખુરશીનો વિકલ્પ';

  @override
  String get wellMetaEyesOpen => 'આંખો ખુલ્લી';

  @override
  String get wellFormatReadShort => 'વાંચો';

  @override
  String get wellBadgeChairOption => 'ખુરશીનો વિકલ્પ';

  @override
  String get wellBadgeEyesOpen => 'આંખો ખુલ્લી';

  @override
  String get wellBadgeEyesOpenOption => 'આંખો ખુલ્લી રાખવાનો વિકલ્પ';

  @override
  String get wellBadgeCaptions => 'કૅપ્શન';

  @override
  String get wellBadgeTranscript => 'ટ્રાન્સક્રિપ્ટ';

  @override
  String wellTileSemantic(String label, String caption) {
    return '$label. $caption';
  }

  @override
  String get wellTileYogaCaption => 'હળવું હલનચલન, ખુરશીના વિકલ્પો';

  @override
  String get wellTileMeditationCaption => 'દરેકમાં આંખો ખુલ્લી રાખવાના વિકલ્પો';

  @override
  String get wellTileBreathingCaption => 'હળવી ગતિ, શ્વાસ રોકવાનો નથી';

  @override
  String get wellTileSleepCaption => 'શાંત થવું અને ગ્રાઉન્ડિંગ';

  @override
  String wellSuggestedBecause(String reason) {
    return 'સૂચનનું કારણ: $reason';
  }

  @override
  String get wellFootnote =>
      'સુખાકારીના અભ્યાસો સામાન્ય સુખાકારીમાં મદદ કરે છે. તે કોઈ સ્થિતિની સારવાર કરતા નથી કે વ્યાવસાયિક સંભાળનું સ્થાન લેતા નથી.';

  @override
  String get wellNothingSaved => 'હજી કંઈ સેવ કર્યું નથી';

  @override
  String get wellNothingSavedBody =>
      'કોઈપણ સેશનને અહીં રાખવા માટે તેના બુકમાર્ક પર ટેપ કરો.';

  @override
  String get wellPause => 'થોભાવો';

  @override
  String get wellPlay => 'ચલાવો';

  @override
  String wellTimeOf(String position, String total) {
    return '$totalમાંથી $position';
  }

  @override
  String get wellStopWhenever => 'જ્યારે જરૂર લાગે ત્યારે અટકી જાઓ';

  @override
  String get wellUnsafeHelp =>
      'જો તમે અસુરક્ષિત અથવા ખૂબ ભારે અનુભવો, તો તમે અત્યારે જ મદદ મેળવી શકો છો. તે હંમેશા મફત છે.';

  @override
  String get wellStopSession => 'સેશન બંધ કરો';

  @override
  String get wellGetHelpNow => 'હમણાં મદદ મેળવો';

  @override
  String get wellClose => 'બંધ કરો';

  @override
  String get wellOpenPracticeFailed => 'અમે આ અભ્યાસ ખોલી શક્યા નહીં';

  @override
  String get wellLoadingPractice => 'અભ્યાસ લોડ થઈ રહ્યો છે';

  @override
  String get wellAllDoneToday => 'આજનું બધું પૂર્ણ';

  @override
  String wellMinLeftToday(int minutes) {
    return 'આજે લગભગ $minutes મિનિટ બાકી';
  }

  @override
  String get wellNothingElsePlanned => 'આજે બીજું કંઈ આયોજિત નથી';

  @override
  String get wellMinimumDay => 'ઓછી મહેનતનો દિવસ';

  @override
  String get wellMinimumDayDesc =>
      'ફક્ત એક ટૂંકી પ્રવૃત્તિ રાખે છે. તમારું અઠવાડિયું યથાવત્ રહે છે.';

  @override
  String get wellMinimumDayOn => 'આજે ફક્ત એક ટૂંકી પ્રવૃત્તિ છે';

  @override
  String get wellMinimumDayOff => 'તમારો પૂરો પ્લાન પાછો આવી ગયો છે';

  @override
  String get wellMetaAudio => 'ઓડિયો';

  @override
  String wellMarkDone(String title) {
    return 'પૂર્ણ તરીકે ચિહ્નિત કરો: $title';
  }

  @override
  String wellMarkNotDone(String title) {
    return 'અપૂર્ણ તરીકે ચિહ્નિત કરો: $title';
  }

  @override
  String wellItemSemantic(String title, String meta) {
    return '$title, $meta';
  }

  @override
  String wellItemSemanticSkipped(String title, String meta) {
    return '$title, $meta, આજ માટે છોડ્યું';
  }

  @override
  String get wellSkippedTomorrowFresh => 'આજ માટે છોડ્યું · કાલથી નવી શરૂઆત';

  @override
  String get wellUndo => 'પૂર્વવત્ કરો';

  @override
  String wellUndoSkip(String title) {
    return 'છોડવાનું પૂર્વવત્ કરો: $title';
  }

  @override
  String get wellReplaceOrSkip => 'બદલો કે છોડો';

  @override
  String get wellSwapAudioOnly => 'ફક્ત ઓડિયો';

  @override
  String get wellSwapSimilar => 'સમાન શાંત અસર';

  @override
  String wellSwapSheetIntro(String slot, int minutes) {
    return '$slot · $minutes મિનિટ. આજે મન નથી?';
  }

  @override
  String wellSwapFor(String title) {
    return '$title સાથે બદલો';
  }

  @override
  String wellSwappedFor(String title) {
    return '$title સાથે બદલ્યું';
  }

  @override
  String get wellSkipForToday => 'આજ માટે છોડો';

  @override
  String get wellSkipForTodayDesc => 'કોઈ સિલસિલો તૂટતો નથી. કાલથી નવી શરૂઆત.';

  @override
  String get wellSkippedToast => 'આજ માટે છોડ્યું. કંઈ ગુમાવ્યું નથી.';

  @override
  String get wellEditWholeRoutine => 'આખી દિનચર્યા બદલો';

  @override
  String wellChooseFor(String slot) {
    return '$slot માટે પસંદ કરો';
  }

  @override
  String get wellLoadOptionsFailed => 'અમે વિકલ્પો લોડ કરી શક્યા નહીં';

  @override
  String get wellNothingSuitsSlot => 'અત્યારે આ સમય માટે કંઈ યોગ્ય નથી';

  @override
  String get wellLeavingFreeFine => 'તેને ખાલી રાખવું પણ ઠીક છે.';

  @override
  String wellLeaveSlotFree(String slot) {
    return '$slot ખાલી રાખો';
  }

  @override
  String get wellSlotIntentMorning =>
      'સવાર · 3 થી 10 મિનિટ. થોડા હલનચલન સાથે સહેલી શરૂઆત.';

  @override
  String get wellSlotIntentMidday =>
      'બપોર · 2 થી 5 મિનિટ. કામની વચ્ચે લઈ શકાય એવો વિરામ.';

  @override
  String get wellSlotIntentAfternoon =>
      'બપોર પછી · 5 થી 15 મિનિટ. કંઈક સક્રિય અથવા અર્થપૂર્ણ.';

  @override
  String get wellSlotIntentEvening =>
      'સાંજ · 5 થી 15 મિનિટ. દિવસમાંથી હળવેથી બહાર આવવાની રીત.';

  @override
  String get wellSlotIntentBeforeSleep =>
      'સૂતા પહેલાં · 3 થી 10 મિનિટ. સૂવાનો નિયમિત સમય જાળવવામાં મદદ કરે છે.';

  @override
  String wellAddSomethingFor(String slot) {
    return '$slot માટે કંઈક ઉમેરો';
  }

  @override
  String get wellFreeSlotFine => 'વૈકલ્પિક. ખાલી સમય પણ ઠીક છે.';

  @override
  String get wellChange => 'બદલો';

  @override
  String wellChangeSlotActivity(String slot) {
    return '$slot ની પ્રવૃત્તિ બદલો';
  }

  @override
  String wellRemoveFromSlot(String slot) {
    return '$slot માંથી દૂર કરો';
  }

  @override
  String wellSlotNowFree(String slot) {
    return '$slot હવે ખાલી છે';
  }

  @override
  String get wellLighterDay => 'હળવો દિવસ';

  @override
  String get wellLighterDayBody =>
      'આજના પ્લાનનો બાકીનો ભાગ આરામ કરી રહ્યો છે, ગુમાવ્યો નથી. ગમે ત્યારે તેને બંધ કરો.';

  @override
  String get wellTodayDone => 'આજનું પૂરું થયું';

  @override
  String get wellRestIsPlan => 'આરામ પણ પ્લાનનો જ ભાગ છે.';

  @override
  String get wellHowPlanned => 'આજનું આયોજન કેવી રીતે થયું';

  @override
  String get wellHowPlannedGoals =>
      'તમારા લક્ષ્યોમાંથી: વધુ શાંત સાંજ અને રોજનો ઓછો તણાવ.';

  @override
  String get wellHowPlannedTime =>
      'અઠવાડિયાના દિવસોમાં તમે જણાવેલા સમય મુજબ ગોઠવેલું.';

  @override
  String get wellHowPlannedRatings =>
      'તમે જેને મદદરૂપ ગણાવ્યું તેના આધારે, અને જે ન હતું તે ઓછું.';

  @override
  String get wellHowPlannedNoStreak =>
      'છોડવું ક્યારેય તમારી વિરુદ્ધ ગણાતું નથી. તૂટવા માટે કોઈ સિલસિલો નથી.';

  @override
  String get wellTonight => 'આજે રાત્રે';

  @override
  String get wellTonightWindDownOn => 'આજે રાત્રે · શાંત થવાનું ચાલુ';

  @override
  String get wellTakeItSlowly => 'ધીમે ધીમે કરો';

  @override
  String wellWindDownStartsAt(String time) {
    return 'શાંત થવાનું $time વાગ્યે શરૂ થશે';
  }

  @override
  String get wellWindDownOnBody =>
      'લાઇટ ધીમી, ફોન શાંત. જ્યારે તૈયાર હો ત્યારે બોડી સ્કેન શરૂ કરો, અથવા બસ આરામ કરો.';

  @override
  String wellWindDownPlanBody(int minutes, String time) {
    return 'લગભગ $minutes મિનિટ, $time વાગ્યે લાઇટ બંધ સાથે પૂરું.';
  }

  @override
  String get wellBeginBodyScan => 'બોડી સ્કેન શરૂ કરો';

  @override
  String get wellEndWindDown => 'શાંત થવાનું પૂરું કરો';

  @override
  String get wellStartWindDownNow => 'હમણાં શાંત થવાનું શરૂ કરો';

  @override
  String get wellWindDownChecklist => 'શાંત થવાની ચેકલિસ્ટ';

  @override
  String get wellHowDidYouSleep => 'તમને ઊંઘ કેવી આવી?';

  @override
  String get wellLastNight => 'ગઈ રાત';

  @override
  String wellHoursMinutes(int hours, String minutes) {
    return '$hours ક. $minutes મિ.';
  }

  @override
  String get wellLoadSleepWeekFailed =>
      'અમે તમારા અઠવાડિયાની ઊંઘ લોડ કરી શક્યા નહીં';

  @override
  String get wellRateFewNights =>
      'થોડી રાતોને રેટ કરો અને તમારું અઠવાડિયું અહીં દેખાશે.';

  @override
  String wellSleepWeekSemantic(String low, String high) {
    return 'આ અઠવાડિયે ઊંઘ, રાત્રે $low થી $high વચ્ચે';
  }

  @override
  String wellSleepAverage(String average) {
    return 'આ અઠવાડિયાની સરેરાશ $average, તમારા પોતાના ચેક-ઇનમાંથી.';
  }

  @override
  String get wellSteadyBedtimeFallback => 'સૂવાનો નિયમિત સમય કેમ મદદ કરે છે';

  @override
  String wellMinRead(int minutes) {
    return '$minutes મિનિટનું વાંચન';
  }

  @override
  String get wellPoorSleepTitle => 'જો ખરાબ ઊંઘ ચાલુ રહે';

  @override
  String get wellPoorSleepBody =>
      'જ્યારે ઊંઘની તકલીફ અઠવાડિયાઓ સુધી ચાલે અથવા તમારા દિવસો પર અસર કરે, ત્યારે કોઈ નિષ્ણાત તેનું કારણ શોધવામાં મદદ કરી શકે છે. આ અભ્યાસો દિનચર્યામાં મદદ કરે છે; તે અનિદ્રાની સારવાર કરતા નથી.';

  @override
  String get wellFindHelp => 'મદદ શોધો';

  @override
  String get wellWindDownReminder =>
      'લાઇટ બંધ કરવાના 20 મિનિટ પહેલાં એક હળવું રિમાઇન્ડર. તે શાંત રહે છે અને ક્યારેય ફરી આવતું નથી.';

  @override
  String wellStartAt(String time) {
    return '$time વાગ્યે શરૂ';
  }

  @override
  String wellLightsOutAt(String time) {
    return '$time વાગ્યે લાઇટ બંધ';
  }

  @override
  String get wellBreatheIn => 'શ્વાસ લો';

  @override
  String get wellBreatheOut => 'શ્વાસ છોડો';

  @override
  String get wellBreatheRest => 'આરામ';

  @override
  String get wellPaused => 'થોભાવ્યું';

  @override
  String get wellSlower => 'ધીમું';

  @override
  String get wellFaster => 'ઝડપી';

  @override
  String wellPaceSemantic(int inhale, int exhale) {
    return 'તમારી ગતિ: $inhale સેકન્ડ અંદર, $exhale સેકન્ડ બહાર';
  }

  @override
  String get wellYourPace => 'તમારી ગતિ';

  @override
  String get wellResume => 'ફરી શરૂ કરો';

  @override
  String get wellFinish => 'પૂરું કરો';

  @override
  String get wellLightHeaded =>
      'માથું હળવું લાગે છે? અટકી જાઓ અને સામાન્ય રીતે શ્વાસ લો.';

  @override
  String get wellTryGrounding => 'તેના બદલે ગ્રાઉન્ડિંગ અજમાવો';

  @override
  String get wellStopAndClose => 'અટકો અને બંધ કરો';

  @override
  String get wellSafetyInfo => 'સલામતી માહિતી';

  @override
  String get wellBreathStopInfo =>
      'શ્વાસ હળવો રાખો અને તેને ક્યારેય રોકશો નહીં. જો ચક્કર આવે, માથું હળવું લાગે, શ્વાસ ચડે, ગભરાટ થાય કે વધુ તકલીફ લાગે, તો અટકી જાઓ અને સામાન્ય રીતે શ્વાસ લો.';

  @override
  String wellBreathHowReduced(String inCue, String outCue) {
    return 'ગણતરી “$inCue” પર ચાલે ત્યારે શ્વાસ લો, અને “$outCue” પર છોડો. આરામદાયક લાગે તો નાક વડે.';
  }

  @override
  String get wellBreathHow =>
      'વર્તુળ મોટું થાય ત્યારે શ્વાસ લો, નાનું થાય ત્યારે છોડો. આરામદાયક લાગે તો નાક વડે શ્વાસ લો.';

  @override
  String get wellTranscript => 'ટ્રાન્સક્રિપ્ટ';

  @override
  String get wellSleepTimer => 'સ્લીપ ટાઇમર';

  @override
  String get wellSleepTimerOff => 'બંધ · અંત સુધી ચલાવો';

  @override
  String wellPauseAfter(int minutes) {
    return '$minutes મિનિટ પછી થોભાવો';
  }

  @override
  String get wellCloseSession => 'સેશન બંધ કરો';

  @override
  String get wellCaptionsOn => 'કૅપ્શન ચાલુ';

  @override
  String get wellCaptionsOff => 'કૅપ્શન બંધ';

  @override
  String get wellClosePlayer => 'પ્લેયર બંધ કરો';

  @override
  String wellSleepTimerSet(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'સ્લીપ ટાઇમર, $minutes મિનિટ',
      one: 'સ્લીપ ટાઇમર, 1 મિનિટ',
    );
    return '$_temp0';
  }

  @override
  String wellPoseOf(int current, int total) {
    return '$totalમાંથી આસન $current';
  }

  @override
  String wellStageOf(int current, int total) {
    return '$totalમાંથી તબક્કો $current';
  }

  @override
  String wellSeated(String line) {
    return 'બેસીને: $line';
  }

  @override
  String get wellBack10 => '10 સેકન્ડ પાછળ';

  @override
  String get wellForward10 => '10 સેકન્ડ આગળ';

  @override
  String get wellStandingVersion => 'ઊભા રહીને';

  @override
  String get wellChairVersion => 'ખુરશી પર';

  @override
  String get wellNextPose => 'આગલું આસન';

  @override
  String get wellBackgroundSound => 'બેકગ્રાઉન્ડ અવાજ';

  @override
  String get wellBackgroundSoundOn => 'બેકગ્રાઉન્ડ અવાજ ચાલુ';

  @override
  String get wellBackgroundSoundOff => 'બેકગ્રાઉન્ડ અવાજ બંધ';

  @override
  String wellPlaybackSpeed(String speed) {
    return 'પ્લેબેક ઝડપ $speed';
  }

  @override
  String get wellSafetyWhenStop => 'સલામતી: ક્યારે અટકવું';

  @override
  String get wellPainDizziness => 'દુખાવો, ચક્કર કે તકલીફ?';

  @override
  String get wellStopAnyTime => 'ગમે ત્યારે અટકી જાઓ';

  @override
  String get wellHideTranscript => 'ટ્રાન્સક્રિપ્ટ છુપાવો';

  @override
  String wellVideoSemantic(String title) {
    return '$title વિડિયો';
  }

  @override
  String wellVideoChairSemantic(String title) {
    return '$title વિડિયો, ખુરશી પર';
  }

  @override
  String wellTranscriptLineSemantic(String time, String title, String line) {
    return '$time, $title. $line';
  }

  @override
  String get wellRestWell => 'સારો આરામ કરો';

  @override
  String get wellNicelyDone => 'સરસ કર્યું';

  @override
  String get wellAnyPracticeCounts => 'કોઈપણ અભ્યાસ ગણાય છે.';

  @override
  String get wellEverythingToday => 'આજ માટે બસ આટલું જ.';

  @override
  String wellProgressToday(String done, String total) {
    return 'આજ માટે $totalમાંથી $done થયા.';
  }

  @override
  String wellNumberWord(String n) {
    String _temp0 = intl.Intl.selectLogic(n, {
      '0': 'એક પણ નહીં',
      '1': 'એક',
      '2': 'બે',
      '3': 'ત્રણ',
      '4': 'ચાર',
      '5': 'પાંચ',
      '6': 'છ',
      '7': 'સાત',
      '8': 'આઠ',
      'other': '$n',
    });
    return '$_temp0';
  }

  @override
  String wellDoneBody(String title, int minutes, String progress) {
    return '$title · $minutes મિનિટ. $progress';
  }

  @override
  String wellDoneBodyQuiet(String title, int minutes, String progress) {
    return '$title · $minutes મિનિટ. $progress આજે રાત્રે બીજું કંઈ કરવાનું નથી.';
  }

  @override
  String get wellStoppingFine => 'અટકી જવું હંમેશા ઠીક છે';

  @override
  String wellPractisedFor(int minutes) {
    return 'તમે $minutes મિનિટ અભ્યાસ કર્યો. તમે ઇચ્છો તો તે પણ ગણાય છે.';
  }

  @override
  String get wellListeningIsPractice =>
      'તમને શું જોઈએ છે તે સાંભળવું પણ અભ્યાસનો ભાગ છે.';

  @override
  String get wellCountItToday => 'આજ માટે ગણો';

  @override
  String get wellBackToToday => 'આજ પર પાછા';

  @override
  String get wellTalkWithCompanion => 'સાથી સાથે તેના વિશે વાત કરો';

  @override
  String get wellFeedbackPrompt =>
      'તમારો જવાબ નક્કી કરે છે કે અમે આગળ શું સૂચવીએ.';

  @override
  String get wellFeedbackHelpfulReply => 'આભાર. અમે આના જેવું વધુ સૂચવીશું.';

  @override
  String get wellFeedbackNotHelpfulReply =>
      'જણાવવા બદલ આભાર. અમે તે ઓછું સૂચવીશું અને કંઈક અલગ અજમાવીશું.';

  @override
  String get wellFeedbackUncomfortableReply =>
      'અમને જણાવવા બદલ આભાર. અમે આ સૂચવવાનું બંધ કરીશું. અસહજતા સહન કરીને આગળ વધવાની તમારે ક્યારેય જરૂર નથી.';

  @override
  String get wellGentlerOption => 'વધુ હળવો વિકલ્પ';

  @override
  String get wellHowDidThatFeel => 'તે કેવું લાગ્યું?';

  @override
  String get wellFeedbackNotSaved =>
      'તમારો જવાબ સેવ થયો નહીં. થોડી વારમાં ફરી પ્રયાસ કરો.';

  @override
  String get wellWorseReply =>
      'અમને દુઃખ છે કે તેનાથી મુશ્કેલી વધી. અમે તે ફરી સૂચવીશું નહીં. જો આ લાગણી ચાલુ રહે, તો કોઈ સાથે વાત કરવાથી મદદ મળી શકે છે.';

  @override
  String get wellTalkItThrough => 'વાત કરો';

  @override
  String get wellTalkItThroughSub => 'AI સાથી · ક્લિનિશિયન નથી';

  @override
  String get wellFindProfessional => 'નિષ્ણાત શોધો';

  @override
  String get wellFindProfessionalSub =>
      'આ અઠવાડિયે સમય ધરાવતા કાઉન્સેલર અને મનોવૈજ્ઞાનિકો';

  @override
  String get wellNeedHelpNow => 'અત્યારે જ મદદ જોઈએ છે?';

  @override
  String get wellNeedHelpNowSub => 'મફત, તાત્કાલિક મદદ, ગમે ત્યારે';

  @override
  String get wellMettafyDisclaimer =>
      'Mettafy સુખાકારીમાં મદદ કરે છે. તે નિદાન કે સારવાર કરતું નથી.';

  @override
  String get wellFeelNow => 'હવે કેવું લાગે છે?';

  @override
  String wellFeelBefore(String mood) {
    return 'પહેલાં તમે કહ્યું હતું: $mood.';
  }

  @override
  String wellFeelUp(String before, String after) {
    return '$before થી $after.';
  }

  @override
  String get wellFeelUpBody =>
      'આજે થોડી મિનિટોએ ફરક પાડ્યો. એ તમારું પોતાનું છે.';

  @override
  String get wellFeelSame =>
      'તમે સ્થિર રહ્યાં. લાગણી ગમે તે હોય, સમય કાઢવો મહત્ત્વનું છે.';

  @override
  String get wellFeelLow =>
      'પ્રામાણિકપણે જણાવવા બદલ આભાર. કેટલાક દિવસો ભારે હોય છે, અને એ ભાર તમારે એકલાં ઉપાડવાનો નથી.';

  @override
  String get wellFeelThanks =>
      'આભાર. એનાથી Mettafy ને સમજાય છે કે તમારા માટે શું કામ કરે છે.';

  @override
  String get wellNewStar => 'તમારા આકાશમાં એક નવો તારો';
}
