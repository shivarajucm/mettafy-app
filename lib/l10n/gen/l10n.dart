import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'l10n_ar.dart';
import 'l10n_bn.dart';
import 'l10n_en.dart';
import 'l10n_es.dart';
import 'l10n_fr.dart';
import 'l10n_gu.dart';
import 'l10n_hi.dart';
import 'l10n_kn.dart';
import 'l10n_ml.dart';
import 'l10n_mr.dart';
import 'l10n_or.dart';
import 'l10n_pt.dart';
import 'l10n_ru.dart';
import 'l10n_sw.dart';
import 'l10n_ta.dart';
import 'l10n_te.dart';
import 'l10n_ur.dart';
import 'l10n_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of L10n
/// returned by `L10n.of(context)`.
///
/// Applications need to include `L10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: L10n.localizationsDelegates,
///   supportedLocales: L10n.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the L10n.supportedLocales
/// property.
abstract class L10n {
  L10n(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static L10n of(BuildContext context) {
    return Localizations.of<L10n>(context, L10n)!;
  }

  static const LocalizationsDelegate<L10n> delegate = _L10nDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('bn'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('gu'),
    Locale('hi'),
    Locale('kn'),
    Locale('ml'),
    Locale('mr'),
    Locale('or'),
    Locale('pt'),
    Locale('ru'),
    Locale('sw'),
    Locale('ta'),
    Locale('te'),
    Locale('ur'),
    Locale('zh'),
  ];

  /// Sign-in found a deleted account in cold storage: dialog title.
  ///
  /// In en, this message translates to:
  /// **'Restore your account?'**
  String get accountRestoreTitle;

  /// Dialog body: the account was deleted but can be restored as it was.
  ///
  /// In en, this message translates to:
  /// **'This account was deleted. Everything in it is kept safely and can come back now, just as you left it.'**
  String get accountRestoreBody;

  /// Button that restores the deleted account.
  ///
  /// In en, this message translates to:
  /// **'Restore my account'**
  String get accountRestoreAction;

  /// Button that closes the restore dialog.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get accountRestoreNotNow;

  /// Shown on the sign-in screen after choosing not to restore.
  ///
  /// In en, this message translates to:
  /// **'Your account stays deleted. To have it erased for good, contact us.'**
  String get accountRestoreDeclined;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Guided assessment'**
  String get engTitle;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Guided assessments'**
  String get engGuidedTitle;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Several short steps in one sitting: questions, simple games and, only if you choose, voice or video. You can leave out any step.'**
  String get engGuidedIntro;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Continue · {done} of {total} steps done'**
  String engContinueProgress(int done, int total);

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'From your professional · {done} of {total} steps done'**
  String engAssignedContinue(int done, int total);

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'About {minutes} min'**
  String engAboutMinutes(int minutes);

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String engMinShort(int minutes);

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Pro'**
  String get engProBadge;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Preview: not yet reviewed'**
  String get engDraftBadge;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'{what} (optional)'**
  String engOptional(String what);

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Only if your answers call for it'**
  String get engOnlyIfNeeded;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'You can leave this out'**
  String get engYouCanLeaveOut;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Quick'**
  String get engModeQuick;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get engModeStandard;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'In depth'**
  String get engModeComprehensive;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Questions'**
  String get engModalityQuestions;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Games'**
  String get engModalityVisual;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Listening or voice'**
  String get engModalityAudio;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get engModalityVideo;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Standard questionnaire'**
  String get engLayerValidated;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Thinking task'**
  String get engLayerCognitive;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'How you feel now'**
  String get engLayerSelfReport;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Exploratory'**
  String get engLayerExploratory;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'What it looks at'**
  String get engWhatItLooksAt;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Before you start'**
  String get engBeforeYouStart;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'What it cannot do'**
  String get engWhatItCannotDo;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Begin'**
  String get engBeginPathway;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Back to assessments'**
  String get engBackToAssess;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t load this assessment.'**
  String get engPathwayMissing;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Part of Mettafy Pro'**
  String get engProTitle;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'This guided assessment comes with Mettafy Pro. The single questionnaires and help in a crisis stay free.'**
  String get engProBody;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'See plans'**
  String get engSeePlans;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get engTryAgain;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get engClose;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get engPause;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'{percent}% done'**
  String engProgressLabel(int percent);

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Paused. Pick up where you left off from Assessments.'**
  String get engPausedToast;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Stop this assessment?'**
  String get engLeaveTitle;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Your progress in this assessment and any recordings will be deleted. Questionnaire results you already finished stay in your history.'**
  String get engLeaveBody;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Keep going'**
  String get engKeepGoing;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Stop and delete'**
  String get engLeaveAndDelete;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get engPausedTitle;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} steps done. Carry on whenever you\'re ready.'**
  String engPausedBody(int done, int total);

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Carry on'**
  String get engResume;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Putting your report together'**
  String get engProcessingTitle;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'We\'re measuring your recordings. This usually takes under a minute, and you can leave this screen: the report will be waiting.'**
  String get engProcessingBody;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'All done. Thank you.'**
  String get engDoneTitle;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Your report is ready.'**
  String get engDoneBody;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Your report is ready. Some of your answers are in a range where we suggest talking with a professional.'**
  String get engDoneReview;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'See your report'**
  String get engSeeReport;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'This assessment has ended'**
  String get engEndedTitle;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'You can start a new one any time from Assessments.'**
  String get engEndedBody;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'{task} may not have measured well'**
  String engRetryTitle(String task);

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Noise, an interruption or a short recording can affect it. You can try once more, or carry on: the report will say it may be less reliable.'**
  String get engRetryBody;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Carry on'**
  String get engCarryOn;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'I can\'t do this step'**
  String get engSkipThisStep;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'This step isn\'t available on this device.'**
  String get engStepNotSupported;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Before you begin'**
  String get engConsentTitle;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'This assessment helps you understand how you\'ve been. It can\'t diagnose anything, and it isn\'t a substitute for a professional.'**
  String get engConsentIntro;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'I understand this is a check-in, not a diagnosis'**
  String get engConsentAck;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Mettafy may score my answers and tasks to build my report'**
  String get engConsentProcessing;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get engConsentOptional;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Record my voice for the speaking steps'**
  String get engConsentAudio;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'We measure timing and pauses, never who you are. Without this, the speaking steps are left out.'**
  String get engConsentAudioBody;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Record video for the video conversation'**
  String get engConsentVideo;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'We check whether your face is visible and the lighting, never your emotions. Needs your voice too.'**
  String get engConsentVideoBody;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Keep my recordings for 7 days'**
  String get engConsentKeep;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Otherwise they are deleted as soon as they\'ve been measured.'**
  String get engConsentKeepBody;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'You can change these any time in Privacy, and delete recordings from your report.'**
  String get engConsentRevocable;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Agree and continue'**
  String get engAgreeContinue;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'A quick check'**
  String get engReadyTitle;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Find a quiet spot where you won\'t be interrupted for a few minutes.'**
  String get engReadyIntro;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Nothing to set up for this one.'**
  String get engReadyNothingNeeded;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Microphone'**
  String get engMicrophone;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get engCamera;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get engDeviceReady;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Permission not given'**
  String get engDeviceDenied;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Not available on this device'**
  String get engDeviceUnsupported;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Checking…'**
  String get engDeviceChecking;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Steps that need it will be left out. You can allow it in your device settings and come back.'**
  String get engDeniedNote;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Can you play sound right now?'**
  String get engSoundQuestion;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Yes, sound is on'**
  String get engSoundOn;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Not right now'**
  String get engSoundOff;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get engStart;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Begin'**
  String get engBegin;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Leave this out'**
  String get engLeaveOut;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get engNotNow;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Skipped steps are listed in your report so it\'s clear what it is based on.'**
  String get engSkipNote;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get engContinue;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'I\'m ready'**
  String get engStartTask;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get engDone;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Saving'**
  String get engSaving;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'On a computer you can press the space bar instead of tapping.'**
  String get engKeyboardHint;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Shapes will appear one at a time in the box.'**
  String get engTargetIntro1;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Tap as quickly as you can when you see this shape, and do nothing for any other.'**
  String get engTargetIntro2;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'You\'ll hear a high tone and a low tone, in random order.'**
  String get engToneIntro1;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Tap as quickly as you can when you hear the high tone, and do nothing for the low one.'**
  String get engToneIntro2;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Response area. Tap or press space.'**
  String get engTapLabel;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Tap only for the target. It\'s fine to miss a few.'**
  String get engTapHint;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Play the high tone'**
  String get engPlayHigh;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Play the low tone'**
  String get engPlayLow;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'We\'ll show you some shapes, one at a time. Try to remember them.'**
  String get engMemoryIntro1;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'There are {count} shapes. Afterwards you\'ll pick them out from a larger set, and again a little later.'**
  String engMemoryIntro2(int count);

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Shape {n} of {total}'**
  String engMemoryShapeOf(int n, int total);

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Pick the shapes you saw.'**
  String get engMemoryPick;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'One more time: pick the shapes you saw at the start.'**
  String get engMemoryPickAgain;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Breathe slowly for a moment. {seconds} s'**
  String engMemoryWait(int seconds);

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Each puzzle is a grid with one piece missing. Choose the piece that fits the pattern.'**
  String get engPatternIntro1;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'You have up to {seconds} seconds for each. Take your time; there\'s no penalty for guessing.'**
  String engPatternIntro2(int seconds);

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Puzzle {n} of {total}'**
  String engPatternOf(int n, int total);

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'{seconds} s'**
  String engSecondsLeft(int seconds);

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Which piece completes it?'**
  String get engPatternChoose;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Option {n}'**
  String engOptionN(int n);

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'A shape appears with a rule above it: COLOUR or SHAPE.'**
  String get engSwitchIntro1;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'For COLOUR: blue goes left, orange goes right. For SHAPE: circle goes left, square goes right.'**
  String get engSwitchIntro2;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'On a computer, use F or ← for left and J or → for right.'**
  String get engSwitchKeys;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'COLOUR'**
  String get engSwitchCueColour;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'SHAPE'**
  String get engSwitchCueShape;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Blue'**
  String get engColourBlue;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Orange'**
  String get engColourOrange;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Circle'**
  String get engShapeCircle;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Square'**
  String get engShapeSquare;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'You\'ll see photos of faces. Choose the word that best fits each expression.'**
  String get engFacesIntro1;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Go with your first impression. There\'s no time limit.'**
  String get engFacesIntro2;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'A face showing an expression'**
  String get engFaceImage;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Not answered yet: move the slider, or leave it blank.'**
  String get engSliderUntouched;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Microphone on'**
  String get engMicOn;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Camera and microphone on'**
  String get engCameraAndMicOn;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Your voice stays private'**
  String get engVoicePrivacyTitle;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'We measure how you speak (pace and pauses), not who you are. The recording is deleted once measured unless you chose to keep it.'**
  String get engVoicePrivacyBody;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'First, you\'ll read a short story. Then you\'ll tell it back in your own words.'**
  String get engStoryFirst;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Speak for up to {seconds} seconds (at least {min} if you can).'**
  String engSpeakFor(int seconds, int min);

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Read the story'**
  String get engReadStory;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'When you\'re ready, start recording and tell the story back in your own words. The text will be hidden.'**
  String get engStoryThen;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Start recording'**
  String get engStartRecording;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Tell the story back in your own words.'**
  String get engRetellNow;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'{elapsed} of {total} s'**
  String engRecordingTime(int elapsed, int total);

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get engStopRecording;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'You recorded {seconds} seconds.'**
  String engRecordedSeconds(int seconds);

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'That\'s a little short to measure well. You can record again, or send it as it is.'**
  String get engRecordingShort;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Use this recording'**
  String get engSendRecording;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Record again'**
  String get engRecordAgain;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Sending securely…'**
  String get engUploading;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t use the microphone'**
  String get engMicUnavailable;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Check the permission in your device settings, or skip this step.'**
  String get engMicUnavailableBody;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Your video stays private'**
  String get engVideoPrivacyTitle;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'We check whether your face is visible, the lighting and the sound. We never read emotions from your face. The video is deleted once measured unless you chose to keep it.'**
  String get engVideoPrivacyBody;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'We\'ll ask {count} short questions. Answer each for up to {seconds} seconds, or move on whenever you like.'**
  String engVideoHow(int count, int seconds);

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Turn on camera'**
  String get engTurnOnCamera;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Preview, not recording'**
  String get engPreviewNotRecording;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Make sure your face is in the frame and well lit.'**
  String get engCheckFraming;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Start recording'**
  String get engStartVideo;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Question {n} of {total}'**
  String engQuestionOf(int n, int total);

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Next question'**
  String get engNextQuestion;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get engFinishVideo;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t use the camera'**
  String get engCameraUnavailable;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Check the permission in your device settings, or skip this step.'**
  String get engCameraUnavailableBody;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Your report'**
  String get engReportTitle;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Your report isn\'t ready yet. Try again in a moment.'**
  String get engReportNotReady;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'You don\'t have to handle this alone'**
  String get engSafetyTitle;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Some of your answers suggest you may be going through something very hard. Talking to someone now can help.'**
  String get engSafetyBody;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Talk to someone now'**
  String get engTalkNow;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'A professional review is suggested'**
  String get engReviewTitle;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Some results are in a range where talking with a psychologist or psychiatrist could help.'**
  String get engReviewBody;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Questionnaires'**
  String get engSectionScreening;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Thinking tasks'**
  String get engSectionTasks;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Speaking (exploratory)'**
  String get engSectionSpeech;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Video (exploratory)'**
  String get engSectionVideo;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'What might help'**
  String get engSectionNext;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'What this report is based on'**
  String get engSectionMissing;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Keep in mind'**
  String get engSectionLimits;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Your recordings'**
  String get engSectionRecordings;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Not done'**
  String get engNotDone;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'This may not have measured well (noise, interruption or a short recording).'**
  String get engLowQuality;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Last time: {value} on {date}'**
  String engPreviously(String value, String date);

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Every step was completed.'**
  String get engNothingMissing;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Steps marked as possibly less reliable are shown with a note.'**
  String get engQualityNote;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'We don\'t add these results into one score: they measure different things.'**
  String get engNoCombinedScore;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Your recordings were deleted after they were measured.'**
  String get engRecordingsGone;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 recording is kept for now.} other{{count} recordings are kept for now.}} They are deleted automatically after 7 days.'**
  String engRecordingsKept(int count);

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Delete recordings now'**
  String get engDeleteRecordings;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Delete your recordings?'**
  String get engDeleteRecordingsTitle;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'The recordings are removed for good. Your report stays as it is.'**
  String get engDeleteRecordingsBody;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get engDelete;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Recordings deleted'**
  String get engRecordingsDeleted;

  /// Guided multimodal assessment
  ///
  /// In en, this message translates to:
  /// **'Assessment v{pathway} · rules {rules} · report {report} · task scoring {scoring}'**
  String engVersions(
    String pathway,
    String rules,
    String report,
    String scoring,
  );

  /// VALIDATED TRANSLATION ONLY: wording of a licensed instrument's response scale
  ///
  /// In en, this message translates to:
  /// **'Not at all'**
  String get assessScaleFreqNotAtAll;

  /// VALIDATED TRANSLATION ONLY: wording of a licensed instrument's response scale
  ///
  /// In en, this message translates to:
  /// **'Several days'**
  String get assessScaleFreqSeveralDays;

  /// VALIDATED TRANSLATION ONLY: wording of a licensed instrument's response scale
  ///
  /// In en, this message translates to:
  /// **'More than half the days'**
  String get assessScaleFreqMoreThanHalfTheDays;

  /// VALIDATED TRANSLATION ONLY: wording of a licensed instrument's response scale
  ///
  /// In en, this message translates to:
  /// **'Nearly every day'**
  String get assessScaleFreqNearlyEveryDay;

  /// Answer option on the Mettafy wellbeing check (our own wording)
  ///
  /// In en, this message translates to:
  /// **'Not at all'**
  String get assessScaleOftenNotAtAll;

  /// Answer option on the Mettafy wellbeing check (our own wording)
  ///
  /// In en, this message translates to:
  /// **'Rarely'**
  String get assessScaleOftenRarely;

  /// Answer option on the Mettafy wellbeing check (our own wording)
  ///
  /// In en, this message translates to:
  /// **'Sometimes'**
  String get assessScaleOftenSometimes;

  /// Answer option on the Mettafy wellbeing check (our own wording)
  ///
  /// In en, this message translates to:
  /// **'Often'**
  String get assessScaleOftenOften;

  /// Answer option on the Mettafy wellbeing check (our own wording)
  ///
  /// In en, this message translates to:
  /// **'Most of the time'**
  String get assessScaleOftenMostOfTheTime;

  /// VALIDATED TRANSLATION ONLY: wording of a licensed instrument's response scale
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get assessScaleNeverNever;

  /// VALIDATED TRANSLATION ONLY: wording of a licensed instrument's response scale
  ///
  /// In en, this message translates to:
  /// **'Almost never'**
  String get assessScaleNeverAlmostNever;

  /// VALIDATED TRANSLATION ONLY: wording of a licensed instrument's response scale
  ///
  /// In en, this message translates to:
  /// **'Sometimes'**
  String get assessScaleNeverSometimes;

  /// VALIDATED TRANSLATION ONLY: wording of a licensed instrument's response scale
  ///
  /// In en, this message translates to:
  /// **'Fairly often'**
  String get assessScaleNeverFairlyOften;

  /// VALIDATED TRANSLATION ONLY: wording of a licensed instrument's response scale
  ///
  /// In en, this message translates to:
  /// **'Very often'**
  String get assessScaleNeverVeryOften;

  /// VALIDATED TRANSLATION ONLY: wording of a licensed instrument's response scale
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get assessScaleSeverityNone;

  /// VALIDATED TRANSLATION ONLY: wording of a licensed instrument's response scale
  ///
  /// In en, this message translates to:
  /// **'Mild'**
  String get assessScaleSeverityMild;

  /// VALIDATED TRANSLATION ONLY: wording of a licensed instrument's response scale
  ///
  /// In en, this message translates to:
  /// **'Moderate'**
  String get assessScaleSeverityModerate;

  /// VALIDATED TRANSLATION ONLY: wording of a licensed instrument's response scale
  ///
  /// In en, this message translates to:
  /// **'Severe'**
  String get assessScaleSeveritySevere;

  /// VALIDATED TRANSLATION ONLY: wording of a licensed instrument's response scale
  ///
  /// In en, this message translates to:
  /// **'Very severe'**
  String get assessScaleSeverityVerySevere;

  /// VALIDATED TRANSLATION ONLY: wording of a licensed instrument's response scale
  ///
  /// In en, this message translates to:
  /// **'Not at all'**
  String get assessScaleMuchNotAtAll;

  /// VALIDATED TRANSLATION ONLY: wording of a licensed instrument's response scale
  ///
  /// In en, this message translates to:
  /// **'A little'**
  String get assessScaleMuchALittle;

  /// VALIDATED TRANSLATION ONLY: wording of a licensed instrument's response scale
  ///
  /// In en, this message translates to:
  /// **'Somewhat'**
  String get assessScaleMuchSomewhat;

  /// VALIDATED TRANSLATION ONLY: wording of a licensed instrument's response scale
  ///
  /// In en, this message translates to:
  /// **'Much'**
  String get assessScaleMuchMuch;

  /// VALIDATED TRANSLATION ONLY: wording of a licensed instrument's response scale
  ///
  /// In en, this message translates to:
  /// **'Very much'**
  String get assessScaleMuchVeryMuch;

  /// VALIDATED TRANSLATION ONLY: wording of a licensed instrument's response scale
  ///
  /// In en, this message translates to:
  /// **'Very satisfied'**
  String get assessScaleSatisfiedVerySatisfied;

  /// VALIDATED TRANSLATION ONLY: wording of a licensed instrument's response scale
  ///
  /// In en, this message translates to:
  /// **'Satisfied'**
  String get assessScaleSatisfiedSatisfied;

  /// VALIDATED TRANSLATION ONLY: wording of a licensed instrument's response scale
  ///
  /// In en, this message translates to:
  /// **'Neither'**
  String get assessScaleSatisfiedNeither;

  /// VALIDATED TRANSLATION ONLY: wording of a licensed instrument's response scale
  ///
  /// In en, this message translates to:
  /// **'Dissatisfied'**
  String get assessScaleSatisfiedDissatisfied;

  /// VALIDATED TRANSLATION ONLY: wording of a licensed instrument's response scale
  ///
  /// In en, this message translates to:
  /// **'Very dissatisfied'**
  String get assessScaleSatisfiedVeryDissatisfied;

  /// VALIDATED TRANSLATION ONLY: wording of a licensed instrument's response scale
  ///
  /// In en, this message translates to:
  /// **'Strongly disagree'**
  String get assessScaleAgreeStronglyDisagree;

  /// VALIDATED TRANSLATION ONLY: wording of a licensed instrument's response scale
  ///
  /// In en, this message translates to:
  /// **'Disagree'**
  String get assessScaleAgreeDisagree;

  /// VALIDATED TRANSLATION ONLY: wording of a licensed instrument's response scale
  ///
  /// In en, this message translates to:
  /// **'Neutral'**
  String get assessScaleAgreeNeutral;

  /// VALIDATED TRANSLATION ONLY: wording of a licensed instrument's response scale
  ///
  /// In en, this message translates to:
  /// **'Agree'**
  String get assessScaleAgreeAgree;

  /// VALIDATED TRANSLATION ONLY: wording of a licensed instrument's response scale
  ///
  /// In en, this message translates to:
  /// **'Strongly agree'**
  String get assessScaleAgreeStronglyAgree;

  /// VALIDATED TRANSLATION ONLY: wording of a licensed instrument's response scale
  ///
  /// In en, this message translates to:
  /// **'Hardly ever'**
  String get assessScaleHardlyHardlyEver;

  /// VALIDATED TRANSLATION ONLY: wording of a licensed instrument's response scale
  ///
  /// In en, this message translates to:
  /// **'Some of the time'**
  String get assessScaleHardlySomeOfTheTime;

  /// VALIDATED TRANSLATION ONLY: wording of a licensed instrument's response scale
  ///
  /// In en, this message translates to:
  /// **'Often'**
  String get assessScaleHardlyOften;

  /// VALIDATED TRANSLATION ONLY: wording of a licensed instrument's response scale
  ///
  /// In en, this message translates to:
  /// **'At no time'**
  String get assessScaleTimeAtNoTime;

  /// VALIDATED TRANSLATION ONLY: wording of a licensed instrument's response scale
  ///
  /// In en, this message translates to:
  /// **'Some of the time'**
  String get assessScaleTimeSomeOfTheTime;

  /// VALIDATED TRANSLATION ONLY: wording of a licensed instrument's response scale
  ///
  /// In en, this message translates to:
  /// **'Less than half of the time'**
  String get assessScaleTimeLessThanHalfOfTheTime;

  /// VALIDATED TRANSLATION ONLY: wording of a licensed instrument's response scale
  ///
  /// In en, this message translates to:
  /// **'More than half of the time'**
  String get assessScaleTimeMoreThanHalfOfTheTime;

  /// VALIDATED TRANSLATION ONLY: wording of a licensed instrument's response scale
  ///
  /// In en, this message translates to:
  /// **'Most of the time'**
  String get assessScaleTimeMostOfTheTime;

  /// VALIDATED TRANSLATION ONLY: wording of a licensed instrument's response scale
  ///
  /// In en, this message translates to:
  /// **'All of the time'**
  String get assessScaleTimeAllOfTheTime;

  /// Why we ask questions about this area (Mettafy wellbeing check)
  ///
  /// In en, this message translates to:
  /// **'Mood sets the tone for most days. Asking about good and harder moments together gives a fairer picture than either alone.'**
  String get assessWbWhyMood;

  /// Why we ask questions about this area (Mettafy wellbeing check)
  ///
  /// In en, this message translates to:
  /// **'Sleep affects energy, mood and concentration. Your answers help us suggest the right wind-down activities.'**
  String get assessWbWhySleep;

  /// Why we ask questions about this area (Mettafy wellbeing check)
  ///
  /// In en, this message translates to:
  /// **'Stress that does not switch off tends to show up in sleep and mood. This helps us see whether it is building up.'**
  String get assessWbWhyStress;

  /// Why we ask questions about this area (Mettafy wellbeing check)
  ///
  /// In en, this message translates to:
  /// **'Feeling connected to others is one of the strongest protectors of wellbeing.'**
  String get assessWbWhyConnection;

  /// Name of a check, never a disorder name
  ///
  /// In en, this message translates to:
  /// **'Wellbeing check'**
  String get assessInsWellbeingTitle;

  /// Eyebrow above every question of a check
  ///
  /// In en, this message translates to:
  /// **'Over the last two weeks'**
  String get assessStemTwoWeeks;

  /// No description provided for @assessInsWellbeingSummary.
  ///
  /// In en, this message translates to:
  /// **'A broad look at four everyday areas: mood, sleep, stress and connection. It shows which areas are going well and which might be worth some attention, with suggestions for each.'**
  String get assessInsWellbeingSummary;

  /// Plain words used inside result sentences, e.g. 'Some answers suggest {concern} has been getting in the way'
  ///
  /// In en, this message translates to:
  /// **'one or more areas'**
  String get assessInsWellbeingConcern;

  /// "Why am I being asked this?" explanation for the check
  ///
  /// In en, this message translates to:
  /// **'This check looks across everyday areas so your plan can focus on what matters most to you right now.'**
  String get assessInsWellbeingWhy;

  /// Question on the Mettafy wellbeing check (our own wording)
  ///
  /// In en, this message translates to:
  /// **'How often have you felt cheerful and in good spirits?'**
  String get assessWbQ1;

  /// Question on the Mettafy wellbeing check (our own wording)
  ///
  /// In en, this message translates to:
  /// **'How often have you felt low, flat or down?'**
  String get assessWbQ2;

  /// Question on the Mettafy wellbeing check (our own wording)
  ///
  /// In en, this message translates to:
  /// **'How often have you enjoyed the things you usually like doing?'**
  String get assessWbQ3;

  /// Question on the Mettafy wellbeing check (our own wording)
  ///
  /// In en, this message translates to:
  /// **'How often have you felt hopeful about the days ahead?'**
  String get assessWbQ4;

  /// Question on the Mettafy wellbeing check (our own wording)
  ///
  /// In en, this message translates to:
  /// **'How often have you woken up feeling rested?'**
  String get assessWbQ5;

  /// Question on the Mettafy wellbeing check (our own wording)
  ///
  /// In en, this message translates to:
  /// **'How often has it been hard to fall asleep or stay asleep?'**
  String get assessWbQ6;

  /// Question on the Mettafy wellbeing check (our own wording)
  ///
  /// In en, this message translates to:
  /// **'How often have you felt sleepy or drained during the day?'**
  String get assessWbQ7;

  /// Question on the Mettafy wellbeing check (our own wording)
  ///
  /// In en, this message translates to:
  /// **'How often have you kept a fairly regular bedtime?'**
  String get assessWbQ8;

  /// Question on the Mettafy wellbeing check (our own wording)
  ///
  /// In en, this message translates to:
  /// **'How often have you felt on edge or unable to switch off?'**
  String get assessWbQ9;

  /// Question on the Mettafy wellbeing check (our own wording)
  ///
  /// In en, this message translates to:
  /// **'How often have you felt able to handle what the day asked of you?'**
  String get assessWbQ10;

  /// Question on the Mettafy wellbeing check (our own wording)
  ///
  /// In en, this message translates to:
  /// **'How often have you felt irritable or short-tempered?'**
  String get assessWbQ11;

  /// Question on the Mettafy wellbeing check (our own wording)
  ///
  /// In en, this message translates to:
  /// **'How often have you had time that felt like your own?'**
  String get assessWbQ12;

  /// Question on the Mettafy wellbeing check (our own wording)
  ///
  /// In en, this message translates to:
  /// **'How often have you felt close to the people around you?'**
  String get assessWbQ13;

  /// Question on the Mettafy wellbeing check (our own wording)
  ///
  /// In en, this message translates to:
  /// **'How often have you felt lonely or left out?'**
  String get assessWbQ14;

  /// Question on the Mettafy wellbeing check (our own wording)
  ///
  /// In en, this message translates to:
  /// **'How often have you had someone to talk to when you needed it?'**
  String get assessWbQ15;

  /// Question on the Mettafy wellbeing check (our own wording)
  ///
  /// In en, this message translates to:
  /// **'How often have you wanted to keep to yourself more than usual?'**
  String get assessWbQ16;

  /// Name of a check, never a disorder name
  ///
  /// In en, this message translates to:
  /// **'Mood check'**
  String get assessInsPhq9Title;

  /// No description provided for @assessInsPhq9Summary.
  ///
  /// In en, this message translates to:
  /// **'Looks at how often low mood, tiredness and loss of interest have been getting in your way. It gives you a range, with an explanation, and suggestions for what to do next.'**
  String get assessInsPhq9Summary;

  /// Plain words used inside result sentences, e.g. 'Some answers suggest {concern} has been getting in the way'
  ///
  /// In en, this message translates to:
  /// **'low mood'**
  String get assessInsPhq9Concern;

  /// "Why am I being asked this?" explanation for the check
  ///
  /// In en, this message translates to:
  /// **'These questions are part of a widely used mood screening. Together they show how much low mood has been affecting everyday life.'**
  String get assessInsPhq9Why;

  /// Our own plain-language description of what a licensed question is about (not the licensed wording)
  ///
  /// In en, this message translates to:
  /// **'Interest or pleasure in doing things'**
  String get assessInsPhq9Topic1;

  /// Our own plain-language description of what a licensed question is about (not the licensed wording)
  ///
  /// In en, this message translates to:
  /// **'Feeling low or without hope'**
  String get assessInsPhq9Topic2;

  /// Our own plain-language description of what a licensed question is about (not the licensed wording)
  ///
  /// In en, this message translates to:
  /// **'Sleep: too little or too much'**
  String get assessInsPhq9Topic3;

  /// Our own plain-language description of what a licensed question is about (not the licensed wording)
  ///
  /// In en, this message translates to:
  /// **'Tiredness or having little energy'**
  String get assessInsPhq9Topic4;

  /// Our own plain-language description of what a licensed question is about (not the licensed wording)
  ///
  /// In en, this message translates to:
  /// **'Appetite: too little or too much'**
  String get assessInsPhq9Topic5;

  /// Our own plain-language description of what a licensed question is about (not the licensed wording)
  ///
  /// In en, this message translates to:
  /// **'How you have been feeling about yourself'**
  String get assessInsPhq9Topic6;

  /// Our own plain-language description of what a licensed question is about (not the licensed wording)
  ///
  /// In en, this message translates to:
  /// **'Concentrating on everyday things'**
  String get assessInsPhq9Topic7;

  /// Our own plain-language description of what a licensed question is about (not the licensed wording)
  ///
  /// In en, this message translates to:
  /// **'Moving or speaking more slowly, or feeling restless'**
  String get assessInsPhq9Topic8;

  /// Our own plain-language description of what a licensed question is about (not the licensed wording)
  ///
  /// In en, this message translates to:
  /// **'Thoughts of being better off not here, or of hurting yourself'**
  String get assessInsPhq9Topic9;

  /// Name of a check, never a disorder name
  ///
  /// In en, this message translates to:
  /// **'Anxiety check'**
  String get assessInsGad7Title;

  /// No description provided for @assessInsGad7Summary.
  ///
  /// In en, this message translates to:
  /// **'Looks at how often worry, nervousness and feeling on edge have been getting in your way. It gives you a range, with an explanation, and suggestions for what to do next.'**
  String get assessInsGad7Summary;

  /// Plain words used inside result sentences, e.g. 'Some answers suggest {concern} has been getting in the way'
  ///
  /// In en, this message translates to:
  /// **'worry and nervousness'**
  String get assessInsGad7Concern;

  /// "Why am I being asked this?" explanation for the check
  ///
  /// In en, this message translates to:
  /// **'These questions are part of a widely used anxiety screening. They show how much worry has been affecting everyday life.'**
  String get assessInsGad7Why;

  /// Our own plain-language description of what a licensed question is about (not the licensed wording)
  ///
  /// In en, this message translates to:
  /// **'Feeling nervous or on edge'**
  String get assessInsGad7Topic1;

  /// Our own plain-language description of what a licensed question is about (not the licensed wording)
  ///
  /// In en, this message translates to:
  /// **'Being able to stop or control worrying'**
  String get assessInsGad7Topic2;

  /// Our own plain-language description of what a licensed question is about (not the licensed wording)
  ///
  /// In en, this message translates to:
  /// **'Worrying about many different things'**
  String get assessInsGad7Topic3;

  /// Our own plain-language description of what a licensed question is about (not the licensed wording)
  ///
  /// In en, this message translates to:
  /// **'Trouble relaxing'**
  String get assessInsGad7Topic4;

  /// Our own plain-language description of what a licensed question is about (not the licensed wording)
  ///
  /// In en, this message translates to:
  /// **'Feeling so restless it is hard to sit still'**
  String get assessInsGad7Topic5;

  /// Our own plain-language description of what a licensed question is about (not the licensed wording)
  ///
  /// In en, this message translates to:
  /// **'Becoming easily annoyed or irritable'**
  String get assessInsGad7Topic6;

  /// Our own plain-language description of what a licensed question is about (not the licensed wording)
  ///
  /// In en, this message translates to:
  /// **'Feeling as if something awful might happen'**
  String get assessInsGad7Topic7;

  /// Name of a check, never a disorder name
  ///
  /// In en, this message translates to:
  /// **'Stress check'**
  String get assessInsPss10Title;

  /// Eyebrow above every question of a check
  ///
  /// In en, this message translates to:
  /// **'In the last month'**
  String get assessStemLastMonth;

  /// No description provided for @assessInsPss10Summary.
  ///
  /// In en, this message translates to:
  /// **'Looks at how unpredictable, uncontrollable and overloaded life has felt lately. It measures perceived stress, not an illness.'**
  String get assessInsPss10Summary;

  /// Plain words used inside result sentences, e.g. 'Some answers suggest {concern} has been getting in the way'
  ///
  /// In en, this message translates to:
  /// **'stress'**
  String get assessInsPss10Concern;

  /// "Why am I being asked this?" explanation for the check
  ///
  /// In en, this message translates to:
  /// **'These questions measure how stressful life has felt to you, which is different from how much is going on.'**
  String get assessInsPss10Why;

  /// Our own plain-language description of what a licensed question is about (not the licensed wording)
  ///
  /// In en, this message translates to:
  /// **'Being upset by something unexpected'**
  String get assessInsPss10Topic1;

  /// Our own plain-language description of what a licensed question is about (not the licensed wording)
  ///
  /// In en, this message translates to:
  /// **'Feeling unable to control important things'**
  String get assessInsPss10Topic2;

  /// Our own plain-language description of what a licensed question is about (not the licensed wording)
  ///
  /// In en, this message translates to:
  /// **'Feeling nervous and stressed'**
  String get assessInsPss10Topic3;

  /// Our own plain-language description of what a licensed question is about (not the licensed wording)
  ///
  /// In en, this message translates to:
  /// **'Feeling confident handling personal problems'**
  String get assessInsPss10Topic4;

  /// Our own plain-language description of what a licensed question is about (not the licensed wording)
  ///
  /// In en, this message translates to:
  /// **'Feeling things were going your way'**
  String get assessInsPss10Topic5;

  /// Our own plain-language description of what a licensed question is about (not the licensed wording)
  ///
  /// In en, this message translates to:
  /// **'Feeling unable to cope with everything'**
  String get assessInsPss10Topic6;

  /// Our own plain-language description of what a licensed question is about (not the licensed wording)
  ///
  /// In en, this message translates to:
  /// **'Being able to control irritations'**
  String get assessInsPss10Topic7;

  /// Our own plain-language description of what a licensed question is about (not the licensed wording)
  ///
  /// In en, this message translates to:
  /// **'Feeling on top of things'**
  String get assessInsPss10Topic8;

  /// Our own plain-language description of what a licensed question is about (not the licensed wording)
  ///
  /// In en, this message translates to:
  /// **'Being angered by things outside your control'**
  String get assessInsPss10Topic9;

  /// Our own plain-language description of what a licensed question is about (not the licensed wording)
  ///
  /// In en, this message translates to:
  /// **'Difficulties piling up too high'**
  String get assessInsPss10Topic10;

  /// Name of a check, never a disorder name
  ///
  /// In en, this message translates to:
  /// **'Sleep check'**
  String get assessInsIsiTitle;

  /// No description provided for @assessInsIsiSummary.
  ///
  /// In en, this message translates to:
  /// **'Looks at falling asleep, staying asleep, waking early and how sleep affects your days. It gives you a range and suggestions for better nights.'**
  String get assessInsIsiSummary;

  /// Plain words used inside result sentences, e.g. 'Some answers suggest {concern} has been getting in the way'
  ///
  /// In en, this message translates to:
  /// **'sleep difficulties'**
  String get assessInsIsiConcern;

  /// "Why am I being asked this?" explanation for the check
  ///
  /// In en, this message translates to:
  /// **'These questions are part of a widely used sleep screening. They show how much sleep has been affecting your days.'**
  String get assessInsIsiWhy;

  /// Our own plain-language description of what a licensed question is about (not the licensed wording)
  ///
  /// In en, this message translates to:
  /// **'Difficulty falling asleep'**
  String get assessInsIsiTopic1;

  /// Our own plain-language description of what a licensed question is about (not the licensed wording)
  ///
  /// In en, this message translates to:
  /// **'Difficulty staying asleep'**
  String get assessInsIsiTopic2;

  /// Our own plain-language description of what a licensed question is about (not the licensed wording)
  ///
  /// In en, this message translates to:
  /// **'Waking up too early'**
  String get assessInsIsiTopic3;

  /// Our own plain-language description of what a licensed question is about (not the licensed wording)
  ///
  /// In en, this message translates to:
  /// **'Satisfaction with your current sleep'**
  String get assessInsIsiTopic4;

  /// Our own plain-language description of what a licensed question is about (not the licensed wording)
  ///
  /// In en, this message translates to:
  /// **'How noticeable sleep problems are to others'**
  String get assessInsIsiTopic5;

  /// Our own plain-language description of what a licensed question is about (not the licensed wording)
  ///
  /// In en, this message translates to:
  /// **'Worry or distress about your sleep'**
  String get assessInsIsiTopic6;

  /// Our own plain-language description of what a licensed question is about (not the licensed wording)
  ///
  /// In en, this message translates to:
  /// **'How sleep affects your day-to-day functioning'**
  String get assessInsIsiTopic7;

  /// Name of a check, never a disorder name
  ///
  /// In en, this message translates to:
  /// **'Resilience check'**
  String get assessInsBrsTitle;

  /// Eyebrow above every question of a check
  ///
  /// In en, this message translates to:
  /// **'Thinking about yourself in general'**
  String get assessStemInGeneral;

  /// No description provided for @assessInsBrsSummary.
  ///
  /// In en, this message translates to:
  /// **'Looks at how you tend to bounce back after hard times. It describes a strength you can build, not a weakness.'**
  String get assessInsBrsSummary;

  /// Plain words used inside result sentences, e.g. 'Some answers suggest {concern} has been getting in the way'
  ///
  /// In en, this message translates to:
  /// **'bouncing back from hard times'**
  String get assessInsBrsConcern;

  /// "Why am I being asked this?" explanation for the check
  ///
  /// In en, this message translates to:
  /// **'Knowing how you usually recover from setbacks helps us suggest practices that build on what already works.'**
  String get assessInsBrsWhy;

  /// Our own plain-language description of what a licensed question is about (not the licensed wording)
  ///
  /// In en, this message translates to:
  /// **'Bouncing back quickly after hard times'**
  String get assessInsBrsTopic1;

  /// Our own plain-language description of what a licensed question is about (not the licensed wording)
  ///
  /// In en, this message translates to:
  /// **'Having a hard time getting through stressful events'**
  String get assessInsBrsTopic2;

  /// Our own plain-language description of what a licensed question is about (not the licensed wording)
  ///
  /// In en, this message translates to:
  /// **'Recovering from a stressful event'**
  String get assessInsBrsTopic3;

  /// Our own plain-language description of what a licensed question is about (not the licensed wording)
  ///
  /// In en, this message translates to:
  /// **'Finding it hard to snap back when something bad happens'**
  String get assessInsBrsTopic4;

  /// Our own plain-language description of what a licensed question is about (not the licensed wording)
  ///
  /// In en, this message translates to:
  /// **'Coming through difficult times'**
  String get assessInsBrsTopic5;

  /// Our own plain-language description of what a licensed question is about (not the licensed wording)
  ///
  /// In en, this message translates to:
  /// **'Taking a long time to get over setbacks'**
  String get assessInsBrsTopic6;

  /// Name of a check, never a disorder name
  ///
  /// In en, this message translates to:
  /// **'Loneliness check'**
  String get assessInsUcla3Title;

  /// VALIDATED TRANSLATION ONLY: stem wording of a licensed instrument (UCLA-3)
  ///
  /// In en, this message translates to:
  /// **'How often do you feel'**
  String get assessStemHowOftenFeel;

  /// No description provided for @assessInsUcla3Summary.
  ///
  /// In en, this message translates to:
  /// **'Three short questions about feeling connected to others. Loneliness is common and it can change.'**
  String get assessInsUcla3Summary;

  /// Plain words used inside result sentences, e.g. 'Some answers suggest {concern} has been getting in the way'
  ///
  /// In en, this message translates to:
  /// **'feeling disconnected'**
  String get assessInsUcla3Concern;

  /// "Why am I being asked this?" explanation for the check
  ///
  /// In en, this message translates to:
  /// **'Feeling disconnected affects sleep, mood and stress. Three questions are enough to see whether it is worth attention.'**
  String get assessInsUcla3Why;

  /// Our own plain-language description of what a licensed question is about (not the licensed wording)
  ///
  /// In en, this message translates to:
  /// **'Lacking companionship'**
  String get assessInsUcla3Topic1;

  /// Our own plain-language description of what a licensed question is about (not the licensed wording)
  ///
  /// In en, this message translates to:
  /// **'Feeling left out'**
  String get assessInsUcla3Topic2;

  /// Our own plain-language description of what a licensed question is about (not the licensed wording)
  ///
  /// In en, this message translates to:
  /// **'Feeling isolated from others'**
  String get assessInsUcla3Topic3;

  /// Name of a check, never a disorder name
  ///
  /// In en, this message translates to:
  /// **'Wellbeing index'**
  String get assessInsWho5Title;

  /// Label of the check in the 'By area' list
  ///
  /// In en, this message translates to:
  /// **'Wellbeing index'**
  String get assessInsWho5ShortTitle;

  /// No description provided for @assessInsWho5Summary.
  ///
  /// In en, this message translates to:
  /// **'Five short questions about positive wellbeing: mood, calm, energy, rest and interest. Higher answers mean better wellbeing.'**
  String get assessInsWho5Summary;

  /// Plain words used inside result sentences, e.g. 'Some answers suggest {concern} has been getting in the way'
  ///
  /// In en, this message translates to:
  /// **'low wellbeing'**
  String get assessInsWho5Concern;

  /// "Why am I being asked this?" explanation for the check
  ///
  /// In en, this message translates to:
  /// **'This is a brief, widely used measure of positive wellbeing.'**
  String get assessInsWho5Why;

  /// Our own plain-language description of what a licensed question is about (not the licensed wording)
  ///
  /// In en, this message translates to:
  /// **'Feeling cheerful and in good spirits'**
  String get assessInsWho5Topic1;

  /// Our own plain-language description of what a licensed question is about (not the licensed wording)
  ///
  /// In en, this message translates to:
  /// **'Feeling calm and relaxed'**
  String get assessInsWho5Topic2;

  /// Our own plain-language description of what a licensed question is about (not the licensed wording)
  ///
  /// In en, this message translates to:
  /// **'Feeling active and vigorous'**
  String get assessInsWho5Topic3;

  /// Our own plain-language description of what a licensed question is about (not the licensed wording)
  ///
  /// In en, this message translates to:
  /// **'Waking up fresh and rested'**
  String get assessInsWho5Topic4;

  /// Our own plain-language description of what a licensed question is about (not the licensed wording)
  ///
  /// In en, this message translates to:
  /// **'Daily life filled with things that interest you'**
  String get assessInsWho5Topic5;

  /// Name of a check, never a disorder name
  ///
  /// In en, this message translates to:
  /// **'Attention check'**
  String get assessInsAsrsTitle;

  /// No description provided for @assessInsAsrsSummary.
  ///
  /// In en, this message translates to:
  /// **'Looks at attention and restlessness in everyday life.'**
  String get assessInsAsrsSummary;

  /// Plain words used inside result sentences, e.g. 'Some answers suggest {concern} has been getting in the way'
  ///
  /// In en, this message translates to:
  /// **'attention'**
  String get assessInsAsrsConcern;

  /// Name of a check, never a disorder name
  ///
  /// In en, this message translates to:
  /// **'Trauma-related check'**
  String get assessInsPcptsd5Title;

  /// No description provided for @assessInsPcptsd5Summary.
  ///
  /// In en, this message translates to:
  /// **'Looks at how a difficult past experience may still be affecting you.'**
  String get assessInsPcptsd5Summary;

  /// Plain words used inside result sentences, e.g. 'Some answers suggest {concern} has been getting in the way'
  ///
  /// In en, this message translates to:
  /// **'a difficult experience'**
  String get assessInsPcptsd5Concern;

  /// Name of a check, never a disorder name
  ///
  /// In en, this message translates to:
  /// **'Mood swings check'**
  String get assessInsMdqTitle;

  /// No description provided for @assessInsMdqSummary.
  ///
  /// In en, this message translates to:
  /// **'Looks at periods of unusually high energy or mood.'**
  String get assessInsMdqSummary;

  /// Plain words used inside result sentences, e.g. 'Some answers suggest {concern} has been getting in the way'
  ///
  /// In en, this message translates to:
  /// **'mood swings'**
  String get assessInsMdqConcern;

  /// Assessment area (filter chip, catalogue row)
  ///
  /// In en, this message translates to:
  /// **'Wellbeing'**
  String get assessAreaWellbeing;

  /// Assessment area (filter chip, catalogue row)
  ///
  /// In en, this message translates to:
  /// **'Mood'**
  String get assessAreaMood;

  /// Assessment area (filter chip, catalogue row)
  ///
  /// In en, this message translates to:
  /// **'Anxiety'**
  String get assessAreaAnxiety;

  /// Assessment area (filter chip, catalogue row)
  ///
  /// In en, this message translates to:
  /// **'Stress'**
  String get assessAreaStress;

  /// Assessment area (filter chip, catalogue row)
  ///
  /// In en, this message translates to:
  /// **'Sleep'**
  String get assessAreaSleep;

  /// Assessment area (filter chip, catalogue row)
  ///
  /// In en, this message translates to:
  /// **'Resilience'**
  String get assessAreaResilience;

  /// Assessment area (filter chip, catalogue row)
  ///
  /// In en, this message translates to:
  /// **'Loneliness'**
  String get assessAreaLoneliness;

  /// Assessment area: focused screenings that open after a first conversation with a professional
  ///
  /// In en, this message translates to:
  /// **'Focused'**
  String get assessAreaFocused;

  /// Area within the wellbeing check; also used inside sentences such as '{area} stands out'
  ///
  /// In en, this message translates to:
  /// **'Mood'**
  String get assessDomainMood;

  /// Area within the wellbeing check; also used inside sentences
  ///
  /// In en, this message translates to:
  /// **'Sleep'**
  String get assessDomainSleep;

  /// Area within the wellbeing check; also used inside sentences
  ///
  /// In en, this message translates to:
  /// **'Stress'**
  String get assessDomainStress;

  /// Area within the wellbeing check (feeling connected to others); also used inside sentences
  ///
  /// In en, this message translates to:
  /// **'Connection'**
  String get assessDomainConnection;

  /// Period a check asks about (badge)
  ///
  /// In en, this message translates to:
  /// **'Past two weeks'**
  String get assessTimeframeTwoWeeks;

  /// Period a check asks about (badge)
  ///
  /// In en, this message translates to:
  /// **'Past month'**
  String get assessTimeframeMonth;

  /// Period a check asks about (badge)
  ///
  /// In en, this message translates to:
  /// **'Past six months'**
  String get assessTimeframeSixMonths;

  /// Period a check asks about (badge)
  ///
  /// In en, this message translates to:
  /// **'In general'**
  String get assessTimeframeGeneral;

  /// Period a check asks about (badge): at any time in your life
  ///
  /// In en, this message translates to:
  /// **'Ever'**
  String get assessTimeframeEver;

  /// Result range label under the band
  ///
  /// In en, this message translates to:
  /// **'Typical'**
  String get assessBandTypical;

  /// Result range label under the band
  ///
  /// In en, this message translates to:
  /// **'Somewhat elevated'**
  String get assessBandSomewhatElevated;

  /// Result range label under the band
  ///
  /// In en, this message translates to:
  /// **'Elevated'**
  String get assessBandElevated;

  /// Result range inside a sentence, e.g. 'Last time, 3 May: typical.'
  ///
  /// In en, this message translates to:
  /// **'typical'**
  String get assessBandTypicalLower;

  /// Result range inside a sentence
  ///
  /// In en, this message translates to:
  /// **'somewhat elevated'**
  String get assessBandSomewhatElevatedLower;

  /// Result range inside a sentence
  ///
  /// In en, this message translates to:
  /// **'elevated'**
  String get assessBandElevatedLower;

  /// Screen-reader label of the result band
  ///
  /// In en, this message translates to:
  /// **'Your result sits in the {band} part of the range'**
  String assessBandSentence(String band);

  /// Used inside sentences: 'your answers about {when}'
  ///
  /// In en, this message translates to:
  /// **'the past two weeks'**
  String get assessWhenTwoWeeks;

  /// Used inside sentences: 'your answers about {when}'
  ///
  /// In en, this message translates to:
  /// **'the past month'**
  String get assessWhenMonth;

  /// Used inside sentences: 'your answers about {when}'
  ///
  /// In en, this message translates to:
  /// **'how things are in general'**
  String get assessWhenGeneral;

  /// No description provided for @assessNotDiagnosisNote.
  ///
  /// In en, this message translates to:
  /// **'This is a screening result, not a diagnosis. It reflects your answers about {when} and can change.'**
  String assessNotDiagnosisNote(String when);

  /// No description provided for @assessStepTalkTitle.
  ///
  /// In en, this message translates to:
  /// **'Talk it through'**
  String get assessStepTalkTitle;

  /// No description provided for @assessStepTalkDetail.
  ///
  /// In en, this message translates to:
  /// **'With your AI companion, now'**
  String get assessStepTalkDetail;

  /// No description provided for @assessStepProTitle.
  ///
  /// In en, this message translates to:
  /// **'Consider talking to a professional'**
  String get assessStepProTitle;

  /// No description provided for @assessStepProDetail.
  ///
  /// In en, this message translates to:
  /// **'See who has time this week'**
  String get assessStepProDetail;

  /// No description provided for @assessStepRemindTitle.
  ///
  /// In en, this message translates to:
  /// **'Check again in two weeks'**
  String get assessStepRemindTitle;

  /// No description provided for @assessStepRemindDetail.
  ///
  /// In en, this message translates to:
  /// **'We will remind you once, quietly'**
  String get assessStepRemindDetail;

  /// No description provided for @assessStepGentlerTitle.
  ///
  /// In en, this message translates to:
  /// **'A gentler routine this week'**
  String get assessStepGentlerTitle;

  /// No description provided for @assessStepGentlerDetail.
  ///
  /// In en, this message translates to:
  /// **'Shorter sessions, chosen for low-energy days'**
  String get assessStepGentlerDetail;

  /// No description provided for @assessStepRoutineTitle.
  ///
  /// In en, this message translates to:
  /// **'Carry on with your routine'**
  String get assessStepRoutineTitle;

  /// No description provided for @assessStepRoutineReady.
  ///
  /// In en, this message translates to:
  /// **'Your plan for today is ready'**
  String get assessStepRoutineReady;

  /// No description provided for @assessStepRoutineProgress.
  ///
  /// In en, this message translates to:
  /// **'Today: {done} of {total} done'**
  String assessStepRoutineProgress(int done, int total);

  /// No description provided for @assessIncompleteHeadline.
  ///
  /// In en, this message translates to:
  /// **'This check is not finished yet'**
  String get assessIncompleteHeadline;

  /// No description provided for @assessIncompleteBody.
  ///
  /// In en, this message translates to:
  /// **'You have answered {answered} of {total} questions. We do not show a result from partial answers, because it could be misleading.'**
  String assessIncompleteBody(int answered, int total);

  /// Heading above the actions for an unfinished check
  ///
  /// In en, this message translates to:
  /// **'Your options'**
  String get assessIncompleteNextLabel;

  /// No description provided for @assessResumeFromQuestion.
  ///
  /// In en, this message translates to:
  /// **'Resume from question {number}'**
  String assessResumeFromQuestion(int number);

  /// No description provided for @assessMinutesLeft.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{About one minute left} other{About {count} minutes left}}'**
  String assessMinutesLeft(int count);

  /// Clear saved answers and begin the check from the first question
  ///
  /// In en, this message translates to:
  /// **'Start again'**
  String get assessStartAgain;

  /// No description provided for @assessStartAgainFresh.
  ///
  /// In en, this message translates to:
  /// **'Begin from the first question'**
  String get assessStartAgainFresh;

  /// No description provided for @assessStartAgainClears.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Clears your one saved answer} other{Clears your {count} saved answers}}'**
  String assessStartAgainClears(int count);

  /// No description provided for @assessTypicalHeadline.
  ///
  /// In en, this message translates to:
  /// **'Your answers are in a typical range'**
  String get assessTypicalHeadline;

  /// No description provided for @assessTypicalBody.
  ///
  /// In en, this message translates to:
  /// **'Compared with most people who take this check, your answers do not point to a particular concern right now. If things change, you can retake it at any time.'**
  String get assessTypicalBody;

  /// Heading above next steps after a typical result
  ///
  /// In en, this message translates to:
  /// **'Keep it going'**
  String get assessNextKeepGoing;

  /// No description provided for @assessMildHeadline.
  ///
  /// In en, this message translates to:
  /// **'Your answers are in a somewhat elevated range'**
  String get assessMildHeadline;

  /// {concern} is e.g. 'low mood'; {when} is e.g. 'the past two weeks'
  ///
  /// In en, this message translates to:
  /// **'Some answers suggest {concern} has been getting in the way at times over {when}. It is worth keeping an eye on, and small changes often help. A screening cannot tell you why.'**
  String assessMildBody(String concern, String when);

  /// Heading above next steps
  ///
  /// In en, this message translates to:
  /// **'What you can do next'**
  String get assessNextWhatYouCanDo;

  /// No description provided for @assessElevatedHeadline.
  ///
  /// In en, this message translates to:
  /// **'Your answers are in an elevated range'**
  String get assessElevatedHeadline;

  /// {concern} is e.g. 'low mood'; {when} is e.g. 'the past two weeks'
  ///
  /// In en, this message translates to:
  /// **'Several answers suggest {concern} has been getting in the way over {when}. That is worth paying attention to, and it is common. A screening cannot tell you why.'**
  String assessElevatedBody(String concern, String when);

  /// No description provided for @assessReviewHeadline.
  ///
  /// In en, this message translates to:
  /// **'A professional review is recommended'**
  String get assessReviewHeadline;

  /// No description provided for @assessReviewBody.
  ///
  /// In en, this message translates to:
  /// **'Some of your answers suggest it would help to talk with a qualified professional soon. This is not a diagnosis. It is a prompt to have a proper conversation with someone trained to help.'**
  String get assessReviewBody;

  /// Heading above next steps when a professional review is recommended
  ///
  /// In en, this message translates to:
  /// **'In the meantime'**
  String get assessNextMeantime;

  /// No description provided for @assessStepBreathingResetTitle.
  ///
  /// In en, this message translates to:
  /// **'A three-minute breathing reset'**
  String get assessStepBreathingResetTitle;

  /// No description provided for @assessStepBreathingResetDetail.
  ///
  /// In en, this message translates to:
  /// **'For right now'**
  String get assessStepBreathingResetDetail;

  /// No description provided for @assessStepSleepTitle.
  ///
  /// In en, this message translates to:
  /// **'Sleep support'**
  String get assessStepSleepTitle;

  /// No description provided for @assessStepSleepDetail.
  ///
  /// In en, this message translates to:
  /// **'Wind-down audio and gentle sleep routines'**
  String get assessStepSleepDetail;

  /// No description provided for @assessStepStressTitle.
  ///
  /// In en, this message translates to:
  /// **'Breathing for stress'**
  String get assessStepStressTitle;

  /// No description provided for @assessStepStressDetail.
  ///
  /// In en, this message translates to:
  /// **'Short practices that help you switch off'**
  String get assessStepStressDetail;

  /// No description provided for @assessStepTakeMoodCheck.
  ///
  /// In en, this message translates to:
  /// **'Take the mood check'**
  String get assessStepTakeMoodCheck;

  /// No description provided for @assessStepTakeSleepCheck.
  ///
  /// In en, this message translates to:
  /// **'Take the sleep check'**
  String get assessStepTakeSleepCheck;

  /// No description provided for @assessStepTakeStressCheck.
  ///
  /// In en, this message translates to:
  /// **'Take the stress check'**
  String get assessStepTakeStressCheck;

  /// No description provided for @assessStepTakeLonelinessCheck.
  ///
  /// In en, this message translates to:
  /// **'Take the loneliness check'**
  String get assessStepTakeLonelinessCheck;

  /// {area} is a wellbeing area, e.g. 'sleep'
  ///
  /// In en, this message translates to:
  /// **'Suggested because {area} stood out'**
  String assessStepTakeCheckWhy(String area);

  /// No description provided for @assessAreasReviewBody.
  ///
  /// In en, this message translates to:
  /// **'Several areas stand out at once. A qualified professional can help you make sense of it. This is not a diagnosis. It is a prompt to have a proper conversation with someone trained to help.'**
  String get assessAreasReviewBody;

  /// No description provided for @assessAreasTypicalBody.
  ///
  /// In en, this message translates to:
  /// **'Across mood, sleep, stress and connection, your answers do not point to a particular concern right now. If things change, you can retake it at any time.'**
  String get assessAreasTypicalBody;

  /// No description provided for @assessAreasOneHeadline.
  ///
  /// In en, this message translates to:
  /// **'Most areas sit in a typical range'**
  String get assessAreasOneHeadline;

  /// No description provided for @assessAreasOneBody.
  ///
  /// In en, this message translates to:
  /// **'{area} stands out as the one worth some attention. A screening cannot tell you why, and things like this often change.'**
  String assessAreasOneBody(String area);

  /// No description provided for @assessAreasSomeHeadline.
  ///
  /// In en, this message translates to:
  /// **'A few areas could use some attention'**
  String get assessAreasSomeHeadline;

  /// {areas} is a list such as 'Sleep and Stress'
  ///
  /// In en, this message translates to:
  /// **'{areas} stand out. That is common, and small changes in one often help the others. A screening cannot tell you why.'**
  String assessAreasSomeBody(String areas);

  /// Joins the last two items of a list
  ///
  /// In en, this message translates to:
  /// **'{first} and {last}'**
  String assessListTwo(String first, String last);

  /// Separator between earlier items of a list (keep the trailing space if your language uses one)
  ///
  /// In en, this message translates to:
  /// **', '**
  String get assessListSeparator;

  /// History badge
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get assessBadgeCompleted;

  /// History badge
  ///
  /// In en, this message translates to:
  /// **'Incomplete'**
  String get assessBadgeIncomplete;

  /// History badge: a professional review is suggested
  ///
  /// In en, this message translates to:
  /// **'Review suggested'**
  String get assessBadgeReview;

  /// No description provided for @assessErrorOffline.
  ///
  /// In en, this message translates to:
  /// **'You\'re offline or the server can\'t be reached.'**
  String get assessErrorOffline;

  /// No description provided for @assessErrorNoSession.
  ///
  /// In en, this message translates to:
  /// **'This check is no longer in progress.'**
  String get assessErrorNoSession;

  /// When a check was last done
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get assessToday;

  /// When a check was last done
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get assessYesterday;

  /// No description provided for @assessDaysAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day ago} other{{count} days ago}}'**
  String assessDaysAgo(int count);

  /// No description provided for @assessWeeksAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 week ago} other{{count} weeks ago}}'**
  String assessWeeksAgo(int count);

  /// No description provided for @assessMonthsAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 month ago} other{{count} months ago}}'**
  String assessMonthsAgo(int count);

  /// No description provided for @assessQuestionsMeta.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 question} other{{count} questions}} · {minutes} min'**
  String assessQuestionsMeta(int count, int minutes);

  /// No description provided for @assessQuestionsAboutMeta.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 question} other{{count} questions}} · about {minutes} min'**
  String assessQuestionsAboutMeta(int count, int minutes);

  /// No description provided for @assessQuestionCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 question} other{{count} questions}}'**
  String assessQuestionCount(int count);

  /// Status badge of a check
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get assessStatusInProgress;

  /// Status badge of a check
  ///
  /// In en, this message translates to:
  /// **'Not started'**
  String get assessStatusNotStarted;

  /// No description provided for @assessNotDiagnosisShort.
  ///
  /// In en, this message translates to:
  /// **'A screening result, not a diagnosis.'**
  String get assessNotDiagnosisShort;

  /// No description provided for @assessOfflineTitle.
  ///
  /// In en, this message translates to:
  /// **'You are offline'**
  String get assessOfflineTitle;

  /// No description provided for @assessOfflineBody.
  ///
  /// In en, this message translates to:
  /// **'Your answers are saved on this device and sync when you are back online.'**
  String get assessOfflineBody;

  /// No description provided for @assessRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get assessRetry;

  /// No description provided for @assessAnsweredOf.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} answered'**
  String assessAnsweredOf(int done, int total);

  /// No description provided for @assessAnsweredOfSaved.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} answered · your answers are saved for 7 days'**
  String assessAnsweredOfSaved(int done, int total);

  /// Button: continue an unfinished check
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get assessResume;

  /// Screen-reader label; {check} is the check name
  ///
  /// In en, this message translates to:
  /// **'Resume {check}'**
  String assessResumeCheck(String check);

  /// No description provided for @assessSuggestedSemantic.
  ///
  /// In en, this message translates to:
  /// **'Suggested: {check}. {reason}'**
  String assessSuggestedSemantic(String check, String reason);

  /// Eyebrow (shown in capitals)
  ///
  /// In en, this message translates to:
  /// **'SUGGESTED NEXT'**
  String get assessSuggestedNext;

  /// Check name and '6 questions · 3 min'
  ///
  /// In en, this message translates to:
  /// **'{check} · {meta}'**
  String assessTitleWithMeta(String check, String meta);

  /// Screen-reader label of a catalogue row
  ///
  /// In en, this message translates to:
  /// **'{check}, {meta}, {status}'**
  String assessCatalogueRowSemantic(String check, String meta, String status);

  /// No description provided for @assessFocusedNote.
  ///
  /// In en, this message translates to:
  /// **'Attention, trauma-related and other focused screenings open after a first conversation with a professional.'**
  String get assessFocusedNote;

  /// No description provided for @assessDomainNotEnoughSemantic.
  ///
  /// In en, this message translates to:
  /// **'{area}: not enough answers to say'**
  String assessDomainNotEnoughSemantic(String area);

  /// Screen-reader label, e.g. 'Sleep: somewhat elevated'
  ///
  /// In en, this message translates to:
  /// **'{area}: {band}'**
  String assessDomainBandSemantic(String area, String band);

  /// No description provided for @assessDomainNotEnough.
  ///
  /// In en, this message translates to:
  /// **'Not enough answers'**
  String get assessDomainNotEnough;

  /// Eyebrow (shown in capitals)
  ///
  /// In en, this message translates to:
  /// **'SCREENING RESULT'**
  String get assessScreeningResultEyebrow;

  /// No description provided for @assessReviewCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Talk to a professional soon'**
  String get assessReviewCardTitle;

  /// No description provided for @assessReviewCardBody.
  ///
  /// In en, this message translates to:
  /// **'You can share this result when you book, so you do not have to explain it from the start.'**
  String get assessReviewCardBody;

  /// No description provided for @assessFindProfessional.
  ///
  /// In en, this message translates to:
  /// **'Find a professional'**
  String get assessFindProfessional;

  /// Crisis text: review by a native speaker
  ///
  /// In en, this message translates to:
  /// **'If you feel unsafe right now, contact local emergency services (112) or {crisisLine}.'**
  String assessReviewCardCrisis(String crisisLine);

  /// No description provided for @assessGetHelpNow.
  ///
  /// In en, this message translates to:
  /// **'Get help now'**
  String get assessGetHelpNow;

  /// No description provided for @assessRemindToast.
  ///
  /// In en, this message translates to:
  /// **'We will remind you once, in two weeks'**
  String get assessRemindToast;

  /// No description provided for @assessStartAgainTitle.
  ///
  /// In en, this message translates to:
  /// **'Start again?'**
  String get assessStartAgainTitle;

  /// No description provided for @assessStartAgainBody.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Your one saved answer will be cleared. This cannot be undone.} other{Your {count} saved answers will be cleared. This cannot be undone.}}'**
  String assessStartAgainBody(int count);

  /// No description provided for @assessKeepMyAnswers.
  ///
  /// In en, this message translates to:
  /// **'Keep my answers'**
  String get assessKeepMyAnswers;

  /// {name} is a professional's name
  ///
  /// In en, this message translates to:
  /// **'Shared with {name}'**
  String assessSharedWith(String name);

  /// No description provided for @assessSharedBody.
  ///
  /// In en, this message translates to:
  /// **'They see this result, its date and version. Not your raw answers.'**
  String get assessSharedBody;

  /// Button: stop sharing a result
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get assessStop;

  /// No description provided for @assessStopSharing.
  ///
  /// In en, this message translates to:
  /// **'Stop sharing'**
  String get assessStopSharing;

  /// No description provided for @assessSharingStopped.
  ///
  /// In en, this message translates to:
  /// **'Sharing stopped'**
  String get assessSharingStopped;

  /// No description provided for @assessHowWorkedOut.
  ///
  /// In en, this message translates to:
  /// **'How this is worked out'**
  String get assessHowWorkedOut;

  /// No description provided for @assessHowWorkedOutBody.
  ///
  /// In en, this message translates to:
  /// **'Each answer has a fixed value. We add them up using tested scoring rules, never AI, and place the total in one of three ranges. The same answers always give the same result.'**
  String get assessHowWorkedOutBody;

  /// Label: which check this is
  ///
  /// In en, this message translates to:
  /// **'Check'**
  String get assessHowCheck;

  /// {code} is the instrument code such as PHQ-9 (not translated)
  ///
  /// In en, this message translates to:
  /// **'{check} ({code})'**
  String assessHowCheckValue(String check, String code);

  /// No description provided for @assessHowInstrumentVersion.
  ///
  /// In en, this message translates to:
  /// **'Instrument version'**
  String get assessHowInstrumentVersion;

  /// No description provided for @assessHowScoringVersion.
  ///
  /// In en, this message translates to:
  /// **'Scoring version'**
  String get assessHowScoringVersion;

  /// No description provided for @assessHowWordingVersion.
  ///
  /// In en, this message translates to:
  /// **'Wording version'**
  String get assessHowWordingVersion;

  /// No description provided for @assessHowYourTotal.
  ///
  /// In en, this message translates to:
  /// **'Your total'**
  String get assessHowYourTotal;

  /// No description provided for @assessHowTotalValue.
  ///
  /// In en, this message translates to:
  /// **'{score} (possible {min} to {max})'**
  String assessHowTotalValue(int score, int min, int max);

  /// Label: the score in the form the questionnaire reports it (average, percentage…)
  ///
  /// In en, this message translates to:
  /// **'Your score'**
  String get assessHowYourScore;

  /// An average score with 2 decimals, e.g. '2.83 average (possible 1 to 5)'
  ///
  /// In en, this message translates to:
  /// **'{score} average (possible {min} to {max})'**
  String assessHowAverageValue(String score, String min, String max);

  /// A percentage score and the raw total it comes from
  ///
  /// In en, this message translates to:
  /// **'{percent}% (total {score} of {max})'**
  String assessHowPercentValue(String percent, int score, int max);

  /// How many screening questions reached the level that counts
  ///
  /// In en, this message translates to:
  /// **'{score} of {max} screening questions met'**
  String assessHowCountValue(int score, int max);

  /// Label: credit line of the questionnaire's rights holder
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get assessHowSource;

  /// Label: number of skipped questions
  ///
  /// In en, this message translates to:
  /// **'Skipped'**
  String get assessHowSkipped;

  /// Label: date the check was completed
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get assessHowCompleted;

  /// No description provided for @assessHowWorkedOutNote.
  ///
  /// In en, this message translates to:
  /// **'A total on its own is never used to diagnose or to decide treatment. Only a qualified professional can do that, with a proper conversation.'**
  String get assessHowWorkedOutNote;

  /// No description provided for @assessShareTitle.
  ///
  /// In en, this message translates to:
  /// **'Share or download'**
  String get assessShareTitle;

  /// No description provided for @assessShareWith.
  ///
  /// In en, this message translates to:
  /// **'Share with {name}'**
  String assessShareWith(String name);

  /// Stands in for a professional's name ("Share with your professional") when the person has not booked anyone yet; a share addressed this way reaches whoever they book.
  ///
  /// In en, this message translates to:
  /// **'your professional'**
  String get assessYourProfessional;

  /// No description provided for @assessShareBeforeConsultation.
  ///
  /// In en, this message translates to:
  /// **'Before your next consultation'**
  String get assessShareBeforeConsultation;

  /// No description provided for @assessShareAgreeSemantic.
  ///
  /// In en, this message translates to:
  /// **'I agree to share this result, its date and version with {name}'**
  String assessShareAgreeSemantic(String name);

  /// No description provided for @assessShareAgree.
  ///
  /// In en, this message translates to:
  /// **'I agree to share this result, its date and version with {name}. I can stop sharing at any time.'**
  String assessShareAgree(String name);

  /// No description provided for @assessShareResult.
  ///
  /// In en, this message translates to:
  /// **'Share result'**
  String get assessShareResult;

  /// No description provided for @assessShareAlready.
  ///
  /// In en, this message translates to:
  /// **'This result is shared with {name}.'**
  String assessShareAlready(String name);

  /// No description provided for @assessDownloadSummary.
  ///
  /// In en, this message translates to:
  /// **'Download a summary (PDF)'**
  String get assessDownloadSummary;

  /// No description provided for @assessSummarySaved.
  ///
  /// In en, this message translates to:
  /// **'Summary saved to your downloads'**
  String get assessSummarySaved;

  /// No description provided for @assessShareNote.
  ///
  /// In en, this message translates to:
  /// **'Your raw answers are never shared. A summary includes the check, date, version and range, with the screening note.'**
  String get assessShareNote;

  /// No description provided for @assessWhyTitle.
  ///
  /// In en, this message translates to:
  /// **'Why we ask this'**
  String get assessWhyTitle;

  /// No description provided for @assessWhyTopic.
  ///
  /// In en, this message translates to:
  /// **'This question is about {topic}.'**
  String assessWhyTopic(String topic);

  /// No description provided for @assessWhyPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Your answers are private to you unless you choose to share them. You can pause at any time.'**
  String get assessWhyPrivacy;

  /// No description provided for @assessGotIt.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get assessGotIt;

  /// No description provided for @assessLockedTitle.
  ///
  /// In en, this message translates to:
  /// **'This is not available to you yet'**
  String get assessLockedTitle;

  /// No description provided for @assessLockedBody.
  ///
  /// In en, this message translates to:
  /// **'Focused screenings open after a first conversation with a professional, so someone can go through the result with you.'**
  String get assessLockedBody;

  /// No description provided for @assessBackToAssessments.
  ///
  /// In en, this message translates to:
  /// **'Back to assessments'**
  String get assessBackToAssessments;

  /// No description provided for @assessNotFoundTitle.
  ///
  /// In en, this message translates to:
  /// **'We could not find this check'**
  String get assessNotFoundTitle;

  /// No description provided for @assessNotFoundBody.
  ///
  /// In en, this message translates to:
  /// **'It may have been renamed or retired. Your saved answers and results are safe.'**
  String get assessNotFoundBody;

  /// No description provided for @assessFirstResult.
  ///
  /// In en, this message translates to:
  /// **'Your first result for this check.'**
  String get assessFirstResult;

  /// No description provided for @assessLastTime.
  ///
  /// In en, this message translates to:
  /// **'Last time, {date}: {band}.'**
  String assessLastTime(String date, String band);

  /// Link to past results
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get assessHistoryLink;

  /// No description provided for @assessConsentScreening.
  ///
  /// In en, this message translates to:
  /// **'I understand this is a screening, not a diagnosis'**
  String get assessConsentScreening;

  /// Under a consent tick box that is required
  ///
  /// In en, this message translates to:
  /// **'Needed to continue'**
  String get assessConsentRequired;

  /// No description provided for @assessConsentProcess.
  ///
  /// In en, this message translates to:
  /// **'Process my answers to show my result'**
  String get assessConsentProcess;

  /// No description provided for @assessConsentShare.
  ///
  /// In en, this message translates to:
  /// **'Share this result with {name}'**
  String assessConsentShare(String name);

  /// No description provided for @assessConsentShareDetail.
  ///
  /// In en, this message translates to:
  /// **'Optional · before your next consultation'**
  String get assessConsentShareDetail;

  /// Eyebrow (shown in capitals)
  ///
  /// In en, this message translates to:
  /// **'SCREENING'**
  String get assessScreeningEyebrow;

  /// No description provided for @assessAboutMinutes.
  ///
  /// In en, this message translates to:
  /// **'About {minutes} min'**
  String assessAboutMinutes(int minutes);

  /// No description provided for @assessSkipAnyQuestion.
  ///
  /// In en, this message translates to:
  /// **'Skip any question'**
  String get assessSkipAnyQuestion;

  /// No description provided for @assessBoundaryNote.
  ///
  /// In en, this message translates to:
  /// **'A screening result is not a diagnosis. Only a qualified professional can diagnose or recommend treatment.'**
  String get assessBoundaryNote;

  /// No description provided for @assessExpectPrivate.
  ///
  /// In en, this message translates to:
  /// **'Private to you. Nobody sees your answers unless you choose to share a result.'**
  String get assessExpectPrivate;

  /// No description provided for @assessExpectPause.
  ///
  /// In en, this message translates to:
  /// **'Pause at any time. Answers are saved for 7 days, on any device.'**
  String get assessExpectPause;

  /// No description provided for @assessExpectOnScreen.
  ///
  /// In en, this message translates to:
  /// **'Your result appears on screen, never in a notification.'**
  String get assessExpectOnScreen;

  /// No description provided for @assessBeforeYouStart.
  ///
  /// In en, this message translates to:
  /// **'Before you start'**
  String get assessBeforeYouStart;

  /// No description provided for @assessConsentSemantic.
  ///
  /// In en, this message translates to:
  /// **'{title}. {detail}'**
  String assessConsentSemantic(String title, String detail);

  /// {code} is an instrument code such as PHQ-9
  ///
  /// In en, this message translates to:
  /// **'Questions come from {code}, used under licence and reviewed by our clinical team.'**
  String assessSourceLicensed(String code);

  /// No description provided for @assessSourceOwn.
  ///
  /// In en, this message translates to:
  /// **'Questions were written in plain language by the Mettafy clinical team.'**
  String get assessSourceOwn;

  /// No description provided for @assessStartCheck.
  ///
  /// In en, this message translates to:
  /// **'Start the check'**
  String get assessStartCheck;

  /// No description provided for @assessTickToContinue.
  ///
  /// In en, this message translates to:
  /// **'Tick the first two boxes to continue.'**
  String get assessTickToContinue;

  /// No description provided for @assessHistoryNote.
  ///
  /// In en, this message translates to:
  /// **'Results are compared only with your own earlier results from the same check. You can delete any of them.'**
  String get assessHistoryNote;

  /// No description provided for @assessRecordMeta.
  ///
  /// In en, this message translates to:
  /// **'{date} · {code} · version {version}'**
  String assessRecordMeta(String date, String code, String version);

  /// No description provided for @assessDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this result?'**
  String get assessDeleteTitle;

  /// {check} is the check name in lower case, e.g. 'mood check'
  ///
  /// In en, this message translates to:
  /// **'Your {check} from {date} will be removed from your history and from anything you have shared. This cannot be undone.'**
  String assessDeleteBody(String check, String date);

  /// No description provided for @assessKeepIt.
  ///
  /// In en, this message translates to:
  /// **'Keep it'**
  String get assessKeepIt;

  /// No description provided for @assessDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get assessDelete;

  /// No description provided for @assessResultDeleted.
  ///
  /// In en, this message translates to:
  /// **'Result deleted'**
  String get assessResultDeleted;

  /// Filter chip: show results from every area
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get assessFilterAll;

  /// No description provided for @assessHistoryRowSemantic.
  ///
  /// In en, this message translates to:
  /// **'{check}, {date}, {badge}. Long press to delete.'**
  String assessHistoryRowSemantic(String check, String date, String badge);

  /// No description provided for @assessDeleteRecordLabel.
  ///
  /// In en, this message translates to:
  /// **'Delete {check} from {date}'**
  String assessDeleteRecordLabel(String check, String date);

  /// No description provided for @assessNoResultsTitle.
  ///
  /// In en, this message translates to:
  /// **'No results yet'**
  String get assessNoResultsTitle;

  /// No description provided for @assessNoResultsBody.
  ///
  /// In en, this message translates to:
  /// **'After your first check, results appear here so you can see how things change over time.'**
  String get assessNoResultsBody;

  /// No description provided for @assessTakeWellbeingCheck.
  ///
  /// In en, this message translates to:
  /// **'Take the wellbeing check'**
  String get assessTakeWellbeingCheck;

  /// {check} is the check name in lower case
  ///
  /// In en, this message translates to:
  /// **'After your first {check}, your result appears here so you can see how things change over time.'**
  String assessNoResultYetBody(String check);

  /// {check} is the check name in lower case, e.g. 'mood check'
  ///
  /// In en, this message translates to:
  /// **'Take the {check}'**
  String assessTakeCheck(String check);

  /// No description provided for @assessNewerInProgress.
  ///
  /// In en, this message translates to:
  /// **'A newer check is in progress'**
  String get assessNewerInProgress;

  /// No description provided for @assessQuestionOf.
  ///
  /// In en, this message translates to:
  /// **'Question {number} of {total}'**
  String assessQuestionOf(int number, int total);

  /// Button: pause the check and maybe leave
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get assessPause;

  /// Under a question: our plain-language description of what it is about
  ///
  /// In en, this message translates to:
  /// **'About: {topic}'**
  String assessQuestionAbout(String topic);

  /// Screen-reader label of the group of answer options
  ///
  /// In en, this message translates to:
  /// **'Answer'**
  String get assessAnswerGroup;

  /// No description provided for @assessSkipQuestion.
  ///
  /// In en, this message translates to:
  /// **'Skip this question'**
  String get assessSkipQuestion;

  /// No description provided for @assessWhyAsked.
  ///
  /// In en, this message translates to:
  /// **'Why am I being asked this?'**
  String get assessWhyAsked;

  /// No description provided for @assessPreviousQuestion.
  ///
  /// In en, this message translates to:
  /// **'Previous question'**
  String get assessPreviousQuestion;

  /// No description provided for @assessPauseTitle.
  ///
  /// In en, this message translates to:
  /// **'Pause here?'**
  String get assessPauseTitle;

  /// No description provided for @assessPauseNothingSaved.
  ///
  /// In en, this message translates to:
  /// **'Nothing is saved yet. You can start whenever you like.'**
  String get assessPauseNothingSaved;

  /// No description provided for @assessPauseSaved.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Your one answer is saved for 7 days. You can pick up from question {question} on any device.} other{Your {count} answers are saved for 7 days. You can pick up from question {question} on any device.}}'**
  String assessPauseSaved(int count, int question);

  /// No description provided for @assessKeepGoing.
  ///
  /// In en, this message translates to:
  /// **'Keep going'**
  String get assessKeepGoing;

  /// Button: leave the check (nothing saved yet)
  ///
  /// In en, this message translates to:
  /// **'Leave'**
  String get assessLeave;

  /// No description provided for @assessSaveAndExit.
  ///
  /// In en, this message translates to:
  /// **'Save and exit'**
  String get assessSaveAndExit;

  /// No description provided for @assessDiscardAnswers.
  ///
  /// In en, this message translates to:
  /// **'Discard my answers'**
  String get assessDiscardAnswers;

  /// No description provided for @assessExpiredTitle.
  ///
  /// In en, this message translates to:
  /// **'Signed out to keep things private'**
  String get assessExpiredTitle;

  /// No description provided for @assessExpiredBody.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{You were away for a while. Your one answer is saved, and you will come straight back to question {question}.} other{You were away for a while. Your {count} answers are saved, and you will come straight back to question {question}.}}'**
  String assessExpiredBody(int count, int question);

  /// No description provided for @assessLogInAgain.
  ///
  /// In en, this message translates to:
  /// **'Log in again'**
  String get assessLogInAgain;

  /// No description provided for @assessNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get assessNotNow;

  /// Crisis/safety text: must be reviewed by a native speaker with mental-health experience
  ///
  /// In en, this message translates to:
  /// **'Thank you for telling us'**
  String get assessSafetyTitle;

  /// Crisis/safety text: must be reviewed by a native speaker with mental-health experience
  ///
  /// In en, this message translates to:
  /// **'One of your answers says you have had thoughts of not being here, or of hurting yourself. That is a lot to carry, and you do not have to carry it alone. Talking to someone can help, right now.'**
  String get assessSafetyBody;

  /// Crisis/safety text: must be reviewed by a native speaker with mental-health experience
  ///
  /// In en, this message translates to:
  /// **'Talk to someone now'**
  String get assessSafetyTalkNow;

  /// Crisis/safety text: must be reviewed by a native speaker with mental-health experience
  ///
  /// In en, this message translates to:
  /// **'Free and confidential · {crisisLine}'**
  String assessSafetyTalkNowDetail(String crisisLine);

  /// Crisis/safety text: must be reviewed by a native speaker with mental-health experience
  ///
  /// In en, this message translates to:
  /// **'Book a professional'**
  String get assessSafetyBookPro;

  /// Crisis/safety text: must be reviewed by a native speaker with mental-health experience
  ///
  /// In en, this message translates to:
  /// **'If you are in immediate danger, contact local emergency services (112).'**
  String get assessSafetyDanger;

  /// Crisis/safety text: must be reviewed by a native speaker with mental-health experience
  ///
  /// In en, this message translates to:
  /// **'Your answer stays with this check so your result can suggest the right next step. It is not shared unless you choose.'**
  String get assessSafetyPrivacy;

  /// Crisis/safety text: must be reviewed by a native speaker with mental-health experience
  ///
  /// In en, this message translates to:
  /// **'Get support now'**
  String get assessSafetyGetSupport;

  /// Crisis/safety text: must be reviewed by a native speaker with mental-health experience
  ///
  /// In en, this message translates to:
  /// **'Continue the check'**
  String get assessSafetyContinue;

  /// No description provided for @assessProcessingLabel.
  ///
  /// In en, this message translates to:
  /// **'Working out your result'**
  String get assessProcessingLabel;

  /// No description provided for @assessProcessingOfflineTitle.
  ///
  /// In en, this message translates to:
  /// **'Your answers are saved'**
  String get assessProcessingOfflineTitle;

  /// No description provided for @assessProcessingTitle.
  ///
  /// In en, this message translates to:
  /// **'Looking at your answers'**
  String get assessProcessingTitle;

  /// No description provided for @assessProcessingOfflineBody.
  ///
  /// In en, this message translates to:
  /// **'You are offline. We will work out your result as soon as you are back online. It appears here and never in a notification.'**
  String get assessProcessingOfflineBody;

  /// No description provided for @assessProcessingBody.
  ///
  /// In en, this message translates to:
  /// **'A few seconds. Your result appears here and never in a notification.'**
  String get assessProcessingBody;

  /// No description provided for @assessTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get assessTryAgain;

  /// No description provided for @assessShowResult.
  ///
  /// In en, this message translates to:
  /// **'Show result'**
  String get assessShowResult;

  /// Design-review state picker (internal preview tool)
  ///
  /// In en, this message translates to:
  /// **'Preview assessment states'**
  String get assessPreviewTitle;

  /// Design-review state picker (internal preview tool)
  ///
  /// In en, this message translates to:
  /// **'Result · typical range'**
  String get assessPreviewTypical;

  /// Design-review state picker (internal preview tool)
  ///
  /// In en, this message translates to:
  /// **'Result · somewhat elevated'**
  String get assessPreviewMild;

  /// Design-review state picker (internal preview tool)
  ///
  /// In en, this message translates to:
  /// **'Result · elevated'**
  String get assessPreviewElevated;

  /// Design-review state picker (internal preview tool)
  ///
  /// In en, this message translates to:
  /// **'Result · incomplete'**
  String get assessPreviewIncomplete;

  /// Design-review state picker (internal preview tool)
  ///
  /// In en, this message translates to:
  /// **'Result · professional review'**
  String get assessPreviewReview;

  /// Design-review state picker (internal preview tool)
  ///
  /// In en, this message translates to:
  /// **'Question · safety response'**
  String get assessPreviewSafety;

  /// Design-review state picker (internal preview tool)
  ///
  /// In en, this message translates to:
  /// **'Supportive interstitial'**
  String get assessPreviewSafetyDetail;

  /// Design-review state picker (internal preview tool)
  ///
  /// In en, this message translates to:
  /// **'Question · session expired'**
  String get assessPreviewExpired;

  /// Design-review state picker (internal preview tool)
  ///
  /// In en, this message translates to:
  /// **'Processing'**
  String get assessPreviewProcessing;

  /// Design-review state picker (internal preview tool)
  ///
  /// In en, this message translates to:
  /// **'Focused screening · locked'**
  String get assessPreviewLocked;

  /// Design-review state picker (internal preview tool)
  ///
  /// In en, this message translates to:
  /// **'Permission denied'**
  String get assessPreviewLockedDetail;

  /// No description provided for @assessCentreIntro.
  ///
  /// In en, this message translates to:
  /// **'Short screenings that show where you are today. They are never a diagnosis.'**
  String get assessCentreIntro;

  /// Section eyebrow (shown in capitals): checks listed by area
  ///
  /// In en, this message translates to:
  /// **'BY AREA'**
  String get assessByArea;

  /// Title of the assessment centre tab
  ///
  /// In en, this message translates to:
  /// **'Assess'**
  String get assessTitle;

  /// No description provided for @assessHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Assessment history'**
  String get assessHistoryTitle;

  /// No description provided for @assessSavedToast.
  ///
  /// In en, this message translates to:
  /// **'Saved. Pick up from question {question} any time.'**
  String assessSavedToast(int question);

  /// No description provided for @assessLeaveTitle.
  ///
  /// In en, this message translates to:
  /// **'Leave without saving?'**
  String get assessLeaveTitle;

  /// No description provided for @assessLeaveBody.
  ///
  /// In en, this message translates to:
  /// **'Your answers to this check will be cleared. This cannot be undone.'**
  String get assessLeaveBody;

  /// No description provided for @assessDiscardAndLeave.
  ///
  /// In en, this message translates to:
  /// **'Discard and leave'**
  String get assessDiscardAndLeave;

  /// No description provided for @assessSignedInToast.
  ///
  /// In en, this message translates to:
  /// **'Signed in. You are back at question {question}.'**
  String assessSignedInToast(int question);

  /// No description provided for @assessSeeMyResult.
  ///
  /// In en, this message translates to:
  /// **'See my result'**
  String get assessSeeMyResult;

  /// Button: go to the next question
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get assessNext;

  /// Section header: checks listed by area
  ///
  /// In en, this message translates to:
  /// **'By area'**
  String get assessByAreaHeader;

  /// Page title / breadcrumb for the assessment centre
  ///
  /// In en, this message translates to:
  /// **'Assessments'**
  String get assessAssessments;

  /// No description provided for @assessLatestResults.
  ///
  /// In en, this message translates to:
  /// **'Latest results'**
  String get assessLatestResults;

  /// No description provided for @assessSeeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get assessSeeAll;

  /// No description provided for @assessLatestRowSemantic.
  ///
  /// In en, this message translates to:
  /// **'{check}, {date}, {badge}'**
  String assessLatestRowSemantic(String check, String date, String badge);

  /// No description provided for @assessBoundaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Screening, not diagnosis'**
  String get assessBoundaryTitle;

  /// No description provided for @assessBoundaryScoring.
  ///
  /// In en, this message translates to:
  /// **'Results are worked out by fixed, tested scoring rules, never by AI, and compared only with your own earlier results.'**
  String get assessBoundaryScoring;

  /// No description provided for @assessFocusedScreenings.
  ///
  /// In en, this message translates to:
  /// **'Focused screenings'**
  String get assessFocusedScreenings;

  /// Why a focused screening is locked: it opens after a first conversation with a professional
  ///
  /// In en, this message translates to:
  /// **'After a first conversation'**
  String get assessAfterFirstConversation;

  /// No description provided for @assessTakeItAgain.
  ///
  /// In en, this message translates to:
  /// **'Take it again'**
  String get assessTakeItAgain;

  /// No description provided for @assessHistoryVersionsNote.
  ///
  /// In en, this message translates to:
  /// **'A screening result, not a diagnosis. Versions show which approved wording and scoring were used.'**
  String get assessHistoryVersionsNote;

  /// Breadcrumb
  ///
  /// In en, this message translates to:
  /// **'Result'**
  String get assessResultCrumb;

  /// No description provided for @assessResultEyebrow.
  ///
  /// In en, this message translates to:
  /// **'Screening result · {date}'**
  String assessResultEyebrow(String date);

  /// No description provided for @assessResultFooter.
  ///
  /// In en, this message translates to:
  /// **'Mettafy supports wellbeing. It does not diagnose.'**
  String get assessResultFooter;

  /// No description provided for @assessMeansTitle.
  ///
  /// In en, this message translates to:
  /// **'What it means'**
  String get assessMeansTitle;

  /// No description provided for @assessMeans1.
  ///
  /// In en, this message translates to:
  /// **'Where your answers sit compared with most people who take this check.'**
  String get assessMeans1;

  /// {when} is e.g. 'the past two weeks'
  ///
  /// In en, this message translates to:
  /// **'How things have been over {when}.'**
  String assessMeans2(String when);

  /// No description provided for @assessMeans3.
  ///
  /// In en, this message translates to:
  /// **'A starting point for choosing what might help.'**
  String get assessMeans3;

  /// No description provided for @assessNotMeansTitle.
  ///
  /// In en, this message translates to:
  /// **'What it does not mean'**
  String get assessNotMeansTitle;

  /// No description provided for @assessNotMeans1.
  ///
  /// In en, this message translates to:
  /// **'It is not a diagnosis. Only a qualified professional can diagnose.'**
  String get assessNotMeans1;

  /// No description provided for @assessNotMeans2.
  ///
  /// In en, this message translates to:
  /// **'It cannot tell you why you feel this way.'**
  String get assessNotMeans2;

  /// No description provided for @assessNotMeans3.
  ///
  /// In en, this message translates to:
  /// **'It is not fixed. Results often change, and you can retake it.'**
  String get assessNotMeans3;

  /// No description provided for @assessShareCardBody.
  ///
  /// In en, this message translates to:
  /// **'So you do not have to explain it from the start. Only with your consent, and you can stop at any time.'**
  String get assessShareCardBody;

  /// Change since the person's previous result of the same check. {date} is a short date
  ///
  /// In en, this message translates to:
  /// **'Better than on {date}: a change big enough to matter.'**
  String assessChangeBetter(String date);

  /// Change since the previous result: things are harder. Calm, non-alarming tone
  ///
  /// In en, this message translates to:
  /// **'Harder than on {date}: a change big enough to matter.'**
  String assessChangeWorse(String date);

  /// No meaningful change since the previous result
  ///
  /// In en, this message translates to:
  /// **'About the same as on {date}. Small ups and downs are normal.'**
  String assessChangeSame(String date);

  /// Suggested date to take the same check again
  ///
  /// In en, this message translates to:
  /// **'A good time to check again: {date}.'**
  String assessRecheckOn(String date);

  /// Why the wellbeing check is suggested to someone with no results yet
  ///
  /// In en, this message translates to:
  /// **'Suggested because it is the quickest way to see where to start.'**
  String get assessSuggestStart;

  /// {area} is an area name in lower case, e.g. 'sleep'
  ///
  /// In en, this message translates to:
  /// **'Suggested because {area} stood out in your wellbeing check on {date}.'**
  String assessSuggestAreaStoodOut(String area, String date);

  /// Why taking a check again is suggested
  ///
  /// In en, this message translates to:
  /// **'Suggested because it is time to see how things have moved since your check on {date}.'**
  String assessSuggestRecheck(String date);

  /// Our own plain-language topic of the PHQ-9/GAD-7 closing question (not the licensed wording)
  ///
  /// In en, this message translates to:
  /// **'How difficult these problems have made work, home life or getting along with others'**
  String get assessInsDailyLifeTopic;

  /// Label: the answer to the daily-life question
  ///
  /// In en, this message translates to:
  /// **'Effect on daily life'**
  String get assessHowDailyLife;

  /// Title of a small line chart of the person's results for one check
  ///
  /// In en, this message translates to:
  /// **'Your results over time'**
  String get assessTrendTitle;

  /// Chart note for checks where a higher score means better wellbeing
  ///
  /// In en, this message translates to:
  /// **'Higher is better.'**
  String get assessTrendHigherBetter;

  /// Chart note for checks where a higher score means more difficulty
  ///
  /// In en, this message translates to:
  /// **'Higher means things have been harder.'**
  String get assessTrendHigherHarder;

  /// Screen-reader summary of the chart
  ///
  /// In en, this message translates to:
  /// **'{count} results from {from} to {to}. Latest: {value}.'**
  String assessTrendSemantic(int count, String from, String to, String value);

  /// VALIDATED TRANSLATION ONLY: wording of a licensed instrument's response scale
  ///
  /// In en, this message translates to:
  /// **'Not difficult at all'**
  String get assessScaleDifficultyNotAtAll;

  /// VALIDATED TRANSLATION ONLY: wording of a licensed instrument's response scale
  ///
  /// In en, this message translates to:
  /// **'Somewhat difficult'**
  String get assessScaleDifficultySomewhat;

  /// VALIDATED TRANSLATION ONLY: wording of a licensed instrument's response scale
  ///
  /// In en, this message translates to:
  /// **'Very difficult'**
  String get assessScaleDifficultyVery;

  /// VALIDATED TRANSLATION ONLY: wording of a licensed instrument's response scale
  ///
  /// In en, this message translates to:
  /// **'Extremely difficult'**
  String get assessScaleDifficultyExtremely;

  /// Shown in the native apps, where card/UPI checkout is not available yet.
  ///
  /// In en, this message translates to:
  /// **'Pay on the web for now.'**
  String get billPayOnWeb;

  /// Razorpay is the payment provider's name. Do not translate it.
  ///
  /// In en, this message translates to:
  /// **'Razorpay\'s checkout couldn\'t load. Check your connection and try again.'**
  String get billCheckoutLoadFailed;

  /// No description provided for @billCrisisAlwaysFree.
  ///
  /// In en, this message translates to:
  /// **'Crisis help is always free.'**
  String get billCrisisAlwaysFree;

  /// Shown instead of a small count, for privacy (admin figures).
  ///
  /// In en, this message translates to:
  /// **'fewer than 20'**
  String get billFewerThan20;

  /// No description provided for @billDemoPaymentLabel.
  ///
  /// In en, this message translates to:
  /// **'Demo payment — no money moves'**
  String get billDemoPaymentLabel;

  /// No description provided for @billDemoBody.
  ///
  /// In en, this message translates to:
  /// **'Payments are in demo mode, so nothing is charged. Choose how this payment of {amount} should end.'**
  String billDemoBody(String amount);

  /// No description provided for @billDemoBodyFor.
  ///
  /// In en, this message translates to:
  /// **'Payments are in demo mode, so nothing is charged. Choose how this payment of {amount} for {description} should end.'**
  String billDemoBodyFor(String amount, String description);

  /// No description provided for @billDemoSucceeds.
  ///
  /// In en, this message translates to:
  /// **'Payment succeeds'**
  String get billDemoSucceeds;

  /// No description provided for @billDemoPending.
  ///
  /// In en, this message translates to:
  /// **'Payment is still being confirmed'**
  String get billDemoPending;

  /// No description provided for @billDemoFails.
  ///
  /// In en, this message translates to:
  /// **'Payment fails'**
  String get billDemoFails;

  /// No description provided for @billWelcomePro.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Mettafy Pro. Thank you.'**
  String get billWelcomePro;

  /// No description provided for @billPendingTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment is being confirmed'**
  String get billPendingTitle;

  /// No description provided for @billPendingBody.
  ///
  /// In en, this message translates to:
  /// **'This can take up to a minute. Your plan starts as soon as the payment is confirmed. If money left your account and nothing changes within an hour, it is returned automatically.'**
  String get billPendingBody;

  /// Button: dismiss the pending-payment dialog for now.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get billLater;

  /// Button: ask the payment provider again whether the payment went through.
  ///
  /// In en, this message translates to:
  /// **'Check again'**
  String get billCheckAgain;

  /// No description provided for @billPaymentFailed.
  ///
  /// In en, this message translates to:
  /// **'The payment did not go through. You have not been charged.'**
  String get billPaymentFailed;

  /// Badge for Mettafy Pro members. Plan name; usually kept as is.
  ///
  /// In en, this message translates to:
  /// **'Pro'**
  String get billProBadge;

  /// No description provided for @billUpgradeTitle.
  ///
  /// In en, this message translates to:
  /// **'Long-term insights come with Mettafy Pro'**
  String get billUpgradeTitle;

  /// No description provided for @billUpgradeBody.
  ///
  /// In en, this message translates to:
  /// **'The 3-month view and quarterly report come with Mettafy Pro. Week and month stay free.'**
  String get billUpgradeBody;

  /// No description provided for @billUpgradeBack.
  ///
  /// In en, this message translates to:
  /// **'Show the last month'**
  String get billUpgradeBack;

  /// No description provided for @billSeeMettafyPro.
  ///
  /// In en, this message translates to:
  /// **'See Mettafy Pro'**
  String get billSeeMettafyPro;

  /// No description provided for @billSaveWithPro.
  ///
  /// In en, this message translates to:
  /// **'Save {amount} with Pro'**
  String billSaveWithPro(String amount);

  /// No description provided for @billPlanCardPro.
  ///
  /// In en, this message translates to:
  /// **'{pct}% off every consultation'**
  String billPlanCardPro(int pct);

  /// No description provided for @billPlanCardProUntil.
  ///
  /// In en, this message translates to:
  /// **'{pct}% off every consultation · Paid until {date}'**
  String billPlanCardProUntil(int pct, String date);

  /// No description provided for @billGetMettafyPro.
  ///
  /// In en, this message translates to:
  /// **'Get Mettafy Pro'**
  String get billGetMettafyPro;

  /// No description provided for @billPlanCardFree.
  ///
  /// In en, this message translates to:
  /// **'{pct}% off consultations and 3-month insights'**
  String billPlanCardFree(int pct);

  /// No description provided for @billPlanCardFreeFrom.
  ///
  /// In en, this message translates to:
  /// **'{pct}% off consultations and 3-month insights · from {price}/month'**
  String billPlanCardFreeFrom(int pct, String price);

  /// No description provided for @billConsultNote.
  ///
  /// In en, this message translates to:
  /// **'Pro members save {pct}% on every consultation.'**
  String billConsultNote(int pct);

  /// Link to the Mettafy Pro subscription page.
  ///
  /// In en, this message translates to:
  /// **'See Pro'**
  String get billSeePro;

  /// No description provided for @billSavingsNote.
  ///
  /// In en, this message translates to:
  /// **'With Pro you’d have saved {amount} on your consultations this year.'**
  String billSavingsNote(String amount);

  /// No description provided for @billOfferOptedOut.
  ///
  /// In en, this message translates to:
  /// **'We won’t show offers again. Pro is always in Settings → Subscription.'**
  String get billOfferOptedOut;

  /// No description provided for @billOfferTitle.
  ///
  /// In en, this message translates to:
  /// **'Save {pct}% on every consultation'**
  String billOfferTitle(int pct);

  /// No description provided for @billOfferBody.
  ///
  /// In en, this message translates to:
  /// **'Mettafy Pro takes {pct}% off every booking and unlocks 3-month insights. Your professional still earns their full fee.'**
  String billOfferBody(int pct);

  /// Plan option: billed every month.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get billMonthly;

  /// Plan option: billed once a year.
  ///
  /// In en, this message translates to:
  /// **'Annual'**
  String get billAnnual;

  /// No description provided for @billPriceMonth.
  ///
  /// In en, this message translates to:
  /// **'{price} a month'**
  String billPriceMonth(String price);

  /// No description provided for @billPriceYear.
  ///
  /// In en, this message translates to:
  /// **'{price} a year'**
  String billPriceYear(String price);

  /// No description provided for @billPriceYearMonthly.
  ///
  /// In en, this message translates to:
  /// **'{price} a year · {monthly}/month'**
  String billPriceYearMonthly(String price, String monthly);

  /// No description provided for @billSavePercent.
  ///
  /// In en, this message translates to:
  /// **'Save {pct}%'**
  String billSavePercent(int pct);

  /// No description provided for @billGetPro.
  ///
  /// In en, this message translates to:
  /// **'Get Pro'**
  String get billGetPro;

  /// No description provided for @billNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get billNotNow;

  /// No description provided for @billDontShowOffers.
  ///
  /// In en, this message translates to:
  /// **'Don’t show offers'**
  String get billDontShowOffers;

  /// No description provided for @billCrisisFreeAnyPlan.
  ///
  /// In en, this message translates to:
  /// **'Crisis help is always free, on any plan.'**
  String get billCrisisFreeAnyPlan;

  /// No description provided for @billWhatProAdds.
  ///
  /// In en, this message translates to:
  /// **'What Pro adds'**
  String get billWhatProAdds;

  /// No description provided for @billWhatProAddsSub.
  ///
  /// In en, this message translates to:
  /// **'Everything on the free plan stays free. Pro adds deeper tools for the weeks you want to do more.'**
  String get billWhatProAddsSub;

  /// No description provided for @billBenefitAssessTitle.
  ///
  /// In en, this message translates to:
  /// **'In-depth assessments'**
  String get billBenefitAssessTitle;

  /// No description provided for @billBenefitAssessBody.
  ///
  /// In en, this message translates to:
  /// **'The in-depth version of each guided check and the full picture, which adds short games and an optional speaking or video step, with a longer report you can compare over time.'**
  String get billBenefitAssessBody;

  /// No description provided for @billBenefitProgrammesTitle.
  ///
  /// In en, this message translates to:
  /// **'Guided programmes'**
  String get billBenefitProgrammesTitle;

  /// No description provided for @billBenefitProgrammesBody.
  ///
  /// In en, this message translates to:
  /// **'Day-by-day programmes for sleep, a calmer mind and stress, a few minutes a day. Day 1 of each is free to try.'**
  String get billBenefitProgrammesBody;

  /// No description provided for @billBenefitLibraryTitle.
  ///
  /// In en, this message translates to:
  /// **'The full practice library'**
  String get billBenefitLibraryTitle;

  /// No description provided for @billBenefitLibraryBody.
  ///
  /// In en, this message translates to:
  /// **'Longer yoga flows, sleep stories and deeper meditations. Breathing, grounding and the shorter sessions stay free.'**
  String get billBenefitLibraryBody;

  /// No description provided for @billBenefitConsultTitle.
  ///
  /// In en, this message translates to:
  /// **'{pct}% off consultations'**
  String billBenefitConsultTitle(int pct);

  /// No description provided for @billBenefitConsultBody.
  ///
  /// In en, this message translates to:
  /// **'On every session with a professional. Mettafy pays the difference from its own fee, so your professional still earns their full listed fee.'**
  String get billBenefitConsultBody;

  /// No description provided for @billBenefitInsightsTitle.
  ///
  /// In en, this message translates to:
  /// **'Long-term insights'**
  String get billBenefitInsightsTitle;

  /// No description provided for @billBenefitInsightsBody.
  ///
  /// In en, this message translates to:
  /// **'The 3-month view and quarterly report, so you can see what has changed over a season, not just a week.'**
  String get billBenefitInsightsBody;

  /// No description provided for @billSheetAssessTitle.
  ///
  /// In en, this message translates to:
  /// **'The in-depth version is part of Mettafy Pro'**
  String get billSheetAssessTitle;

  /// No description provided for @billSheetAssessBody.
  ///
  /// In en, this message translates to:
  /// **'It adds more steps, such as short games, and a fuller report. The standard version stays free, and so do the mood and worry checks.'**
  String get billSheetAssessBody;

  /// No description provided for @billSheetProgrammeTitle.
  ///
  /// In en, this message translates to:
  /// **'The rest of this programme comes with Mettafy Pro'**
  String get billSheetProgrammeTitle;

  /// No description provided for @billSheetProgrammeBody.
  ///
  /// In en, this message translates to:
  /// **'Day 1 is free so you can see whether it suits you. With Pro you carry on from where you are, at your own pace, and nothing you\'ve done is lost.'**
  String get billSheetProgrammeBody;

  /// No description provided for @billSheetLibraryTitle.
  ///
  /// In en, this message translates to:
  /// **'This session is part of Mettafy Pro'**
  String get billSheetLibraryTitle;

  /// No description provided for @billSheetLibraryBody.
  ///
  /// In en, this message translates to:
  /// **'Pro opens the longer yoga flows, sleep stories and deeper meditations. Breathing, grounding and the shorter sessions stay free.'**
  String get billSheetLibraryBody;

  /// No description provided for @billSheetAlsoInPro.
  ///
  /// In en, this message translates to:
  /// **'Also in Pro'**
  String get billSheetAlsoInPro;

  /// No description provided for @billSheetFromPrice.
  ///
  /// In en, this message translates to:
  /// **'From {perMonth} a month on the yearly plan, or {monthly} month to month. Prepaid, no auto-renew.'**
  String billSheetFromPrice(String perMonth, String monthly);

  /// No description provided for @billSeeProPlans.
  ///
  /// In en, this message translates to:
  /// **'See Pro plans'**
  String get billSeeProPlans;

  /// No description provided for @billAlwaysFreeNote.
  ///
  /// In en, this message translates to:
  /// **'Crisis help, check-ins, breathing and grounding are always free.'**
  String get billAlwaysFreeNote;

  /// No description provided for @billLockedDay.
  ///
  /// In en, this message translates to:
  /// **'Comes with Pro'**
  String get billLockedDay;

  /// No description provided for @billProgrammeFreePreview.
  ///
  /// In en, this message translates to:
  /// **'Day 1 is free. The rest of the programme comes with Mettafy Pro.'**
  String get billProgrammeFreePreview;

  /// No description provided for @billContinueWithPro.
  ///
  /// In en, this message translates to:
  /// **'Continue with Pro'**
  String get billContinueWithPro;

  /// No description provided for @billUnlockWithPro.
  ///
  /// In en, this message translates to:
  /// **'Open with Pro'**
  String get billUnlockWithPro;

  /// No description provided for @billInDepthPro.
  ///
  /// In en, this message translates to:
  /// **'In depth is part of Pro'**
  String get billInDepthPro;

  /// Guided voice check-in question, spoken aloud by the person.
  ///
  /// In en, this message translates to:
  /// **'How has today been for you?'**
  String get capQuestionToday;

  /// Guided voice check-in question.
  ///
  /// In en, this message translates to:
  /// **'What is one thing you are looking forward to?'**
  String get capQuestionLookingForward;

  /// Default title of a saved check-in.
  ///
  /// In en, this message translates to:
  /// **'Voice check-in'**
  String get capVoiceCheckInTitle;

  /// Dialog title.
  ///
  /// In en, this message translates to:
  /// **'Record video as well?'**
  String get capVideoConfirmTitle;

  /// Consent dialog body; privacy wording, keep meaning exact.
  ///
  /// In en, this message translates to:
  /// **'Video is used for this session only and never analysed for emotion. It is deleted once processed unless you chose to keep recordings. You can turn the camera off at any point.'**
  String get capVideoConfirmBody;

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Turn on video'**
  String get capVideoConfirmTurnOn;

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get capNotNow;

  /// Card title.
  ///
  /// In en, this message translates to:
  /// **'Microphone'**
  String get capMicrophone;

  /// Instruction for the microphone test.
  ///
  /// In en, this message translates to:
  /// **'Say a few words'**
  String get capMicrophoneHint;

  /// Status badge: microphone works.
  ///
  /// In en, this message translates to:
  /// **'We can hear you'**
  String get capMicGood;

  /// Status badge: microphone level too low.
  ///
  /// In en, this message translates to:
  /// **'Too quiet'**
  String get capMicCheck;

  /// Card title.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get capCamera;

  /// Card subtitle.
  ///
  /// In en, this message translates to:
  /// **'Optional for this check-in'**
  String get capCameraHint;

  /// Status badge: camera works.
  ///
  /// In en, this message translates to:
  /// **'Working'**
  String get capCameraGood;

  /// Status badge: no camera found.
  ///
  /// In en, this message translates to:
  /// **'Not found'**
  String get capCameraCheck;

  /// Section heading.
  ///
  /// In en, this message translates to:
  /// **'Quality checks'**
  String get capQualityChecks;

  /// Button: re-run the device check.
  ///
  /// In en, this message translates to:
  /// **'Check again'**
  String get capCheckAgain;

  /// Note under the quality checks.
  ///
  /// In en, this message translates to:
  /// **'A quiet room and steady light help. Nothing is recorded during this check, and none of these will stop you carrying on.'**
  String get capQualityNote;

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Start with voice'**
  String get capStartWithVoice;

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Use video as well'**
  String get capUseVideo;

  /// Step name in the step title.
  ///
  /// In en, this message translates to:
  /// **'Device check'**
  String get capStepDeviceCheck;

  /// Page heading.
  ///
  /// In en, this message translates to:
  /// **'Let’s check your microphone and camera'**
  String get capDeviceCheckTitle;

  /// Dialog title.
  ///
  /// In en, this message translates to:
  /// **'Stop and discard?'**
  String get capDiscardTitle;

  /// Dialog body.
  ///
  /// In en, this message translates to:
  /// **'Nothing from this check-in is kept. You can try again whenever you like, or use a questionnaire.'**
  String get capDiscardBody;

  /// Button / control label.
  ///
  /// In en, this message translates to:
  /// **'Stop and discard'**
  String get capDiscardConfirm;

  /// Button: continue recording.
  ///
  /// In en, this message translates to:
  /// **'Keep recording'**
  String get capKeepRecording;

  /// Toast.
  ///
  /// In en, this message translates to:
  /// **'Recording discarded'**
  String get capRecordingDiscarded;

  /// Hint during recording.
  ///
  /// In en, this message translates to:
  /// **'It is a little noisy. Carry on, or move somewhere quieter.'**
  String get capNoiseHint;

  /// Hint during video recording.
  ///
  /// In en, this message translates to:
  /// **'Move a little to the centre so your face is inside the outline.'**
  String get capFramingHint;

  /// Control label.
  ///
  /// In en, this message translates to:
  /// **'Turn camera off and continue with voice'**
  String get capCameraOff;

  /// Control label: restart the current answer.
  ///
  /// In en, this message translates to:
  /// **'Start again'**
  String get capStartAgain;

  /// Control label.
  ///
  /// In en, this message translates to:
  /// **'Finish recording'**
  String get capFinishRecording;

  /// Control label.
  ///
  /// In en, this message translates to:
  /// **'Finish this question'**
  String get capFinishQuestion;

  /// Control label.
  ///
  /// In en, this message translates to:
  /// **'Resume recording'**
  String get capResumeRecording;

  /// Control label.
  ///
  /// In en, this message translates to:
  /// **'Pause recording'**
  String get capPauseRecording;

  /// Shown in uppercase above the question.
  ///
  /// In en, this message translates to:
  /// **'Question {index} of {total}'**
  String capQuestionOf(int index, int total);

  /// Screen-reader label of the progress bar.
  ///
  /// In en, this message translates to:
  /// **'Recording time'**
  String get capRecordingTime;

  /// Caption on the camera preview.
  ///
  /// In en, this message translates to:
  /// **'Camera preview. Keep your face inside the outline'**
  String get capCameraPreviewCaption;

  /// Instruction under the question.
  ///
  /// In en, this message translates to:
  /// **'Talk for about a minute. There is no right answer.'**
  String get capTalkHint;

  /// Screen-reader label while the recording is processed.
  ///
  /// In en, this message translates to:
  /// **'Processing'**
  String get capProcessing;

  /// Heading while the recording is processed.
  ///
  /// In en, this message translates to:
  /// **'Listening back'**
  String get capListeningBack;

  /// Processing note.
  ///
  /// In en, this message translates to:
  /// **'About 20 seconds. You chose to keep the recording, so it stays for 7 days.'**
  String get capProcessingKeep;

  /// Processing note.
  ///
  /// In en, this message translates to:
  /// **'About 20 seconds. Your recording is deleted the moment this finishes.'**
  String get capProcessingDelete;

  /// Error title.
  ///
  /// In en, this message translates to:
  /// **'We could not save this check-in'**
  String get capSaveFailed;

  /// Note.
  ///
  /// In en, this message translates to:
  /// **'Recording is simulated in this version: no sound or video leaves your device yet.'**
  String get capSimulatedNote;

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Back to assessments'**
  String get capBackToAssessments;

  /// Badge: this feature is optional.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get capBadgeOptional;

  /// Badge: this feature is experimental.
  ///
  /// In en, this message translates to:
  /// **'Experimental'**
  String get capBadgeExperimental;

  /// Bold lead-in of an explanation card.
  ///
  /// In en, this message translates to:
  /// **'What it looks at.'**
  String get capExplainLooksAtLead;

  /// Follows "What it looks at."
  ///
  /// In en, this message translates to:
  /// **'The pace, pauses and energy of your voice, compared only with your own earlier recordings.'**
  String get capExplainLooksAtBody;

  /// Bold lead-in of an explanation card.
  ///
  /// In en, this message translates to:
  /// **'What it never does.'**
  String get capExplainNeverLead;

  /// Follows "What it never does."; keep meaning exact.
  ///
  /// In en, this message translates to:
  /// **'It does not read emotions from your face, and it never gives a probability or a diagnosis of anything.'**
  String get capExplainNeverBody;

  /// Bold lead-in of an explanation card.
  ///
  /// In en, this message translates to:
  /// **'What happens to the recording.'**
  String get capExplainRecordingLead;

  /// Follows "What happens to the recording."
  ///
  /// In en, this message translates to:
  /// **'It is deleted as soon as it has been processed, unless you choose to keep it.'**
  String get capExplainRecordingBody;

  /// Consent toggle.
  ///
  /// In en, this message translates to:
  /// **'Record my voice for this check-in'**
  String get capConsentVoice;

  /// Consent toggle note.
  ///
  /// In en, this message translates to:
  /// **'Needed to continue'**
  String get capConsentVoiceHint;

  /// Consent toggle.
  ///
  /// In en, this message translates to:
  /// **'Record video as well'**
  String get capConsentVideo;

  /// Consent toggle note.
  ///
  /// In en, this message translates to:
  /// **'Optional. Used for the session only, never analysed for emotion.'**
  String get capConsentVideoHint;

  /// Consent toggle.
  ///
  /// In en, this message translates to:
  /// **'Keep the recording afterwards'**
  String get capConsentKeep;

  /// Toggle state note.
  ///
  /// In en, this message translates to:
  /// **'On: kept for 7 days, then deleted. Delete it sooner any time.'**
  String get capConsentKeepOn;

  /// Toggle state note.
  ///
  /// In en, this message translates to:
  /// **'Off: deleted as soon as it is processed'**
  String get capConsentKeepOff;

  /// Consent toggle; name is the person's professional.
  ///
  /// In en, this message translates to:
  /// **'Share the summary with {name}'**
  String capConsentShare(String name);

  /// Consent toggle when the professional's name is unknown.
  ///
  /// In en, this message translates to:
  /// **'Share the summary with your professional'**
  String get capConsentShareGeneric;

  /// Toggle state note.
  ///
  /// In en, this message translates to:
  /// **'On: they see the summary, never the recording'**
  String get capConsentShareOn;

  /// Toggle state note.
  ///
  /// In en, this message translates to:
  /// **'Off: only you can see it'**
  String get capConsentShareOff;

  /// Error under the consent toggles; error is a server message.
  ///
  /// In en, this message translates to:
  /// **'Not saved: {error}'**
  String capNotSaved(String error);

  /// Privacy note.
  ///
  /// In en, this message translates to:
  /// **'Recordings are encrypted, never used for advertising, and never shared with a professional unless you turn that on.'**
  String get capPrivacyNote;

  /// Top bar step title, e.g. "Step 2 of 3 · Device check".
  ///
  /// In en, this message translates to:
  /// **'Step {step} of {total} · {label}'**
  String capStepTitle(int step, int total, String label);

  /// Screen-reader label of the step progress bar.
  ///
  /// In en, this message translates to:
  /// **'Step {step} of {total}'**
  String capStepOf(int step, int total);

  /// Status while a device check runs.
  ///
  /// In en, this message translates to:
  /// **'Checking…'**
  String get capChecking;

  /// Caption of the camera preview placeholder.
  ///
  /// In en, this message translates to:
  /// **'Camera preview'**
  String get capCameraPreview;

  /// Screen-reader label of a quality check row, e.g. "Light: Quiet enough".
  ///
  /// In en, this message translates to:
  /// **'{title}: {status}'**
  String capQualitySemantics(String title, String status);

  /// Quality check name.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get capLight;

  /// Quality check result.
  ///
  /// In en, this message translates to:
  /// **'Steady light on your face'**
  String get capLightGood;

  /// Quality check fix.
  ///
  /// In en, this message translates to:
  /// **'A little dim. Face a window or a lamp if you can.'**
  String get capLightFix;

  /// Quality check name.
  ///
  /// In en, this message translates to:
  /// **'Background noise'**
  String get capNoise;

  /// Quality check result.
  ///
  /// In en, this message translates to:
  /// **'Quiet enough'**
  String get capNoiseGood;

  /// Quality check fix.
  ///
  /// In en, this message translates to:
  /// **'Some noise. A quieter spot helps, but you can carry on.'**
  String get capNoiseFix;

  /// Quality check name: is the face in the camera outline.
  ///
  /// In en, this message translates to:
  /// **'Framing'**
  String get capFraming;

  /// Quality check result.
  ///
  /// In en, this message translates to:
  /// **'Face inside the outline'**
  String get capFramingGood;

  /// Quality check fix.
  ///
  /// In en, this message translates to:
  /// **'Move a little to the centre.'**
  String get capFramingFix;

  /// Badge while recording; time like 0:38.
  ///
  /// In en, this message translates to:
  /// **'Recording · {time}'**
  String capRecordingClock(String time);

  /// Badge while paused; time like 0:38.
  ///
  /// In en, this message translates to:
  /// **'Paused · {time}'**
  String capPausedClock(String time);

  /// Button label: close the hint.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get capDismiss;

  /// Error title.
  ///
  /// In en, this message translates to:
  /// **'We could not load this check-in'**
  String get capLoadFailed;

  /// Error body.
  ///
  /// In en, this message translates to:
  /// **'Check your connection and try again.'**
  String get capCheckConnection;

  /// Empty state title.
  ///
  /// In en, this message translates to:
  /// **'No check-ins yet'**
  String get capEmptyTitle;

  /// Empty state body.
  ///
  /// In en, this message translates to:
  /// **'Voice check-ins are optional. When you do one, its summary appears here.'**
  String get capEmptyBody;

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Start a check-in'**
  String get capEmptyAction;

  /// Section label (shown uppercase).
  ///
  /// In en, this message translates to:
  /// **'What we noticed'**
  String get capNoticedEyebrow;

  /// Screen-reader label of one observed voice feature (all three parts come from the server).
  ///
  /// In en, this message translates to:
  /// **'{label}: {value}. {explain}'**
  String capFeatureSemantics(String label, String value, String explain);

  /// Section label (shown uppercase).
  ///
  /// In en, this message translates to:
  /// **'What that can mean'**
  String get capMeaningEyebrow;

  /// Section label (shown uppercase).
  ///
  /// In en, this message translates to:
  /// **'How sure this is'**
  String get capCertaintyEyebrow;

  /// Card heading.
  ///
  /// In en, this message translates to:
  /// **'Limits of this check-in'**
  String get capLimitsTitle;

  /// Limit of the voice check-in.
  ///
  /// In en, this message translates to:
  /// **'Experimental, and not validated as a clinical tool.'**
  String get capLimitExperimental;

  /// Limit of the voice check-in.
  ///
  /// In en, this message translates to:
  /// **'Affected by background noise, a cold, and the language you speak.'**
  String get capLimitAffectedBy;

  /// Limit of the voice check-in.
  ///
  /// In en, this message translates to:
  /// **'Never shown as a score or a probability, and never used alone to suggest a result.'**
  String get capLimitNoScore;

  /// Disclaimer; keep meaning exact.
  ///
  /// In en, this message translates to:
  /// **'This is not a diagnosis. Only a qualified professional can diagnose or recommend treatment.'**
  String get capNotADiagnosis;

  /// Screen-reader label of the card.
  ///
  /// In en, this message translates to:
  /// **'Talk it through with your AI companion'**
  String get capTalkSemantics;

  /// Screen-reader label of the companion orb.
  ///
  /// In en, this message translates to:
  /// **'AI companion'**
  String get capAiCompanion;

  /// Card title.
  ///
  /// In en, this message translates to:
  /// **'Talk it through'**
  String get capTalkTitle;

  /// Card subtitle.
  ///
  /// In en, this message translates to:
  /// **'With your AI companion'**
  String get capTalkSubtitle;

  /// note is a server sentence about what happened to the recording.
  ///
  /// In en, this message translates to:
  /// **'{note} This summary stays until you delete it.'**
  String capRetentionNote(String note);

  /// Banner title.
  ///
  /// In en, this message translates to:
  /// **'Recording kept for 7 days'**
  String get capKeptTitle;

  /// Banner body.
  ///
  /// In en, this message translates to:
  /// **'You chose to keep it. It is deleted automatically after 7 days.'**
  String get capKeptBodyAfter7Days;

  /// Banner body; date like "14 December".
  ///
  /// In en, this message translates to:
  /// **'You chose to keep it. It is deleted automatically on {date}.'**
  String capKeptBodyOn(String date);

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Delete now'**
  String get capDeleteNow;

  /// Dialog title.
  ///
  /// In en, this message translates to:
  /// **'Delete the recording?'**
  String get capDeleteRecordingTitle;

  /// Dialog body.
  ///
  /// In en, this message translates to:
  /// **'The summary stays. The audio and any video are removed straight away.'**
  String get capDeleteRecordingBody;

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Delete recording'**
  String get capDeleteRecordingConfirm;

  /// Toast.
  ///
  /// In en, this message translates to:
  /// **'Recording deleted'**
  String get capRecordingDeleted;

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Stop sharing'**
  String get capStopSharing;

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Share with a professional'**
  String get capShareWithPro;

  /// Toast.
  ///
  /// In en, this message translates to:
  /// **'Sharing stopped'**
  String get capSharingStopped;

  /// Toast.
  ///
  /// In en, this message translates to:
  /// **'Summary shared with your professional. The recording is never shared.'**
  String get capSummaryShared;

  /// Screen-reader label.
  ///
  /// In en, this message translates to:
  /// **'Delete this check-in'**
  String get capDeleteCheckIn;

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get capDelete;

  /// Sheet title.
  ///
  /// In en, this message translates to:
  /// **'Delete this check-in?'**
  String get capDeleteCheckInTitle;

  /// Sheet body.
  ///
  /// In en, this message translates to:
  /// **'The summary is removed from your account straight away and from our backups within 30 days. This cannot be undone.'**
  String get capDeleteCheckInBody;

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Delete permanently'**
  String get capDeletePermanently;

  /// Button: do not delete.
  ///
  /// In en, this message translates to:
  /// **'Keep it'**
  String get capKeepIt;

  /// Confirmation title.
  ///
  /// In en, this message translates to:
  /// **'Check-in deleted'**
  String get capDeletedTitle;

  /// Confirmation body.
  ///
  /// In en, this message translates to:
  /// **'The summary is gone from your account, and leaves our backups within 30 days. Nothing else changes: your routine and results are as they were.'**
  String get capDeletedBody;

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get capContinue;

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Use a questionnaire instead'**
  String get capUseQuestionnaire;

  /// Page heading.
  ///
  /// In en, this message translates to:
  /// **'Voice and video check-in'**
  String get capIntroTitle;

  /// Page intro.
  ///
  /// In en, this message translates to:
  /// **'Talk for a minute instead of tapping answers. Some people find it easier to say how things are.'**
  String get capIntroBody;

  /// Step name in the step title.
  ///
  /// In en, this message translates to:
  /// **'Consent'**
  String get capStepConsent;

  /// Note above the continue button.
  ///
  /// In en, this message translates to:
  /// **'Voice recording is needed for this check-in. A questionnaire works just as well.'**
  String get capVoiceNeeded;

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Agree and continue'**
  String get capAgreeContinue;

  /// Page heading.
  ///
  /// In en, this message translates to:
  /// **'You decide what is recorded'**
  String get capConsentTitle;

  /// Page intro.
  ///
  /// In en, this message translates to:
  /// **'Only the first choice is needed. Change any of them later in Settings.'**
  String get capConsentBody;

  /// Card heading.
  ///
  /// In en, this message translates to:
  /// **'How it works'**
  String get capHowItWorks;

  /// Step 1 of how the check-in works.
  ///
  /// In en, this message translates to:
  /// **'Consent to what is recorded'**
  String get capHowStep1;

  /// Step 2 of how the check-in works.
  ///
  /// In en, this message translates to:
  /// **'Quick microphone and camera check'**
  String get capHowStep2;

  /// Step 3 of how the check-in works.
  ///
  /// In en, this message translates to:
  /// **'Answer two questions out loud, about a minute each'**
  String get capHowStep3;

  /// Step 4 of how the check-in works.
  ///
  /// In en, this message translates to:
  /// **'Read a short summary, then keep or delete it'**
  String get capHowStep4;

  /// Back link to the Assessments screen.
  ///
  /// In en, this message translates to:
  /// **'Assessments'**
  String get capAssessmentsLink;

  /// Section heading.
  ///
  /// In en, this message translates to:
  /// **'What next'**
  String get capWhatNext;

  /// Shown instead of a professional's next open time when there is none soon.
  ///
  /// In en, this message translates to:
  /// **'No times soon'**
  String get careNoTimesSoon;

  /// No description provided for @careScopeCardPsychiatrist.
  ///
  /// In en, this message translates to:
  /// **'Can assess, diagnose and prescribe medication.'**
  String get careScopeCardPsychiatrist;

  /// No description provided for @careScopeCardClinical.
  ///
  /// In en, this message translates to:
  /// **'Assessment and psychotherapy. Does not prescribe.'**
  String get careScopeCardClinical;

  /// No description provided for @careScopeCardCounsellingPsych.
  ///
  /// In en, this message translates to:
  /// **'Talking therapy for life stress and relationships. Does not prescribe.'**
  String get careScopeCardCounsellingPsych;

  /// No description provided for @careScopeCardCounsellor.
  ///
  /// In en, this message translates to:
  /// **'Supportive counselling. Does not diagnose or prescribe.'**
  String get careScopeCardCounsellor;

  /// No description provided for @careExplainerPsychiatrist.
  ///
  /// In en, this message translates to:
  /// **'A medical doctor who can assess, diagnose and prescribe medication, and may also offer therapy.'**
  String get careExplainerPsychiatrist;

  /// No description provided for @careExplainerClinical.
  ///
  /// In en, this message translates to:
  /// **'A psychologist trained to assess and provide structured psychological therapy, such as CBT. Does not prescribe medication.'**
  String get careExplainerClinical;

  /// No description provided for @careExplainerCounsellingPsych.
  ///
  /// In en, this message translates to:
  /// **'A psychologist offering talking therapy for life stress, relationships, grief and transitions. Does not prescribe, and refers on for clinical assessment.'**
  String get careExplainerCounsellingPsych;

  /// No description provided for @careExplainerCounsellor.
  ///
  /// In en, this message translates to:
  /// **'Offers a calm, practical space to talk. Not a clinician: does not diagnose or prescribe, and refers on when a clinical assessment is needed.'**
  String get careExplainerCounsellor;

  /// No description provided for @careCanDoPsychiatrist.
  ///
  /// In en, this message translates to:
  /// **'Assess, diagnose and prescribe medication. May also offer therapy.'**
  String get careCanDoPsychiatrist;

  /// No description provided for @careCanDoClinical.
  ///
  /// In en, this message translates to:
  /// **'Assess and provide structured psychological therapy.'**
  String get careCanDoClinical;

  /// No description provided for @careCanDoCounsellingPsych.
  ///
  /// In en, this message translates to:
  /// **'Talking therapy for life stress, relationships and grief.'**
  String get careCanDoCounsellingPsych;

  /// No description provided for @careCanDoCounsellor.
  ///
  /// In en, this message translates to:
  /// **'Listen, support and help you think things through.'**
  String get careCanDoCounsellor;

  /// No description provided for @careCannotDoPsychiatrist.
  ///
  /// In en, this message translates to:
  /// **'Usually offers fewer, shorter follow-ups than a therapist.'**
  String get careCannotDoPsychiatrist;

  /// No description provided for @careCannotDoClinical.
  ///
  /// In en, this message translates to:
  /// **'Does not prescribe medication.'**
  String get careCannotDoClinical;

  /// No description provided for @careCannotDoCounsellingPsych.
  ///
  /// In en, this message translates to:
  /// **'Does not prescribe. Refers on for clinical assessment.'**
  String get careCannotDoCounsellingPsych;

  /// No description provided for @careCannotDoCounsellor.
  ///
  /// In en, this message translates to:
  /// **'Not a clinician. Does not diagnose or prescribe.'**
  String get careCannotDoCounsellor;

  /// No description provided for @careGoodWhenPsychiatrist.
  ///
  /// In en, this message translates to:
  /// **'Sleep, mood or worry is affecting daily life, or you want to talk about medication.'**
  String get careGoodWhenPsychiatrist;

  /// No description provided for @careGoodWhenClinical.
  ///
  /// In en, this message translates to:
  /// **'You want to understand patterns and learn skills over several sessions.'**
  String get careGoodWhenClinical;

  /// No description provided for @careGoodWhenCounsellingPsych.
  ///
  /// In en, this message translates to:
  /// **'Something in life feels heavy and you want a structured space to talk.'**
  String get careGoodWhenCounsellingPsych;

  /// No description provided for @careGoodWhenCounsellor.
  ///
  /// In en, this message translates to:
  /// **'You would like someone to listen while you find your footing.'**
  String get careGoodWhenCounsellor;

  /// No description provided for @carePluralPsychiatrists.
  ///
  /// In en, this message translates to:
  /// **'Psychiatrists'**
  String get carePluralPsychiatrists;

  /// No description provided for @carePluralClinical.
  ///
  /// In en, this message translates to:
  /// **'Clinical psychologists'**
  String get carePluralClinical;

  /// No description provided for @carePluralCounsellingPsych.
  ///
  /// In en, this message translates to:
  /// **'Counselling psychologists'**
  String get carePluralCounsellingPsych;

  /// No description provided for @carePluralCounsellors.
  ///
  /// In en, this message translates to:
  /// **'Counsellors'**
  String get carePluralCounsellors;

  /// Medical degree shown for psychiatrists whose credential is MD.
  ///
  /// In en, this message translates to:
  /// **'MD (Psychiatry)'**
  String get careQualificationMdPsychiatry;

  /// Used in 'Verified {date}' when the verification date is unknown.
  ///
  /// In en, this message translates to:
  /// **'recently'**
  String get careVerifiedRecently;

  /// A time range, e.g. '6:30 to 7:20 pm'.
  ///
  /// In en, this message translates to:
  /// **'{start} to {end}'**
  String careTimeRange(String start, String end);

  /// e.g. 'Thursday 10 December, 6:30 pm'.
  ///
  /// In en, this message translates to:
  /// **'{date}, {time}'**
  String careDateTimeLong(String date, String time);

  /// e.g. 'Thu 10 Dec · 6:30 pm'.
  ///
  /// In en, this message translates to:
  /// **'{date} · {time}'**
  String careDateTimeShort(String date, String time);

  /// Short slot label, e.g. 'Today 6:30 pm' or 'Thu 6:30 pm'.
  ///
  /// In en, this message translates to:
  /// **'{day} {time}'**
  String careDayTime(String day, String time);

  /// No description provided for @careToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get careToday;

  /// No description provided for @careTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow'**
  String get careTomorrow;

  /// No description provided for @careInDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{In 1 day} other{In {count} days}}'**
  String careInDays(int count);

  /// Free cancellation window, used inside sentences ('within 24 hours of the start').
  ///
  /// In en, this message translates to:
  /// **'24 hours'**
  String get careFreeWindowLabel;

  /// How long refunds take, used inside a sentence ('in 5 to 7 working days').
  ///
  /// In en, this message translates to:
  /// **'5 to 7 working days'**
  String get careRefundPeriod;

  /// Availability filter chip.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get careWhenToday;

  /// No description provided for @careWhenThisWeek.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get careWhenThisWeek;

  /// No description provided for @careWhenEvenings.
  ///
  /// In en, this message translates to:
  /// **'Evenings'**
  String get careWhenEvenings;

  /// No description provided for @careWhenWeekends.
  ///
  /// In en, this message translates to:
  /// **'Weekends'**
  String get careWhenWeekends;

  /// Fee filter: no limit.
  ///
  /// In en, this message translates to:
  /// **'Any fee'**
  String get careFeeAny;

  /// Fee filter, e.g. 'Up to ₹1,000'.
  ///
  /// In en, this message translates to:
  /// **'Up to {amount}'**
  String careFeeUpTo(String amount);

  /// Filter: professional's gender preference.
  ///
  /// In en, this message translates to:
  /// **'A woman'**
  String get careGenderWoman;

  /// Filter: professional's gender preference.
  ///
  /// In en, this message translates to:
  /// **'A man'**
  String get careGenderMan;

  /// No description provided for @careShareResultsLabel.
  ///
  /// In en, this message translates to:
  /// **'My latest screening results'**
  String get careShareResultsLabel;

  /// No description provided for @careShareResultsDescription.
  ///
  /// In en, this message translates to:
  /// **'Scores and bands from completed checks. Screening results, not a diagnosis.'**
  String get careShareResultsDescription;

  /// No description provided for @careShareTrendsLabel.
  ///
  /// In en, this message translates to:
  /// **'My four-week trends'**
  String get careShareTrendsLabel;

  /// No description provided for @careShareTrendsDescription.
  ///
  /// In en, this message translates to:
  /// **'Mood, sleep and practice over the last 28 days.'**
  String get careShareTrendsDescription;

  /// No description provided for @careShareAiSummaryLabel.
  ///
  /// In en, this message translates to:
  /// **'A summary from the AI companion'**
  String get careShareAiSummaryLabel;

  /// No description provided for @careShareAiSummaryDescription.
  ///
  /// In en, this message translates to:
  /// **'A short summary you can read first. Never the conversation itself.'**
  String get careShareAiSummaryDescription;

  /// No description provided for @careShareNothing.
  ///
  /// In en, this message translates to:
  /// **'Nothing shared'**
  String get careShareNothing;

  /// Item in a comma-separated list of what is shared (lower case mid-sentence).
  ///
  /// In en, this message translates to:
  /// **'latest screening results'**
  String get careShareResultsShort;

  /// No description provided for @careShareTrendsShort.
  ///
  /// In en, this message translates to:
  /// **'four-week trends'**
  String get careShareTrendsShort;

  /// No description provided for @careShareAiSummaryShort.
  ///
  /// In en, this message translates to:
  /// **'AI companion summary'**
  String get careShareAiSummaryShort;

  /// Separator between items in a short list. Keep the trailing space where the language uses one.
  ///
  /// In en, this message translates to:
  /// **', '**
  String get careListSeparator;

  /// No description provided for @careTabUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get careTabUpcoming;

  /// No description provided for @careTabPast.
  ///
  /// In en, this message translates to:
  /// **'Past'**
  String get careTabPast;

  /// No description provided for @careTabCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get careTabCancelled;

  /// No description provided for @careRatingHelpful.
  ///
  /// In en, this message translates to:
  /// **'Helpful'**
  String get careRatingHelpful;

  /// No description provided for @careRatingMixed.
  ///
  /// In en, this message translates to:
  /// **'Mixed'**
  String get careRatingMixed;

  /// No description provided for @careRatingNotHelpful.
  ///
  /// In en, this message translates to:
  /// **'Not helpful'**
  String get careRatingNotHelpful;

  /// Care plan next review label, e.g. 'Review · week of 4 Jan'.
  ///
  /// In en, this message translates to:
  /// **'Review · week of {date}'**
  String careReviewWeekOf(String date);

  /// Fallback name when the professional is not known.
  ///
  /// In en, this message translates to:
  /// **'Your professional'**
  String get careYourProfessional;

  /// No description provided for @careProNotFoundTitle.
  ///
  /// In en, this message translates to:
  /// **'We could not find this professional'**
  String get careProNotFoundTitle;

  /// No description provided for @careProNotFoundBody.
  ///
  /// In en, this message translates to:
  /// **'They may no longer be taking new bookings. Everyone listed in search is verified and available.'**
  String get careProNotFoundBody;

  /// No description provided for @careFindAProfessional.
  ///
  /// In en, this message translates to:
  /// **'Find a professional'**
  String get careFindAProfessional;

  /// No description provided for @careAppointmentsTitle.
  ///
  /// In en, this message translates to:
  /// **'Appointments'**
  String get careAppointmentsTitle;

  /// No description provided for @careRemindersPrivacyNote.
  ///
  /// In en, this message translates to:
  /// **'Reminders never show a professional’s name on your lock screen.'**
  String get careRemindersPrivacyNote;

  /// No description provided for @careAppointmentTitle.
  ///
  /// In en, this message translates to:
  /// **'Appointment'**
  String get careAppointmentTitle;

  /// No description provided for @careAppointmentNotFoundTitle.
  ///
  /// In en, this message translates to:
  /// **'We could not find this appointment'**
  String get careAppointmentNotFoundTitle;

  /// No description provided for @careAppointmentNotFoundBody.
  ///
  /// In en, this message translates to:
  /// **'It may have been moved or removed.'**
  String get careAppointmentNotFoundBody;

  /// No description provided for @careAllAppointments.
  ///
  /// In en, this message translates to:
  /// **'All appointments'**
  String get careAllAppointments;

  /// No description provided for @careBookingTitle.
  ///
  /// In en, this message translates to:
  /// **'Booking'**
  String get careBookingTitle;

  /// No description provided for @careBookingClosePending.
  ///
  /// In en, this message translates to:
  /// **'Close, booking stays pending'**
  String get careBookingClosePending;

  /// No description provided for @careBookingBackToReview.
  ///
  /// In en, this message translates to:
  /// **'Back to review'**
  String get careBookingBackToReview;

  /// No description provided for @careViewAppointment.
  ///
  /// In en, this message translates to:
  /// **'View appointment'**
  String get careViewAppointment;

  /// No description provided for @careBackToHome.
  ///
  /// In en, this message translates to:
  /// **'Back to Home'**
  String get careBackToHome;

  /// No description provided for @careYourAppointments.
  ///
  /// In en, this message translates to:
  /// **'Your appointments'**
  String get careYourAppointments;

  /// No description provided for @careFilters.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get careFilters;

  /// Button label when some filters are active.
  ///
  /// In en, this message translates to:
  /// **'Filters, {count} on'**
  String careFiltersOn(int count);

  /// No description provided for @careNoMatches.
  ///
  /// In en, this message translates to:
  /// **'No matches'**
  String get careNoMatches;

  /// No description provided for @careVerifiedProCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 verified professional} other{{count} verified professionals}}'**
  String careVerifiedProCount(int count);

  /// No description provided for @careRegistrationCheckedNote.
  ///
  /// In en, this message translates to:
  /// **'Every professional’s registration is checked by Mettafy before they can be booked.'**
  String get careRegistrationCheckedNote;

  /// No description provided for @careRemoveFromSaved.
  ///
  /// In en, this message translates to:
  /// **'Remove from saved'**
  String get careRemoveFromSaved;

  /// No description provided for @careSaveProfile.
  ///
  /// In en, this message translates to:
  /// **'Save profile'**
  String get careSaveProfile;

  /// No description provided for @careSavedToList.
  ///
  /// In en, this message translates to:
  /// **'Saved to your list'**
  String get careSavedToList;

  /// No description provided for @careRemovedFromSaved.
  ///
  /// In en, this message translates to:
  /// **'Removed from saved'**
  String get careRemovedFromSaved;

  /// No description provided for @careSeeAllAvailability.
  ///
  /// In en, this message translates to:
  /// **'See all availability'**
  String get careSeeAllAvailability;

  /// Appointments tab label with number of items, e.g. 'Upcoming · 2'.
  ///
  /// In en, this message translates to:
  /// **'{label} · {count}'**
  String careTabWithCount(String label, int count);

  /// No description provided for @careCarePlanLinkSemantics.
  ///
  /// In en, this message translates to:
  /// **'Your care plan, written by {name}. Updated {date}'**
  String careCarePlanLinkSemantics(String name, String date);

  /// No description provided for @careYourCarePlan.
  ///
  /// In en, this message translates to:
  /// **'Your care plan'**
  String get careYourCarePlan;

  /// No description provided for @careWrittenByUpdated.
  ///
  /// In en, this message translates to:
  /// **'Written by {name} · updated {date}'**
  String careWrittenByUpdated(String name, String date);

  /// No description provided for @careOfflineTitle.
  ///
  /// In en, this message translates to:
  /// **'You’re offline'**
  String get careOfflineTitle;

  /// No description provided for @careLoadFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'We could not load this'**
  String get careLoadFailedTitle;

  /// No description provided for @careCheckConnection.
  ///
  /// In en, this message translates to:
  /// **'Check your connection and try again.'**
  String get careCheckConnection;

  /// No description provided for @careAppointmentMissingTitle.
  ///
  /// In en, this message translates to:
  /// **'We couldn’t find that appointment'**
  String get careAppointmentMissingTitle;

  /// No description provided for @careAppointmentMissingBody.
  ///
  /// In en, this message translates to:
  /// **'It may have been cancelled or moved.'**
  String get careAppointmentMissingBody;

  /// No description provided for @careSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Name, language or concern'**
  String get careSearchHint;

  /// No description provided for @careSearchLabel.
  ///
  /// In en, this message translates to:
  /// **'Search by name, language or concern'**
  String get careSearchLabel;

  /// No description provided for @careTypeOfProfessional.
  ///
  /// In en, this message translates to:
  /// **'Type of professional'**
  String get careTypeOfProfessional;

  /// Chip: show all types of professional.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get careKindAll;

  /// No description provided for @careClearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get careClearFilters;

  /// Short button to clear filters.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get careClear;

  /// No description provided for @careCredentialsVerified.
  ///
  /// In en, this message translates to:
  /// **'Credentials verified'**
  String get careCredentialsVerified;

  /// Screen reader label for a professional result card. {languages} is a list of language names; {fee} a formatted amount.
  ///
  /// In en, this message translates to:
  /// **'{name}, {kind}. {scope} Next: {next}. {languages}. {fee}'**
  String careProCardSemantics(
    String name,
    String kind,
    String scope,
    String next,
    String languages,
    String fee,
  );

  /// No description provided for @careKindQualification.
  ///
  /// In en, this message translates to:
  /// **'{kind} · {qualification}'**
  String careKindQualification(String kind, String qualification);

  /// Badge with the next open time, e.g. 'Next: Thu 6:30 pm'.
  ///
  /// In en, this message translates to:
  /// **'Next: {time}'**
  String careNextSlot(String time);

  /// No description provided for @careKindGuideCardSemantics.
  ///
  /// In en, this message translates to:
  /// **'Not sure who to see? What each kind of professional can and cannot do'**
  String get careKindGuideCardSemantics;

  /// No description provided for @careNotSureWhoToSee.
  ///
  /// In en, this message translates to:
  /// **'Not sure who to see?'**
  String get careNotSureWhoToSee;

  /// No description provided for @careKindGuideCardBody.
  ///
  /// In en, this message translates to:
  /// **'What each kind of professional can and cannot do'**
  String get careKindGuideCardBody;

  /// No description provided for @careKindGuideTitle.
  ///
  /// In en, this message translates to:
  /// **'Which professional is right for me?'**
  String get careKindGuideTitle;

  /// No description provided for @careKindGuideIntro.
  ///
  /// In en, this message translates to:
  /// **'Any of them is a good first step. If you are unsure, a counsellor or psychologist can help you decide and refer you on.'**
  String get careKindGuideIntro;

  /// No description provided for @careClinician.
  ///
  /// In en, this message translates to:
  /// **'Clinician'**
  String get careClinician;

  /// No description provided for @careNotAClinician.
  ///
  /// In en, this message translates to:
  /// **'Not a clinician'**
  String get careNotAClinician;

  /// Button applying a type filter, e.g. 'See psychiatrists'. {kinds} is the plural type name in lower case.
  ///
  /// In en, this message translates to:
  /// **'See {kinds}'**
  String careSeeKind(String kinds);

  /// Bold lead-in, followed by careNeedHelpNowBody. Keep the trailing space.
  ///
  /// In en, this message translates to:
  /// **'Need help right now? '**
  String get careNeedHelpNowLead;

  /// 'Help now' is the name of the app's crisis button.
  ///
  /// In en, this message translates to:
  /// **'Use Help now, or call {crisisLine}. It is free and always available.'**
  String careNeedHelpNowBody(String crisisLine);

  /// Filter group heading: type of professional.
  ///
  /// In en, this message translates to:
  /// **'Professional'**
  String get careFilterProfessional;

  /// No description provided for @careFilterConsultationType.
  ///
  /// In en, this message translates to:
  /// **'Consultation type'**
  String get careFilterConsultationType;

  /// No description provided for @careFilterLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get careFilterLanguage;

  /// No description provided for @careFilterWhen.
  ///
  /// In en, this message translates to:
  /// **'When'**
  String get careFilterWhen;

  /// No description provided for @careFilterFee.
  ///
  /// In en, this message translates to:
  /// **'Fee per session'**
  String get careFilterFee;

  /// No description provided for @careFilterPreferToSee.
  ///
  /// In en, this message translates to:
  /// **'I would prefer to see'**
  String get careFilterPreferToSee;

  /// No description provided for @careNoPreference.
  ///
  /// In en, this message translates to:
  /// **'No preference'**
  String get careNoPreference;

  /// No description provided for @careClearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear all'**
  String get careClearAll;

  /// No description provided for @careNoMatchesYet.
  ///
  /// In en, this message translates to:
  /// **'No matches yet'**
  String get careNoMatchesYet;

  /// No description provided for @careShowProfessionals.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Show 1 professional} other{Show {count} professionals}}'**
  String careShowProfessionals(int count);

  /// No description provided for @careNoResultsQuery.
  ///
  /// In en, this message translates to:
  /// **'Nothing matches “{query}”. Try a name, a language or a concern such as sleep.'**
  String careNoResultsQuery(String query);

  /// No description provided for @careNoResultsFilters.
  ///
  /// In en, this message translates to:
  /// **'{filters} together returned no one this week. Widening one filter usually helps.'**
  String careNoResultsFilters(String filters);

  /// No description provided for @careNoResultsTitle.
  ///
  /// In en, this message translates to:
  /// **'No one matches all of these filters'**
  String get careNoResultsTitle;

  /// No description provided for @careClearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get careClearSearch;

  /// No description provided for @careRemoveFilter.
  ///
  /// In en, this message translates to:
  /// **'Remove “{filter}”'**
  String careRemoveFilter(String filter);

  /// No description provided for @careClearAllFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear all filters'**
  String get careClearAllFilters;

  /// Joins the last item of a list, e.g. 'Today, Hindi and Video'. {items} is the earlier items already joined with commas.
  ///
  /// In en, this message translates to:
  /// **'{items} and {last}'**
  String careListAnd(String items, String last);

  /// No description provided for @careRatingSummary.
  ///
  /// In en, this message translates to:
  /// **'{rating} from {count, plural, =1{1 review} other{{count} reviews}} · {years, plural, =1{1 year} other{{years} years}} in practice'**
  String careRatingSummary(String rating, int count, int years);

  /// Heading, e.g. 'What a psychiatrist does'. {kind} is the type of professional in lower case.
  ///
  /// In en, this message translates to:
  /// **'What a {kind} does'**
  String careWhatKindDoes(String kind);

  /// No description provided for @careCompareKinds.
  ///
  /// In en, this message translates to:
  /// **'Compare kinds of professional'**
  String get careCompareKinds;

  /// No description provided for @careCredentials.
  ///
  /// In en, this message translates to:
  /// **'Credentials'**
  String get careCredentials;

  /// No description provided for @careQualification.
  ///
  /// In en, this message translates to:
  /// **'Qualification'**
  String get careQualification;

  /// No description provided for @careRegistration.
  ///
  /// In en, this message translates to:
  /// **'Registration'**
  String get careRegistration;

  /// No description provided for @careVerifiedByMettafy.
  ///
  /// In en, this message translates to:
  /// **'Verified by Mettafy'**
  String get careVerifiedByMettafy;

  /// No description provided for @careExperience.
  ///
  /// In en, this message translates to:
  /// **'Experience'**
  String get careExperience;

  /// No description provided for @careYears.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 year} other{{count} years}}'**
  String careYears(int count);

  /// No description provided for @careLanguages.
  ///
  /// In en, this message translates to:
  /// **'Languages'**
  String get careLanguages;

  /// No description provided for @careBasedIn.
  ///
  /// In en, this message translates to:
  /// **'Based in'**
  String get careBasedIn;

  /// No description provided for @careBasedInValue.
  ///
  /// In en, this message translates to:
  /// **'{city} · sees people across India online'**
  String careBasedInValue(String city);

  /// No description provided for @careConsultations.
  ///
  /// In en, this message translates to:
  /// **'Consultations'**
  String get careConsultations;

  /// No description provided for @careModeMinutes.
  ///
  /// In en, this message translates to:
  /// **'{mode} · {minutes} min'**
  String careModeMinutes(String mode, int minutes);

  /// {window} is careFreeWindowLabel, e.g. '24 hours'.
  ///
  /// In en, this message translates to:
  /// **'Free to cancel or reschedule until {window} before the start.'**
  String careFreeCancelBefore(String window);

  /// No description provided for @careAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get careAbout;

  /// No description provided for @careNextAvailable.
  ///
  /// In en, this message translates to:
  /// **'Next available'**
  String get careNextAvailable;

  /// No description provided for @careNoOpenTimesThreeWeeks.
  ///
  /// In en, this message translates to:
  /// **'No open times in the next three weeks.'**
  String get careNoOpenTimesThreeWeeks;

  /// No description provided for @careWhatPeopleSay.
  ///
  /// In en, this message translates to:
  /// **'What people say'**
  String get careWhatPeopleSay;

  /// No description provided for @careRatedSemantics.
  ///
  /// In en, this message translates to:
  /// **'Rated {rating} out of 5 from {count, plural, =1{1 review} other{{count} reviews}}'**
  String careRatedSemantics(String rating, int count);

  /// No description provided for @careRatingShort.
  ///
  /// In en, this message translates to:
  /// **'{rating} · {count}'**
  String careRatingShort(String rating, int count);

  /// No description provided for @careReviewsNote.
  ///
  /// In en, this message translates to:
  /// **'Reviews come from people who completed a session. Names are never shown.'**
  String get careReviewsNote;

  /// A quotation. Use the language's quotation marks.
  ///
  /// In en, this message translates to:
  /// **'“{text}”'**
  String careQuoted(String text);

  /// No description provided for @careBookingStepOf.
  ///
  /// In en, this message translates to:
  /// **'Booking · step {step} of {total}'**
  String careBookingStepOf(int step, int total);

  /// No description provided for @careStepOf.
  ///
  /// In en, this message translates to:
  /// **'Step {step} of {total}'**
  String careStepOf(int step, int total);

  /// No description provided for @careMorning.
  ///
  /// In en, this message translates to:
  /// **'Morning'**
  String get careMorning;

  /// No description provided for @careAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Afternoon'**
  String get careAfternoon;

  /// No description provided for @careEvening.
  ///
  /// In en, this message translates to:
  /// **'Evening'**
  String get careEvening;

  /// No description provided for @carePreviousWeek.
  ///
  /// In en, this message translates to:
  /// **'Previous week'**
  String get carePreviousWeek;

  /// No description provided for @careNextWeek.
  ///
  /// In en, this message translates to:
  /// **'Next week'**
  String get careNextWeek;

  /// No description provided for @careDotMeansOpen.
  ///
  /// In en, this message translates to:
  /// **'A dot means there are open times that day.'**
  String get careDotMeansOpen;

  /// No description provided for @careSlotJustBooked.
  ///
  /// In en, this message translates to:
  /// **'{time} was just booked by someone else'**
  String careSlotJustBooked(String time);

  /// No description provided for @careSlotJustBookedBody.
  ///
  /// In en, this message translates to:
  /// **'You have not been charged. Choose another time below.'**
  String get careSlotJustBookedBody;

  /// No description provided for @careDismiss.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get careDismiss;

  /// No description provided for @careThatDidntWork.
  ///
  /// In en, this message translates to:
  /// **'That didn’t work'**
  String get careThatDidntWork;

  /// No description provided for @careNoTimesLeftOn.
  ///
  /// In en, this message translates to:
  /// **'No times left on {weekday}'**
  String careNoTimesLeftOn(String weekday);

  /// No description provided for @carePickDayWithDot.
  ///
  /// In en, this message translates to:
  /// **'Pick a day with a dot, or try next week.'**
  String get carePickDayWithDot;

  /// No description provided for @careTimesInIst.
  ///
  /// In en, this message translates to:
  /// **'Times shown in your time zone, India Standard Time.'**
  String get careTimesInIst;

  /// No description provided for @careSlotBookedSemantics.
  ///
  /// In en, this message translates to:
  /// **'{time}, booked'**
  String careSlotBookedSemantics(String time);

  /// No description provided for @careShareBeforeSession.
  ///
  /// In en, this message translates to:
  /// **'Share before the session'**
  String get careShareBeforeSession;

  /// No description provided for @careShareConsentNote.
  ///
  /// In en, this message translates to:
  /// **'You choose what {name} can see, and can stop sharing at any time. Nothing else from Mettafy is shared.'**
  String careShareConsentNote(String name);

  /// No description provided for @careNameKind.
  ///
  /// In en, this message translates to:
  /// **'{name} · {kind}'**
  String careNameKind(String name, String kind);

  /// No description provided for @careConsultationFee.
  ///
  /// In en, this message translates to:
  /// **'Consultation fee'**
  String get careConsultationFee;

  /// Discount from the Mettafy Pro subscription. 'Pro' is a product name.
  ///
  /// In en, this message translates to:
  /// **'Pro saving'**
  String get careProSaving;

  /// A discount amount, e.g. '−₹150'.
  ///
  /// In en, this message translates to:
  /// **'−{amount}'**
  String careMinusAmount(String amount);

  /// No description provided for @careTaxesAndCharges.
  ///
  /// In en, this message translates to:
  /// **'Taxes and charges'**
  String get careTaxesAndCharges;

  /// No description provided for @careIncluded.
  ///
  /// In en, this message translates to:
  /// **'Included'**
  String get careIncluded;

  /// No description provided for @careYouPay.
  ///
  /// In en, this message translates to:
  /// **'You pay'**
  String get careYouPay;

  /// No description provided for @careProSavingNote.
  ///
  /// In en, this message translates to:
  /// **'Mettafy covers the saving: your professional still earns their full fee.'**
  String get careProSavingNote;

  /// No description provided for @carePaymentPending.
  ///
  /// In en, this message translates to:
  /// **'Payment pending'**
  String get carePaymentPending;

  /// No description provided for @careStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get careStatusCancelled;

  /// No description provided for @careStatusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get careStatusCompleted;

  /// No description provided for @careModeMinutesName.
  ///
  /// In en, this message translates to:
  /// **'{mode} · {minutes} min · {name}'**
  String careModeMinutesName(String mode, int minutes, String name);

  /// No description provided for @careCheckPayment.
  ///
  /// In en, this message translates to:
  /// **'Check payment'**
  String get careCheckPayment;

  /// No description provided for @careJoinNow.
  ///
  /// In en, this message translates to:
  /// **'Join now'**
  String get careJoinNow;

  /// No description provided for @careJoinOpensBefore.
  ///
  /// In en, this message translates to:
  /// **'Join opens {minutes} min before'**
  String careJoinOpensBefore(int minutes);

  /// No description provided for @careDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get careDetails;

  /// No description provided for @careBookAgain.
  ///
  /// In en, this message translates to:
  /// **'Book again'**
  String get careBookAgain;

  /// No description provided for @careGiveFeedback.
  ///
  /// In en, this message translates to:
  /// **'Give feedback'**
  String get careGiveFeedback;

  /// No description provided for @careBookAnotherTime.
  ///
  /// In en, this message translates to:
  /// **'Book another time'**
  String get careBookAnotherTime;

  /// No description provided for @careEmptyUpcomingTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing booked yet'**
  String get careEmptyUpcomingTitle;

  /// No description provided for @careEmptyUpcomingBody.
  ///
  /// In en, this message translates to:
  /// **'When you book a consultation it appears here, with a reminder before it starts.'**
  String get careEmptyUpcomingBody;

  /// No description provided for @careEmptyPastTitle.
  ///
  /// In en, this message translates to:
  /// **'No past consultations'**
  String get careEmptyPastTitle;

  /// No description provided for @careEmptyPastBody.
  ///
  /// In en, this message translates to:
  /// **'Sessions you have had will be listed here.'**
  String get careEmptyPastBody;

  /// No description provided for @careEmptyCancelledTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing cancelled'**
  String get careEmptyCancelledTitle;

  /// No description provided for @careEmptyCancelledBody.
  ///
  /// In en, this message translates to:
  /// **'Cancelled appointments and their refunds show here.'**
  String get careEmptyCancelledBody;

  /// No description provided for @careChooseTimeToContinue.
  ///
  /// In en, this message translates to:
  /// **'Choose a time to continue'**
  String get careChooseTimeToContinue;

  /// No description provided for @careConfirmNewTime.
  ///
  /// In en, this message translates to:
  /// **'Confirm new time'**
  String get careConfirmNewTime;

  /// No description provided for @carePayAndConfirm.
  ///
  /// In en, this message translates to:
  /// **'Pay {amount} and confirm'**
  String carePayAndConfirm(String amount);

  /// No description provided for @careContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get careContinue;

  /// No description provided for @carePayOnWeb.
  ///
  /// In en, this message translates to:
  /// **'Pay on the web for now.'**
  String get carePayOnWeb;

  /// No description provided for @carePaymentsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Payments are not available right now. Nothing has been charged.'**
  String get carePaymentsUnavailable;

  /// No description provided for @careMoveAppointmentWith.
  ///
  /// In en, this message translates to:
  /// **'Move your appointment with {name}'**
  String careMoveAppointmentWith(String name);

  /// No description provided for @careChooseTimeWith.
  ///
  /// In en, this message translates to:
  /// **'Choose a time with {name}'**
  String careChooseTimeWith(String name);

  /// No description provided for @careCurrently.
  ///
  /// In en, this message translates to:
  /// **'Currently {when}'**
  String careCurrently(String when);

  /// No description provided for @careMovingFreeUntil.
  ///
  /// In en, this message translates to:
  /// **'Moving is free until {window} before the start.'**
  String careMovingFreeUntil(String window);

  /// No description provided for @careWhatShouldSee.
  ///
  /// In en, this message translates to:
  /// **'What would you like {name} to see?'**
  String careWhatShouldSee(String name);

  /// No description provided for @careShareStepIntro.
  ///
  /// In en, this message translates to:
  /// **'{name} sees only what you turn on here, and only for this consultation. Sharing is optional; the session works either way.'**
  String careShareStepIntro(String name);

  /// No description provided for @careNeverShared.
  ///
  /// In en, this message translates to:
  /// **'Never shared'**
  String get careNeverShared;

  /// No description provided for @careNeverSharedAi.
  ///
  /// In en, this message translates to:
  /// **'Your conversations with the AI companion'**
  String get careNeverSharedAi;

  /// No description provided for @careNeverSharedJournal.
  ///
  /// In en, this message translates to:
  /// **'Journal entries and voice recordings'**
  String get careNeverSharedJournal;

  /// No description provided for @careNeverSharedOther.
  ///
  /// In en, this message translates to:
  /// **'Anything from other appointments'**
  String get careNeverSharedOther;

  /// No description provided for @careNoteLabel.
  ///
  /// In en, this message translates to:
  /// **'Anything you would like to talk about? (optional)'**
  String get careNoteLabel;

  /// No description provided for @careNoteHint.
  ///
  /// In en, this message translates to:
  /// **'For example: sleep has been harder since a deadline'**
  String get careNoteHint;

  /// No description provided for @careNoteHelper.
  ///
  /// In en, this message translates to:
  /// **'Private to you. Shown on your appointment so you remember.'**
  String get careNoteHelper;

  /// No description provided for @careCheckNewTime.
  ///
  /// In en, this message translates to:
  /// **'Check the new time'**
  String get careCheckNewTime;

  /// No description provided for @careReviewAndPay.
  ///
  /// In en, this message translates to:
  /// **'Review and pay'**
  String get careReviewAndPay;

  /// No description provided for @careSlotModeMinutes.
  ///
  /// In en, this message translates to:
  /// **'{when} · {mode} · {minutes} min'**
  String careSlotModeMinutes(String when, String mode, int minutes);

  /// No description provided for @careMovingFrom.
  ///
  /// In en, this message translates to:
  /// **'Moving from {when}'**
  String careMovingFrom(String when);

  /// No description provided for @careSharingWith.
  ///
  /// In en, this message translates to:
  /// **'Sharing with {name}'**
  String careSharingWith(String name);

  /// No description provided for @careChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get careChange;

  /// No description provided for @careProEndsBeforeSession.
  ///
  /// In en, this message translates to:
  /// **'Your Pro plan ends on {date}, before this session. The discount applies because you\'re paying now.'**
  String careProEndsBeforeSession(String date);

  /// No description provided for @carePayWith.
  ///
  /// In en, this message translates to:
  /// **'Pay with'**
  String get carePayWith;

  /// No description provided for @careRazorpayCheckout.
  ///
  /// In en, this message translates to:
  /// **'Razorpay secure checkout'**
  String get careRazorpayCheckout;

  /// No description provided for @carePayDemoNote.
  ///
  /// In en, this message translates to:
  /// **'Payments are in demo mode. You choose how the payment ends; nothing is charged.'**
  String get carePayDemoNote;

  /// No description provided for @carePayWebOnlyNote.
  ///
  /// In en, this message translates to:
  /// **'Pay on the web for now. Razorpay checkout opens in the browser version of Mettafy.'**
  String get carePayWebOnlyNote;

  /// No description provided for @carePayRazorpayNote.
  ///
  /// In en, this message translates to:
  /// **'Card, UPI, net banking or wallet. You enter payment details on Razorpay, never in Mettafy.'**
  String get carePayRazorpayNote;

  /// No description provided for @careSlotHeldWhilePay.
  ///
  /// In en, this message translates to:
  /// **'Your slot is held for {minutes} minutes while you pay.'**
  String careSlotHeldWhilePay(int minutes);

  /// No description provided for @careAddedToCalendar.
  ///
  /// In en, this message translates to:
  /// **'Added to your calendar. The event is titled just “Appointment”.'**
  String get careAddedToCalendar;

  /// No description provided for @careTryAnotherMethod.
  ///
  /// In en, this message translates to:
  /// **'Try another method'**
  String get careTryAnotherMethod;

  /// No description provided for @careTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get careTryAgain;

  /// No description provided for @carePaymentFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'The payment did not go through'**
  String get carePaymentFailedTitle;

  /// No description provided for @carePaymentFailedBody.
  ///
  /// In en, this message translates to:
  /// **'You have not been charged. Your slot with {name} is held for {minutes} more minutes.'**
  String carePaymentFailedBody(String name, int minutes);

  /// No description provided for @carePaymentConfirmingTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment is being confirmed'**
  String get carePaymentConfirmingTitle;

  /// No description provided for @carePaymentConfirmingBody.
  ///
  /// In en, this message translates to:
  /// **'This can take up to a minute. Please keep this screen open; your slot is being held.'**
  String get carePaymentConfirmingBody;

  /// No description provided for @careCheckStatus.
  ///
  /// In en, this message translates to:
  /// **'Check status'**
  String get careCheckStatus;

  /// No description provided for @careNeedHelpWithPayment.
  ///
  /// In en, this message translates to:
  /// **'Need help with payment?'**
  String get careNeedHelpWithPayment;

  /// No description provided for @careHelpWithPayment.
  ///
  /// In en, this message translates to:
  /// **'Help with payment'**
  String get careHelpWithPayment;

  /// No description provided for @careHelpWithPaymentBody.
  ///
  /// In en, this message translates to:
  /// **'If money has left your account but the booking is not confirmed within an hour, it is refunded automatically. You can also write to support from Settings, with the time you paid.'**
  String get careHelpWithPaymentBody;

  /// No description provided for @careMovedTo.
  ///
  /// In en, this message translates to:
  /// **'Moved to {weekday}, {time}'**
  String careMovedTo(String weekday, String time);

  /// No description provided for @careMovedBody.
  ///
  /// In en, this message translates to:
  /// **'{when}. {name} has been told. Everything you chose to share stays the same.'**
  String careMovedBody(String when, String name);

  /// No description provided for @careAddToCalendar.
  ///
  /// In en, this message translates to:
  /// **'Add to calendar'**
  String get careAddToCalendar;

  /// No description provided for @careYouAreBooked.
  ///
  /// In en, this message translates to:
  /// **'You are booked'**
  String get careYouAreBooked;

  /// No description provided for @careBookedBody.
  ///
  /// In en, this message translates to:
  /// **'We have sent the details to your email. Nothing about the appointment will show on your lock screen.'**
  String get careBookedBody;

  /// No description provided for @careKindModeMinutes.
  ///
  /// In en, this message translates to:
  /// **'{kind} · {mode} · {minutes} min'**
  String careKindModeMinutes(String kind, String mode, int minutes);

  /// No description provided for @careSharingSummary.
  ///
  /// In en, this message translates to:
  /// **'Sharing: {items}'**
  String careSharingSummary(String items);

  /// No description provided for @careStatusConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get careStatusConfirmed;

  /// No description provided for @carePaymentHeldBody.
  ///
  /// In en, this message translates to:
  /// **'Your slot is being held. This can take up to a minute; we will let you know when it is confirmed.'**
  String get carePaymentHeldBody;

  /// No description provided for @carePaymentReceived.
  ///
  /// In en, this message translates to:
  /// **'Payment received. You are booked.'**
  String get carePaymentReceived;

  /// No description provided for @carePaymentStillConfirming.
  ///
  /// In en, this message translates to:
  /// **'Still being confirmed. We will let you know.'**
  String get carePaymentStillConfirming;

  /// No description provided for @careRangeMode.
  ///
  /// In en, this message translates to:
  /// **'{range} · {mode}'**
  String careRangeMode(String range, String mode);

  /// No description provided for @careKindLanguages.
  ///
  /// In en, this message translates to:
  /// **'{kind} · {languages}'**
  String careKindLanguages(String kind, String languages);

  /// No description provided for @careJoinAfterPayment.
  ///
  /// In en, this message translates to:
  /// **'Join opens once payment is confirmed'**
  String get careJoinAfterPayment;

  /// No description provided for @careJoinConsultation.
  ///
  /// In en, this message translates to:
  /// **'Join consultation'**
  String get careJoinConsultation;

  /// No description provided for @careJoinOpensAt.
  ///
  /// In en, this message translates to:
  /// **'Join opens at {time}'**
  String careJoinOpensAt(String time);

  /// No description provided for @careTestCameraMic.
  ///
  /// In en, this message translates to:
  /// **'Test camera and microphone'**
  String get careTestCameraMic;

  /// No description provided for @careBeforeYouJoin.
  ///
  /// In en, this message translates to:
  /// **'Before you join'**
  String get careBeforeYouJoin;

  /// No description provided for @careNoteWhatToTalkAbout.
  ///
  /// In en, this message translates to:
  /// **'Note what you want to talk about'**
  String get careNoteWhatToTalkAbout;

  /// No description provided for @careYourNoteValue.
  ///
  /// In en, this message translates to:
  /// **'Your note: {note}'**
  String careYourNoteValue(String note);

  /// No description provided for @careHowToPrepare.
  ///
  /// In en, this message translates to:
  /// **'How to prepare'**
  String get careHowToPrepare;

  /// No description provided for @careReschedule.
  ///
  /// In en, this message translates to:
  /// **'Reschedule'**
  String get careReschedule;

  /// Button: cancel an appointment.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get careCancel;

  /// No description provided for @careCancelAppointment.
  ///
  /// In en, this message translates to:
  /// **'Cancel appointment'**
  String get careCancelAppointment;

  /// No description provided for @careFreeCancelUntil.
  ///
  /// In en, this message translates to:
  /// **'Free to cancel or reschedule until {when}. After that the fee is not refunded.'**
  String careFreeCancelUntil(String when);

  /// No description provided for @careWithinWindowNoRefund.
  ///
  /// In en, this message translates to:
  /// **'This is within {window} of the start, so the fee is not refunded if you cancel. You can still reschedule once.'**
  String careWithinWindowNoRefund(String window);

  /// No description provided for @careLockScreenNote.
  ///
  /// In en, this message translates to:
  /// **'Nothing about this appointment shows on your lock screen. Reminders say only “You have an appointment”.'**
  String get careLockScreenNote;

  /// No description provided for @careTimeModeMinutes.
  ///
  /// In en, this message translates to:
  /// **'{time} · {mode} · {minutes} min'**
  String careTimeModeMinutes(String time, String mode, int minutes);

  /// No description provided for @careHowWasIt.
  ///
  /// In en, this message translates to:
  /// **'How was it?'**
  String get careHowWasIt;

  /// No description provided for @careThanksForFeedback.
  ///
  /// In en, this message translates to:
  /// **'Thanks for your feedback'**
  String get careThanksForFeedback;

  /// No description provided for @careBookFollowUp.
  ///
  /// In en, this message translates to:
  /// **'Book a follow-up'**
  String get careBookFollowUp;

  /// No description provided for @careWhatYouShared.
  ///
  /// In en, this message translates to:
  /// **'What you shared'**
  String get careWhatYouShared;

  /// No description provided for @careNothingIsShared.
  ///
  /// In en, this message translates to:
  /// **'Nothing is shared'**
  String get careNothingIsShared;

  /// No description provided for @careStillShared.
  ///
  /// In en, this message translates to:
  /// **'Still shared: {items}'**
  String careStillShared(String items);

  /// Short action: stop sharing.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get careStop;

  /// No description provided for @careNoLongerSees.
  ///
  /// In en, this message translates to:
  /// **'{name} can no longer see what you shared.'**
  String careNoLongerSees(String name);

  /// No description provided for @careYourCarePlanFrom.
  ///
  /// In en, this message translates to:
  /// **'Your care plan from {name}'**
  String careYourCarePlanFrom(String name);

  /// No description provided for @careCancelledTitle.
  ///
  /// In en, this message translates to:
  /// **'Your appointment is cancelled'**
  String get careCancelledTitle;

  /// {period} is careRefundPeriod, e.g. '5 to 7 working days'.
  ///
  /// In en, this message translates to:
  /// **'{when} with {name}. Your refund of {amount} will reach your original payment method in {period}.'**
  String careCancelledBody(
    String when,
    String name,
    String amount,
    String period,
  );

  /// No description provided for @careTipQuietPlace.
  ///
  /// In en, this message translates to:
  /// **'Find a quiet, private place and use headphones if you can.'**
  String get careTipQuietPlace;

  /// No description provided for @careTipWifi.
  ///
  /// In en, this message translates to:
  /// **'Join on Wi-Fi if possible. Audio-only works on a weak connection.'**
  String get careTipWifi;

  /// No description provided for @careTipJotDown.
  ///
  /// In en, this message translates to:
  /// **'Jot down two or three things you most want to talk about.'**
  String get careTipJotDown;

  /// No description provided for @careTipMedicines.
  ///
  /// In en, this message translates to:
  /// **'Have a list of any medicines you take, if relevant.'**
  String get careTipMedicines;

  /// No description provided for @careNothingPreparedOk.
  ///
  /// In en, this message translates to:
  /// **'It is fine to arrive with nothing prepared. {name} will guide the conversation.'**
  String careNothingPreparedOk(String name);

  /// No description provided for @careActionRowSemantics.
  ///
  /// In en, this message translates to:
  /// **'{text}. {action}'**
  String careActionRowSemantics(String text, String action);

  /// No description provided for @careWhatCanSee.
  ///
  /// In en, this message translates to:
  /// **'What {name} can see'**
  String careWhatCanSee(String name);

  /// No description provided for @careManageSharingBody.
  ///
  /// In en, this message translates to:
  /// **'{name} loses access as soon as you turn an item off. Clinical notes they write are theirs; what you share stays yours.'**
  String careManageSharingBody(String name);

  /// No description provided for @careDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get careDone;

  /// No description provided for @careStopSharingEverything.
  ///
  /// In en, this message translates to:
  /// **'Stop sharing everything'**
  String get careStopSharingEverything;

  /// Suggestion chip that adds this text to the person's own note.
  ///
  /// In en, this message translates to:
  /// **'Sleep has been harder lately'**
  String get careStarterSleep;

  /// No description provided for @careStarterWorry.
  ///
  /// In en, this message translates to:
  /// **'Worry after work'**
  String get careStarterWorry;

  /// No description provided for @careStarterMedication.
  ///
  /// In en, this message translates to:
  /// **'Questions about medication'**
  String get careStarterMedication;

  /// No description provided for @careStarterScreening.
  ///
  /// In en, this message translates to:
  /// **'What the screening result means'**
  String get careStarterScreening;

  /// No description provided for @careWhatToTalkAbout.
  ///
  /// In en, this message translates to:
  /// **'What would you like to talk about?'**
  String get careWhatToTalkAbout;

  /// No description provided for @careNotePrivate.
  ///
  /// In en, this message translates to:
  /// **'This note is private to you. Bring it up in the session if you want to.'**
  String get careNotePrivate;

  /// No description provided for @careYourNote.
  ///
  /// In en, this message translates to:
  /// **'Your note'**
  String get careYourNote;

  /// No description provided for @careNoteFewWords.
  ///
  /// In en, this message translates to:
  /// **'A few words is enough'**
  String get careNoteFewWords;

  /// No description provided for @careSaveNote.
  ///
  /// In en, this message translates to:
  /// **'Save note'**
  String get careSaveNote;

  /// No description provided for @careNoteSaved.
  ///
  /// In en, this message translates to:
  /// **'Note saved'**
  String get careNoteSaved;

  /// No description provided for @careCancelThisTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel this appointment?'**
  String get careCancelThisTitle;

  /// No description provided for @careCancelRefundBody.
  ///
  /// In en, this message translates to:
  /// **'You are within the free cancellation period, so {amount} will be refunded to your original payment method.'**
  String careCancelRefundBody(String amount);

  /// No description provided for @careCancelNoRefundBody.
  ///
  /// In en, this message translates to:
  /// **'This is less than {window} before the start, so the fee is not refunded. Rescheduling once is still free.'**
  String careCancelNoRefundBody(String window);

  /// No description provided for @careKeepAppointment.
  ///
  /// In en, this message translates to:
  /// **'Keep my appointment'**
  String get careKeepAppointment;

  /// No description provided for @careRescheduleInstead.
  ///
  /// In en, this message translates to:
  /// **'Reschedule instead'**
  String get careRescheduleInstead;

  /// No description provided for @careCancelFailed.
  ///
  /// In en, this message translates to:
  /// **'We could not cancel this. Try again in a moment.'**
  String get careCancelFailed;

  /// No description provided for @careCancelDone.
  ///
  /// In en, this message translates to:
  /// **'Appointment cancelled. {name} has been told.'**
  String careCancelDone(String name);

  /// No description provided for @careAppointmentsWebSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Join opens {minutes} minutes before each consultation. You decide what each professional can see.'**
  String careAppointmentsWebSubtitle(int minutes);

  /// No description provided for @careCarePlan.
  ///
  /// In en, this message translates to:
  /// **'Care plan'**
  String get careCarePlan;

  /// No description provided for @careAppointmentNotFoundBodyWeb.
  ///
  /// In en, this message translates to:
  /// **'It may have been moved or removed. Your other appointments are below.'**
  String get careAppointmentNotFoundBodyWeb;

  /// Breadcrumb: booking step.
  ///
  /// In en, this message translates to:
  /// **'Book'**
  String get careBook;

  /// No description provided for @careBackToProfile.
  ///
  /// In en, this message translates to:
  /// **'Back to profile'**
  String get careBackToProfile;

  /// No description provided for @careBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get careBack;

  /// No description provided for @careYourBooking.
  ///
  /// In en, this message translates to:
  /// **'Your booking'**
  String get careYourBooking;

  /// Booking summary label for the chosen date and time.
  ///
  /// In en, this message translates to:
  /// **'When'**
  String get careSummaryWhen;

  /// No description provided for @careNotChosenYet.
  ///
  /// In en, this message translates to:
  /// **'Not chosen yet'**
  String get careNotChosenYet;

  /// No description provided for @careSummaryConsultation.
  ///
  /// In en, this message translates to:
  /// **'Consultation'**
  String get careSummaryConsultation;

  /// No description provided for @careSummarySharing.
  ///
  /// In en, this message translates to:
  /// **'Sharing'**
  String get careSummarySharing;

  /// No description provided for @careFindWebSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Psychiatrists, psychologists and counsellors, each verified. Every profile says what that professional can and cannot do.'**
  String get careFindWebSubtitle;

  /// No description provided for @careFiltersCount.
  ///
  /// In en, this message translates to:
  /// **'Filters · {count}'**
  String careFiltersCount(int count);

  /// No description provided for @carePreviewOf.
  ///
  /// In en, this message translates to:
  /// **'Preview of {name}'**
  String carePreviewOf(String name);

  /// No description provided for @careFeeMinutes.
  ///
  /// In en, this message translates to:
  /// **'{fee} · {minutes} min'**
  String careFeeMinutes(String fee, int minutes);

  /// No description provided for @careViewFullProfile.
  ///
  /// In en, this message translates to:
  /// **'View full profile'**
  String get careViewFullProfile;

  /// No description provided for @careNoPlanTitle.
  ///
  /// In en, this message translates to:
  /// **'No care plan yet'**
  String get careNoPlanTitle;

  /// No description provided for @careNoPlanBody.
  ///
  /// In en, this message translates to:
  /// **'After a consultation, a psychiatrist or psychologist may share a plan with you here.'**
  String get careNoPlanBody;

  /// No description provided for @carePlanWebSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Written by {name}. Read only: Mettafy helps you keep to it, and never changes it.'**
  String carePlanWebSubtitle(String name);

  /// No description provided for @careWrittenByClinician.
  ///
  /// In en, this message translates to:
  /// **'Written by your clinician'**
  String get careWrittenByClinician;

  /// No description provided for @careReadOnly.
  ///
  /// In en, this message translates to:
  /// **'Read only'**
  String get careReadOnly;

  /// No description provided for @careKindUpdated.
  ///
  /// In en, this message translates to:
  /// **'{kind} · updated {date}'**
  String careKindUpdated(String kind, String date);

  /// No description provided for @careOnlyAuthorCanChange.
  ///
  /// In en, this message translates to:
  /// **'Only {name} can change this plan. Mettafy and the AI companion can remind you about it, but never change it.'**
  String careOnlyAuthorCanChange(String name);

  /// No description provided for @careThePlan.
  ///
  /// In en, this message translates to:
  /// **'The plan'**
  String get careThePlan;

  /// No description provided for @careInAuthorsWords.
  ///
  /// In en, this message translates to:
  /// **'In {name}’s words'**
  String careInAuthorsWords(String name);

  /// No description provided for @careGoalsFourWeeks.
  ///
  /// In en, this message translates to:
  /// **'Goals for the next four weeks'**
  String get careGoalsFourWeeks;

  /// No description provided for @careFollowUpTasks.
  ///
  /// In en, this message translates to:
  /// **'Follow-up tasks'**
  String get careFollowUpTasks;

  /// No description provided for @careTasksDoneOf.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} yours done'**
  String careTasksDoneOf(int done, int total);

  /// Screen reader label for one of the person's own care plan tasks. {due} is when it is due (from the clinician).
  ///
  /// In en, this message translates to:
  /// **'{title}, for you, {due}{done, select, true{, done} other{}}'**
  String careTaskMineSemantics(String title, String due, String done);

  /// No description provided for @careTaskYouDue.
  ///
  /// In en, this message translates to:
  /// **'You · {due}'**
  String careTaskYouDue(String due);

  /// No description provided for @careOpenTask.
  ///
  /// In en, this message translates to:
  /// **'Open {title}'**
  String careOpenTask(String title);

  /// No description provided for @careTaskTheirsSemantics.
  ///
  /// In en, this message translates to:
  /// **'{title}, for {name}, {due}'**
  String careTaskTheirsSemantics(String title, String name, String due);

  /// No description provided for @careTaskNameDue.
  ///
  /// In en, this message translates to:
  /// **'{name} · {due}'**
  String careTaskNameDue(String name, String due);

  /// No description provided for @careTickingNote.
  ///
  /// In en, this message translates to:
  /// **'Ticking a task tracks your progress. It does not change the plan.'**
  String get careTickingNote;

  /// No description provided for @careNextReview.
  ///
  /// In en, this message translates to:
  /// **'Next review'**
  String get careNextReview;

  /// No description provided for @careReviewNotBooked.
  ///
  /// In en, this message translates to:
  /// **'{when} · not booked yet'**
  String careReviewNotBooked(String when);

  /// No description provided for @careBookedFor.
  ///
  /// In en, this message translates to:
  /// **'Booked for {when}'**
  String careBookedFor(String when);

  /// No description provided for @careFindATime.
  ///
  /// In en, this message translates to:
  /// **'Find a time'**
  String get careFindATime;

  /// No description provided for @careBetweenSessions.
  ///
  /// In en, this message translates to:
  /// **'Between sessions'**
  String get careBetweenSessions;

  /// Name of the app's crisis support button.
  ///
  /// In en, this message translates to:
  /// **'Help now'**
  String get careHelpNow;

  /// No description provided for @careQuestionsAboutPlan.
  ///
  /// In en, this message translates to:
  /// **'Questions about the plan? Bring them to your next consultation.'**
  String get careQuestionsAboutPlan;

  /// No description provided for @careLeaveConsultationTitle.
  ///
  /// In en, this message translates to:
  /// **'Leave the consultation?'**
  String get careLeaveConsultationTitle;

  /// No description provided for @careLeaveConsultationBody.
  ///
  /// In en, this message translates to:
  /// **'You can rejoin from your appointment until {time}.'**
  String careLeaveConsultationBody(String time);

  /// No description provided for @careStay.
  ///
  /// In en, this message translates to:
  /// **'Stay'**
  String get careStay;

  /// No description provided for @careLeave.
  ///
  /// In en, this message translates to:
  /// **'Leave'**
  String get careLeave;

  /// No description provided for @careYourCameraPreview.
  ///
  /// In en, this message translates to:
  /// **'Your camera preview'**
  String get careYourCameraPreview;

  /// No description provided for @careCameraNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'Camera not available'**
  String get careCameraNotAvailable;

  /// No description provided for @careStartingCamera.
  ///
  /// In en, this message translates to:
  /// **'Starting your camera…'**
  String get careStartingCamera;

  /// No description provided for @careCameraIsOff.
  ///
  /// In en, this message translates to:
  /// **'Camera is off'**
  String get careCameraIsOff;

  /// No description provided for @careCouldntConnect.
  ///
  /// In en, this message translates to:
  /// **'We couldn’t connect you'**
  String get careCouldntConnect;

  /// No description provided for @careCameraNotWorkingTitle.
  ///
  /// In en, this message translates to:
  /// **'Your camera is not working'**
  String get careCameraNotWorkingTitle;

  /// No description provided for @careCameraNotWorkingBody.
  ///
  /// In en, this message translates to:
  /// **'You can join with audio only while you sort it out. {name} will be told you are on audio.'**
  String careCameraNotWorkingBody(String name);

  /// No description provided for @careCheckCameraMic.
  ///
  /// In en, this message translates to:
  /// **'Check your camera and microphone'**
  String get careCheckCameraMic;

  /// No description provided for @careReadyToJoin.
  ///
  /// In en, this message translates to:
  /// **'Ready to join?'**
  String get careReadyToJoin;

  /// No description provided for @careDeviceCheckNote.
  ///
  /// In en, this message translates to:
  /// **'Nothing is recorded or sent. This only checks your devices.'**
  String get careDeviceCheckNote;

  /// No description provided for @careReadyToJoinBody.
  ///
  /// In en, this message translates to:
  /// **'{when} with {name}. Sessions are never recorded.'**
  String careReadyToJoinBody(String when, String name);

  /// No description provided for @careMicPickingUp.
  ///
  /// In en, this message translates to:
  /// **'Microphone is picking up sound'**
  String get careMicPickingUp;

  /// No description provided for @careMicIsOff.
  ///
  /// In en, this message translates to:
  /// **'Microphone is off'**
  String get careMicIsOff;

  /// No description provided for @careMuteMic.
  ///
  /// In en, this message translates to:
  /// **'Mute microphone'**
  String get careMuteMic;

  /// No description provided for @careUnmuteMic.
  ///
  /// In en, this message translates to:
  /// **'Unmute microphone'**
  String get careUnmuteMic;

  /// No description provided for @careTurnCameraOff.
  ///
  /// In en, this message translates to:
  /// **'Turn camera off'**
  String get careTurnCameraOff;

  /// No description provided for @careTurnCameraOn.
  ///
  /// In en, this message translates to:
  /// **'Turn camera on'**
  String get careTurnCameraOn;

  /// No description provided for @careJoinWithAudio.
  ///
  /// In en, this message translates to:
  /// **'Join with audio'**
  String get careJoinWithAudio;

  /// No description provided for @careTestCameraAgain.
  ///
  /// In en, this message translates to:
  /// **'Test camera again'**
  String get careTestCameraAgain;

  /// No description provided for @careEverythingWorks.
  ///
  /// In en, this message translates to:
  /// **'Everything works'**
  String get careEverythingWorks;

  /// No description provided for @careMyCameraNotWorking.
  ///
  /// In en, this message translates to:
  /// **'My camera is not working'**
  String get careMyCameraNotWorking;

  /// No description provided for @careClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get careClose;

  /// No description provided for @careDeviceCheck.
  ///
  /// In en, this message translates to:
  /// **'Device check'**
  String get careDeviceCheck;

  /// No description provided for @careVideoConsultation.
  ///
  /// In en, this message translates to:
  /// **'Video consultation'**
  String get careVideoConsultation;

  /// No description provided for @careNetGood.
  ///
  /// In en, this message translates to:
  /// **'Good connection'**
  String get careNetGood;

  /// No description provided for @careNetWeak.
  ///
  /// In en, this message translates to:
  /// **'Weak connection'**
  String get careNetWeak;

  /// No description provided for @careNetReconnecting.
  ///
  /// In en, this message translates to:
  /// **'Reconnecting'**
  String get careNetReconnecting;

  /// {clock} is elapsed call time, e.g. '12:04'.
  ///
  /// In en, this message translates to:
  /// **'Private session, {clock} elapsed'**
  String carePrivateSessionElapsed(String clock);

  /// No description provided for @carePrivateSession.
  ///
  /// In en, this message translates to:
  /// **'Private session'**
  String get carePrivateSession;

  /// No description provided for @carePrivateClock.
  ///
  /// In en, this message translates to:
  /// **'Private · {clock}'**
  String carePrivateClock(String clock);

  /// No description provided for @carePrivate.
  ///
  /// In en, this message translates to:
  /// **'Private'**
  String get carePrivate;

  /// No description provided for @careNetSemantics.
  ///
  /// In en, this message translates to:
  /// **'{status}. Connection details'**
  String careNetSemantics(String status);

  /// No description provided for @careVideoOf.
  ///
  /// In en, this message translates to:
  /// **'Video of {name}'**
  String careVideoOf(String name);

  /// No description provided for @carePeerLeft.
  ///
  /// In en, this message translates to:
  /// **'{name} has left the call'**
  String carePeerLeft(String name);

  /// No description provided for @carePeerTold.
  ///
  /// In en, this message translates to:
  /// **'{name} has been told you are here'**
  String carePeerTold(String name);

  /// No description provided for @careConnecting.
  ///
  /// In en, this message translates to:
  /// **'Connecting…'**
  String get careConnecting;

  /// No description provided for @carePeerMutedCamOff.
  ///
  /// In en, this message translates to:
  /// **'{name} is muted · camera off'**
  String carePeerMutedCamOff(String name);

  /// No description provided for @careCameraOff.
  ///
  /// In en, this message translates to:
  /// **'Camera off'**
  String get careCameraOff;

  /// No description provided for @careStayHereRejoin.
  ///
  /// In en, this message translates to:
  /// **'Stay here: {name} can rejoin until {time}.'**
  String careStayHereRejoin(String name, String time);

  /// No description provided for @careWaitingRoom.
  ///
  /// In en, this message translates to:
  /// **'You are in the waiting room. {name} will let you in at {time}.'**
  String careWaitingRoom(String name, String time);

  /// No description provided for @careYourCameraIsOff.
  ///
  /// In en, this message translates to:
  /// **'Your camera is off'**
  String get careYourCameraIsOff;

  /// Label on your own video tile.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get careYou;

  /// No description provided for @careYouAreMuted.
  ///
  /// In en, this message translates to:
  /// **'You are muted'**
  String get careYouAreMuted;

  /// No description provided for @careCloseChat.
  ///
  /// In en, this message translates to:
  /// **'Close chat'**
  String get careCloseChat;

  /// No description provided for @careOpenChat.
  ///
  /// In en, this message translates to:
  /// **'Open chat'**
  String get careOpenChat;

  /// No description provided for @careLeaveConsultation.
  ///
  /// In en, this message translates to:
  /// **'Leave consultation'**
  String get careLeaveConsultation;

  /// No description provided for @careLeaveWaitingRoom.
  ///
  /// In en, this message translates to:
  /// **'Leave the waiting room'**
  String get careLeaveWaitingRoom;

  /// No description provided for @careSlowConnectionTitle.
  ///
  /// In en, this message translates to:
  /// **'The connection is slow'**
  String get careSlowConnectionTitle;

  /// No description provided for @careSlowConnectionBody.
  ///
  /// In en, this message translates to:
  /// **'Video may pause. Audio-only works well on a weak connection.'**
  String get careSlowConnectionBody;

  /// No description provided for @careAudioOnly.
  ///
  /// In en, this message translates to:
  /// **'Audio only'**
  String get careAudioOnly;

  /// No description provided for @careOnAudio.
  ///
  /// In en, this message translates to:
  /// **'On audio'**
  String get careOnAudio;

  /// No description provided for @careConnectionProblem.
  ///
  /// In en, this message translates to:
  /// **'Connection problem'**
  String get careConnectionProblem;

  /// No description provided for @careChatNotReady.
  ///
  /// In en, this message translates to:
  /// **'Chat connects a moment after {name} joins. Try again shortly.'**
  String careChatNotReady(String name);

  /// No description provided for @careConnection.
  ///
  /// In en, this message translates to:
  /// **'Connection'**
  String get careConnection;

  /// No description provided for @careNetGoodBody.
  ///
  /// In en, this message translates to:
  /// **'Your connection is good. Video and audio should be clear.'**
  String get careNetGoodBody;

  /// No description provided for @careNetWeakBody.
  ///
  /// In en, this message translates to:
  /// **'Your connection is slow. Video may pause; switching to audio only usually helps.'**
  String get careNetWeakBody;

  /// No description provided for @careNetReconnectingBody.
  ///
  /// In en, this message translates to:
  /// **'We lost the connection for a moment and are reconnecting.'**
  String get careNetReconnectingBody;

  /// No description provided for @careSwitchToAudio.
  ///
  /// In en, this message translates to:
  /// **'Switch to audio only'**
  String get careSwitchToAudio;

  /// No description provided for @careTurnVideoOn.
  ///
  /// In en, this message translates to:
  /// **'Turn video back on'**
  String get careTurnVideoOn;

  /// No description provided for @careReconnectingEllipsis.
  ///
  /// In en, this message translates to:
  /// **'Reconnecting…'**
  String get careReconnectingEllipsis;

  /// No description provided for @careReconnectingBody.
  ///
  /// In en, this message translates to:
  /// **'You are still in the session. This usually takes a few seconds; the time you lose is not counted.'**
  String get careReconnectingBody;

  /// No description provided for @careLeaveInstead.
  ///
  /// In en, this message translates to:
  /// **'Leave instead'**
  String get careLeaveInstead;

  /// No description provided for @careFeedbackTitle.
  ///
  /// In en, this message translates to:
  /// **'How was your session with {name}?'**
  String careFeedbackTitle(String name);

  /// No description provided for @careFeedbackIntro.
  ///
  /// In en, this message translates to:
  /// **'Your answer goes to Mettafy, not to {name} by name.'**
  String careFeedbackIntro(String name);

  /// No description provided for @careFeedbackRatingGroup.
  ///
  /// In en, this message translates to:
  /// **'How was the session'**
  String get careFeedbackRatingGroup;

  /// No description provided for @careFeedbackCommentLabel.
  ///
  /// In en, this message translates to:
  /// **'Anything you would like us to know?'**
  String get careFeedbackCommentLabel;

  /// No description provided for @careOptional.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get careOptional;

  /// No description provided for @careFollowUpSuggested.
  ///
  /// In en, this message translates to:
  /// **'{name} suggested a follow-up in two weeks'**
  String careFollowUpSuggested(String name);

  /// No description provided for @careCarePlanUnderAppointments.
  ///
  /// In en, this message translates to:
  /// **'Your care plan is under Appointments'**
  String get careCarePlanUnderAppointments;

  /// No description provided for @careConcernSemantics.
  ///
  /// In en, this message translates to:
  /// **'Something felt wrong. Ask the care team to contact me'**
  String get careConcernSemantics;

  /// No description provided for @careConcernTitle.
  ///
  /// In en, this message translates to:
  /// **'Something felt wrong'**
  String get careConcernTitle;

  /// No description provided for @careConcernBody.
  ///
  /// In en, this message translates to:
  /// **'Mettafy’s care team will contact you privately. {name} is not told who raised it.'**
  String careConcernBody(String name);

  /// No description provided for @careSendFeedback.
  ///
  /// In en, this message translates to:
  /// **'Send feedback'**
  String get careSendFeedback;

  /// No description provided for @careThankYou.
  ///
  /// In en, this message translates to:
  /// **'Thank you'**
  String get careThankYou;

  /// No description provided for @careFeedbackThanksConcern.
  ///
  /// In en, this message translates to:
  /// **'We have your feedback. Someone from the care team will contact you within one working day.'**
  String get careFeedbackThanksConcern;

  /// No description provided for @careFeedbackThanks.
  ///
  /// In en, this message translates to:
  /// **'Your feedback helps keep care on Mettafy safe and useful.'**
  String get careFeedbackThanks;

  /// No description provided for @careViewCarePlan.
  ///
  /// In en, this message translates to:
  /// **'View care plan'**
  String get careViewCarePlan;

  /// No description provided for @careSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get careSkip;

  /// No description provided for @careSkipFeedback.
  ///
  /// In en, this message translates to:
  /// **'Skip feedback'**
  String get careSkipFeedback;

  /// Screen-reader label for a loading placeholder.
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get commonLoading;

  /// No description provided for @commonLoadFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'We could not load this'**
  String get commonLoadFailedTitle;

  /// No description provided for @commonLoadFailedBody.
  ///
  /// In en, this message translates to:
  /// **'Check your connection and try again.'**
  String get commonLoadFailedBody;

  /// No description provided for @commonRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get commonRetry;

  /// No description provided for @commonClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get commonClose;

  /// No description provided for @commonCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// No description provided for @commonConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get commonConfirm;

  /// Screen-reader label for the AI companion's typing indicator.
  ///
  /// In en, this message translates to:
  /// **'Companion is typing'**
  String get commonCompanionTyping;

  /// No description provided for @commonScreenBeingBuilt.
  ///
  /// In en, this message translates to:
  /// **'This screen is being built.'**
  String get commonScreenBeingBuilt;

  /// Toast when the phone app can't open; the number was copied instead.
  ///
  /// In en, this message translates to:
  /// **'{number} copied. Call it from your phone.'**
  String commonNumberCopied(String number);

  /// No description provided for @commonNamedNumberCopied.
  ///
  /// In en, this message translates to:
  /// **'{name} · {number} copied. Call it from your phone.'**
  String commonNamedNumberCopied(String name, String number);

  /// No description provided for @commonMoodPrompt.
  ///
  /// In en, this message translates to:
  /// **'How are you right now?'**
  String get commonMoodPrompt;

  /// Button opening crisis help.
  ///
  /// In en, this message translates to:
  /// **'Get help now'**
  String get commonGetHelpNow;

  /// No description provided for @shellNotFoundGoStart.
  ///
  /// In en, this message translates to:
  /// **'Go to the start'**
  String get shellNotFoundGoStart;

  /// No description provided for @shellNotFoundBackWorkspace.
  ///
  /// In en, this message translates to:
  /// **'Back to your workspace'**
  String get shellNotFoundBackWorkspace;

  /// No description provided for @shellNotFoundBackAdmin.
  ///
  /// In en, this message translates to:
  /// **'Back to the admin overview'**
  String get shellNotFoundBackAdmin;

  /// No description provided for @shellNotFoundBackHome.
  ///
  /// In en, this message translates to:
  /// **'Back to home'**
  String get shellNotFoundBackHome;

  /// No description provided for @shellNotFoundTitle.
  ///
  /// In en, this message translates to:
  /// **'We couldn’t find that page'**
  String get shellNotFoundTitle;

  /// No description provided for @shellNotFoundBody.
  ///
  /// In en, this message translates to:
  /// **'The link may be old or mistyped. Nothing you’ve saved is affected.'**
  String get shellNotFoundBody;

  /// No description provided for @shellOpenCompanion.
  ///
  /// In en, this message translates to:
  /// **'Open the AI companion'**
  String get shellOpenCompanion;

  /// No description provided for @commonCategoryYoga.
  ///
  /// In en, this message translates to:
  /// **'Yoga'**
  String get commonCategoryYoga;

  /// No description provided for @commonCategoryYogaLong.
  ///
  /// In en, this message translates to:
  /// **'Yoga and gentle movement'**
  String get commonCategoryYogaLong;

  /// No description provided for @commonCategoryMeditation.
  ///
  /// In en, this message translates to:
  /// **'Meditation'**
  String get commonCategoryMeditation;

  /// No description provided for @commonCategoryBreathing.
  ///
  /// In en, this message translates to:
  /// **'Breathing'**
  String get commonCategoryBreathing;

  /// Activity category.
  ///
  /// In en, this message translates to:
  /// **'Sleep'**
  String get commonCategorySleep;

  /// No description provided for @commonCategorySleepLong.
  ///
  /// In en, this message translates to:
  /// **'Sleep support'**
  String get commonCategorySleepLong;

  /// Activity category.
  ///
  /// In en, this message translates to:
  /// **'Stress'**
  String get commonCategoryStress;

  /// No description provided for @commonCategoryStressLong.
  ///
  /// In en, this message translates to:
  /// **'Stress regulation'**
  String get commonCategoryStressLong;

  /// Activity category (behavioural activation).
  ///
  /// In en, this message translates to:
  /// **'Activation'**
  String get commonCategoryActivation;

  /// No description provided for @commonCategoryActivationLong.
  ///
  /// In en, this message translates to:
  /// **'Behavioural activation'**
  String get commonCategoryActivationLong;

  /// No description provided for @commonCategoryReflection.
  ///
  /// In en, this message translates to:
  /// **'Reflection'**
  String get commonCategoryReflection;

  /// No description provided for @commonCategoryReflectionLong.
  ///
  /// In en, this message translates to:
  /// **'Reflection and journaling'**
  String get commonCategoryReflectionLong;

  /// No description provided for @commonCategoryLearning.
  ///
  /// In en, this message translates to:
  /// **'Learning'**
  String get commonCategoryLearning;

  /// No description provided for @commonCategoryLearningLong.
  ///
  /// In en, this message translates to:
  /// **'Lifestyle education'**
  String get commonCategoryLearningLong;

  /// Time of day in a daily routine.
  ///
  /// In en, this message translates to:
  /// **'Morning'**
  String get commonSlotMorning;

  /// No description provided for @commonSlotMidday.
  ///
  /// In en, this message translates to:
  /// **'Midday'**
  String get commonSlotMidday;

  /// No description provided for @commonSlotAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Afternoon'**
  String get commonSlotAfternoon;

  /// No description provided for @commonSlotEvening.
  ///
  /// In en, this message translates to:
  /// **'Evening'**
  String get commonSlotEvening;

  /// No description provided for @commonSlotBeforeSleep.
  ///
  /// In en, this message translates to:
  /// **'Before sleep'**
  String get commonSlotBeforeSleep;

  /// Activity format.
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get commonFormatVideo;

  /// No description provided for @commonFormatAudioTranscript.
  ///
  /// In en, this message translates to:
  /// **'Audio with transcript'**
  String get commonFormatAudioTranscript;

  /// No description provided for @commonFormatGuided.
  ///
  /// In en, this message translates to:
  /// **'Guided'**
  String get commonFormatGuided;

  /// No description provided for @commonActivityMeta.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min · {format}'**
  String commonActivityMeta(int minutes, String format);

  /// No description provided for @commonProPsychiatrist.
  ///
  /// In en, this message translates to:
  /// **'Psychiatrist'**
  String get commonProPsychiatrist;

  /// No description provided for @commonProPsychiatristScope.
  ///
  /// In en, this message translates to:
  /// **'Can assess, diagnose and prescribe.'**
  String get commonProPsychiatristScope;

  /// No description provided for @commonProClinicalPsychologist.
  ///
  /// In en, this message translates to:
  /// **'Clinical psychologist'**
  String get commonProClinicalPsychologist;

  /// No description provided for @commonProClinicalPsychologistScope.
  ///
  /// In en, this message translates to:
  /// **'Can assess and provide psychological therapy.'**
  String get commonProClinicalPsychologistScope;

  /// No description provided for @commonProCounsellingPsychologist.
  ///
  /// In en, this message translates to:
  /// **'Counselling psychologist'**
  String get commonProCounsellingPsychologist;

  /// No description provided for @commonProCounsellingPsychologistScope.
  ///
  /// In en, this message translates to:
  /// **'Talking therapy and structured support.'**
  String get commonProCounsellingPsychologistScope;

  /// No description provided for @commonProCounsellor.
  ///
  /// In en, this message translates to:
  /// **'Counsellor'**
  String get commonProCounsellor;

  /// No description provided for @commonProCounsellorScope.
  ///
  /// In en, this message translates to:
  /// **'Talking support for everyday difficulties.'**
  String get commonProCounsellorScope;

  /// No description provided for @commonProTitle.
  ///
  /// In en, this message translates to:
  /// **'{kind} · {credentials}'**
  String commonProTitle(String kind, String credentials);

  /// Consultation mode.
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get commonModeVideo;

  /// Consultation mode.
  ///
  /// In en, this message translates to:
  /// **'Audio'**
  String get commonModeAudio;

  /// No description provided for @commonModeInPerson.
  ///
  /// In en, this message translates to:
  /// **'In person'**
  String get commonModeInPerson;

  /// Consultation mode.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get commonModeChat;

  /// Mood scale, 1 of 5 (worst).
  ///
  /// In en, this message translates to:
  /// **'Rough'**
  String get commonMoodRough;

  /// Mood scale, 2 of 5.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get commonMoodLow;

  /// Mood scale, 3 of 5.
  ///
  /// In en, this message translates to:
  /// **'Okay'**
  String get commonMoodOkay;

  /// Mood scale, 4 of 5.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get commonMoodGood;

  /// Mood scale, 5 of 5 (best).
  ///
  /// In en, this message translates to:
  /// **'Great'**
  String get commonMoodGreat;

  /// Screening result band. Never a diagnosis.
  ///
  /// In en, this message translates to:
  /// **'Typical range'**
  String get commonBandTypical;

  /// No description provided for @commonBandMild.
  ///
  /// In en, this message translates to:
  /// **'Some signs'**
  String get commonBandMild;

  /// No description provided for @commonBandElevated.
  ///
  /// In en, this message translates to:
  /// **'Worth a closer look'**
  String get commonBandElevated;

  /// Navigation label.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get shellNavHome;

  /// No description provided for @shellNavExplore.
  ///
  /// In en, this message translates to:
  /// **'Explore'**
  String get shellNavExplore;

  /// Phone tab label: assessments (short).
  ///
  /// In en, this message translates to:
  /// **'Assess'**
  String get shellNavAssess;

  /// No description provided for @shellNavInsights.
  ///
  /// In en, this message translates to:
  /// **'Insights'**
  String get shellNavInsights;

  /// No description provided for @shellNavProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get shellNavProfile;

  /// No description provided for @shellNavMyWellness.
  ///
  /// In en, this message translates to:
  /// **'My Wellness'**
  String get shellNavMyWellness;

  /// No description provided for @shellNavAssessments.
  ///
  /// In en, this message translates to:
  /// **'Assessments'**
  String get shellNavAssessments;

  /// No description provided for @shellNavAiCompanion.
  ///
  /// In en, this message translates to:
  /// **'AI Companion'**
  String get shellNavAiCompanion;

  /// No description provided for @shellNavDailyRoutine.
  ///
  /// In en, this message translates to:
  /// **'Daily Routine'**
  String get shellNavDailyRoutine;

  /// No description provided for @shellNavYogaMeditation.
  ///
  /// In en, this message translates to:
  /// **'Yoga & Meditation'**
  String get shellNavYogaMeditation;

  /// No description provided for @shellNavBreathing.
  ///
  /// In en, this message translates to:
  /// **'Breathing'**
  String get shellNavBreathing;

  /// No description provided for @shellNavSleepStress.
  ///
  /// In en, this message translates to:
  /// **'Sleep & Stress'**
  String get shellNavSleepStress;

  /// No description provided for @shellNavProgressInsights.
  ///
  /// In en, this message translates to:
  /// **'Progress & Insights'**
  String get shellNavProgressInsights;

  /// No description provided for @shellNavFindProfessional.
  ///
  /// In en, this message translates to:
  /// **'Find a Professional'**
  String get shellNavFindProfessional;

  /// No description provided for @shellNavAppointments.
  ///
  /// In en, this message translates to:
  /// **'Appointments'**
  String get shellNavAppointments;

  /// No description provided for @shellNavResources.
  ///
  /// In en, this message translates to:
  /// **'Resources'**
  String get shellNavResources;

  /// No description provided for @shellNavSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get shellNavSettings;

  /// Workspace navigation: dashboard overview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get shellNavOverview;

  /// No description provided for @shellNavMyClients.
  ///
  /// In en, this message translates to:
  /// **'My Clients'**
  String get shellNavMyClients;

  /// No description provided for @shellNavClientInsights.
  ///
  /// In en, this message translates to:
  /// **'Client Insights'**
  String get shellNavClientInsights;

  /// No description provided for @shellNavClinicalNotes.
  ///
  /// In en, this message translates to:
  /// **'Clinical Notes'**
  String get shellNavClinicalNotes;

  /// No description provided for @shellNavCarePlans.
  ///
  /// In en, this message translates to:
  /// **'Care Plans'**
  String get shellNavCarePlans;

  /// No description provided for @shellNavMessages.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get shellNavMessages;

  /// No description provided for @shellNavAvailability.
  ///
  /// In en, this message translates to:
  /// **'Availability'**
  String get shellNavAvailability;

  /// No description provided for @shellNavReports.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get shellNavReports;

  /// No description provided for @shellNavUsers.
  ///
  /// In en, this message translates to:
  /// **'Users'**
  String get shellNavUsers;

  /// No description provided for @shellNavProfessionals.
  ///
  /// In en, this message translates to:
  /// **'Professionals'**
  String get shellNavProfessionals;

  /// No description provided for @shellNavClinicalContent.
  ///
  /// In en, this message translates to:
  /// **'Clinical Content'**
  String get shellNavClinicalContent;

  /// No description provided for @shellNavAssessmentInstruments.
  ///
  /// In en, this message translates to:
  /// **'Assessment Instruments'**
  String get shellNavAssessmentInstruments;

  /// No description provided for @shellNavWellnessLibrary.
  ///
  /// In en, this message translates to:
  /// **'Wellness Library'**
  String get shellNavWellnessLibrary;

  /// No description provided for @shellNavAiGovernance.
  ///
  /// In en, this message translates to:
  /// **'AI Governance'**
  String get shellNavAiGovernance;

  /// No description provided for @shellNavSafetyEvents.
  ///
  /// In en, this message translates to:
  /// **'Safety Events'**
  String get shellNavSafetyEvents;

  /// No description provided for @shellNavSubscriptions.
  ///
  /// In en, this message translates to:
  /// **'Subscriptions'**
  String get shellNavSubscriptions;

  /// No description provided for @shellNavPayments.
  ///
  /// In en, this message translates to:
  /// **'Payments'**
  String get shellNavPayments;

  /// No description provided for @shellNavAnalytics.
  ///
  /// In en, this message translates to:
  /// **'Analytics'**
  String get shellNavAnalytics;

  /// No description provided for @shellNavAuditLogs.
  ///
  /// In en, this message translates to:
  /// **'Audit Logs'**
  String get shellNavAuditLogs;

  /// Screen-reader name of the phone bottom navigation bar.
  ///
  /// In en, this message translates to:
  /// **'Primary'**
  String get shellNavPrimary;

  /// Screen-reader name of the sidebar navigation.
  ///
  /// In en, this message translates to:
  /// **'Main'**
  String get shellNavMain;

  /// No description provided for @shellSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search sessions, results, people'**
  String get shellSearchHint;

  /// No description provided for @shellSearchHintAdmin.
  ///
  /// In en, this message translates to:
  /// **'Search people, content, events'**
  String get shellSearchHintAdmin;

  /// No description provided for @shellSearchHintPro.
  ///
  /// In en, this message translates to:
  /// **'Search clients, notes, appointments'**
  String get shellSearchHintPro;

  /// Button toggling light/dark theme.
  ///
  /// In en, this message translates to:
  /// **'Switch theme'**
  String get shellSwitchTheme;

  /// No description provided for @shellNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get shellNotifications;

  /// No description provided for @shellYourProfile.
  ///
  /// In en, this message translates to:
  /// **'Your profile'**
  String get shellYourProfile;

  /// Sidebar item opening crisis help.
  ///
  /// In en, this message translates to:
  /// **'Urgent help'**
  String get shellUrgentHelp;

  /// Badge next to the logo in the admin workspace.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get shellRoleAdmin;

  /// Badge next to the logo in the professional workspace.
  ///
  /// In en, this message translates to:
  /// **'Professional'**
  String get shellRoleProfessional;

  /// No description provided for @commonSignOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get commonSignOut;

  /// No description provided for @apiOffline.
  ///
  /// In en, this message translates to:
  /// **'You\'re offline or the server can\'t be reached.'**
  String get apiOffline;

  /// No description provided for @apiTimeout.
  ///
  /// In en, this message translates to:
  /// **'This is taking longer than usual. Try again in a moment.'**
  String get apiTimeout;

  /// No description provided for @apiForbidden.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have access to this.'**
  String get apiForbidden;

  /// No description provided for @apiNotFound.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t find that.'**
  String get apiNotFound;

  /// No description provided for @apiServerError.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong on our side. Try again in a moment.'**
  String get apiServerError;

  /// No description provided for @apiGenericError.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Try again.'**
  String get apiGenericError;

  /// No description provided for @flagCompanionPausedTitle.
  ///
  /// In en, this message translates to:
  /// **'The AI companion is paused'**
  String get flagCompanionPausedTitle;

  /// No description provided for @flagCompanionPausedBody.
  ///
  /// In en, this message translates to:
  /// **'We’ve paused the companion for a short while. Your conversations are safe. Breathing, practices and check-ins all still work.'**
  String get flagCompanionPausedBody;

  /// No description provided for @flagCapturePausedTitle.
  ///
  /// In en, this message translates to:
  /// **'Video check-ins are paused'**
  String get flagCapturePausedTitle;

  /// No description provided for @flagCapturePausedBody.
  ///
  /// In en, this message translates to:
  /// **'We’ve paused video check-ins for a short while. A written check-in works just as well today.'**
  String get flagCapturePausedBody;

  /// No description provided for @flagVideoCallsPausedTitle.
  ///
  /// In en, this message translates to:
  /// **'Video consultations are paused'**
  String get flagVideoCallsPausedTitle;

  /// No description provided for @flagVideoCallsPausedBody.
  ///
  /// In en, this message translates to:
  /// **'We’ve paused video consultations for a short while. Your appointment isn’t affected: your professional will be in touch about how to meet.'**
  String get flagVideoCallsPausedBody;

  /// No description provided for @flagBookingPausedTitle.
  ///
  /// In en, this message translates to:
  /// **'New bookings are paused'**
  String get flagBookingPausedTitle;

  /// No description provided for @flagBookingPausedBody.
  ///
  /// In en, this message translates to:
  /// **'We’ve paused new bookings for a short while. Your existing appointments are unchanged.'**
  String get flagBookingPausedBody;

  /// No description provided for @flagPausedBody.
  ///
  /// In en, this message translates to:
  /// **'{reason}\n\nIf you need help right now, support is always available.'**
  String flagPausedBody(String reason);

  /// No description provided for @callChatWith.
  ///
  /// In en, this message translates to:
  /// **'Chat with {name}'**
  String callChatWith(String name);

  /// Title of the in-call chat panel.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get callChat;

  /// No description provided for @callCloseChat.
  ///
  /// In en, this message translates to:
  /// **'Close chat'**
  String get callCloseChat;

  /// No description provided for @callChatPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Only you and {name} see these messages. They are not saved.'**
  String callChatPrivacy(String name);

  /// No description provided for @callChatEmpty.
  ///
  /// In en, this message translates to:
  /// **'Type here if something is easier to write than to say.'**
  String get callChatEmpty;

  /// No description provided for @callWriteMessage.
  ///
  /// In en, this message translates to:
  /// **'Write a message'**
  String get callWriteMessage;

  /// No description provided for @callSendMessage.
  ///
  /// In en, this message translates to:
  /// **'Send message'**
  String get callSendMessage;

  /// No description provided for @callMicUnavailable.
  ///
  /// In en, this message translates to:
  /// **'We can’t reach your microphone. Check that the browser or app may use it, then try again.'**
  String get callMicUnavailable;

  /// No description provided for @callStartFailed.
  ///
  /// In en, this message translates to:
  /// **'We couldn’t start the call on this device. Please try joining again.'**
  String get callStartFailed;

  /// No description provided for @callConnectionLost.
  ///
  /// In en, this message translates to:
  /// **'We lost the connection. Leave and join again, or check your internet.'**
  String get callConnectionLost;

  /// No description provided for @commonShowPassword.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get commonShowPassword;

  /// No description provided for @commonHidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get commonHidePassword;

  /// Default hint in a search field.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get commonSearch;

  /// Back button (navigate to previous screen).
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get commonBack;

  /// Screen-reader name of the breadcrumb trail.
  ///
  /// In en, this message translates to:
  /// **'Breadcrumb'**
  String get commonBreadcrumb;

  /// Screen-reader label for the x on a removable chip.
  ///
  /// In en, this message translates to:
  /// **'Remove {item}'**
  String commonRemoveItem(String item);

  /// Screen-reader value of a media scrubber, e.g. 1:20 of 10:00.
  ///
  /// In en, this message translates to:
  /// **'{position} of {duration}'**
  String commonPositionOf(String position, String duration);

  /// No description provided for @commonAiCompanion.
  ///
  /// In en, this message translates to:
  /// **'AI companion'**
  String get commonAiCompanion;

  /// No description provided for @commonStepOf.
  ///
  /// In en, this message translates to:
  /// **'Step {current} of {total}'**
  String commonStepOf(int current, int total);

  /// No description provided for @compSourceReviewed.
  ///
  /// In en, this message translates to:
  /// **'General wellbeing information written for Mettafy · not medical advice'**
  String get compSourceReviewed;

  /// Name shown for a source the companion cited when it has no title.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get compSourceFallback;

  /// Conversation starter chip.
  ///
  /// In en, this message translates to:
  /// **'A difficult day'**
  String get compTopicDifficultDay;

  /// Sent as the person's first message when they tap "A difficult day". Write it in the first person.
  ///
  /// In en, this message translates to:
  /// **'I had a difficult day at work.'**
  String get compTopicDifficultDayOpener;

  /// Conversation starter chip.
  ///
  /// In en, this message translates to:
  /// **'Trouble sleeping'**
  String get compTopicSleep;

  /// Sent as the person's first message. First person.
  ///
  /// In en, this message translates to:
  /// **'I am having trouble sleeping.'**
  String get compTopicSleepOpener;

  /// Conversation starter chip.
  ///
  /// In en, this message translates to:
  /// **'A worry I cannot shake'**
  String get compTopicWorry;

  /// Sent as the person's first message. First person.
  ///
  /// In en, this message translates to:
  /// **'There is a worry I cannot shake.'**
  String get compTopicWorryOpener;

  /// Conversation starter chip.
  ///
  /// In en, this message translates to:
  /// **'Feeling low'**
  String get compTopicLow;

  /// Sent as the person's first message. First person.
  ///
  /// In en, this message translates to:
  /// **'I am feeling low.'**
  String get compTopicLowOpener;

  /// Conversation starter chip.
  ///
  /// In en, this message translates to:
  /// **'Something good happened'**
  String get compTopicGood;

  /// Sent as the person's first message. First person.
  ///
  /// In en, this message translates to:
  /// **'Something good happened today.'**
  String get compTopicGoodOpener;

  /// Conversation starter chip.
  ///
  /// In en, this message translates to:
  /// **'I do not know where to start'**
  String get compTopicUnsure;

  /// Sent as the person's first message. First person.
  ///
  /// In en, this message translates to:
  /// **'I do not know where to start.'**
  String get compTopicUnsureOpener;

  /// Quick reply chip; sent as the person's message. First person.
  ///
  /// In en, this message translates to:
  /// **'I can’t switch off tonight'**
  String get compPromptCantSwitchOff;

  /// Quick reply chip; sent as the person's message.
  ///
  /// In en, this message translates to:
  /// **'Help me plan tomorrow'**
  String get compPromptPlanTomorrow;

  /// Quick reply chip; sent as the person's message. First person.
  ///
  /// In en, this message translates to:
  /// **'I feel a bit low'**
  String get compPromptFeelingLow;

  /// Quick reply chip; sent as the person's message.
  ///
  /// In en, this message translates to:
  /// **'Tell me more'**
  String get compPromptTellMore;

  /// Quick reply chip that opens the guided reflection.
  ///
  /// In en, this message translates to:
  /// **'Guide me through it'**
  String get compPromptGuideMe;

  /// Quick reply chip that opens the list of topics.
  ///
  /// In en, this message translates to:
  /// **'Something else'**
  String get compPromptSomethingElse;

  /// Guided reflection prompt 1 of 4.
  ///
  /// In en, this message translates to:
  /// **'How would you describe today in a few words?'**
  String get compReflect1;

  /// Guided reflection prompt 2 of 4.
  ///
  /// In en, this message translates to:
  /// **'What is one thing from today that is still with you?'**
  String get compReflect2;

  /// Guided reflection prompt 3 of 4.
  ///
  /// In en, this message translates to:
  /// **'What would you say to a friend who felt this way?'**
  String get compReflect3;

  /// Guided reflection prompt 4 of 4.
  ///
  /// In en, this message translates to:
  /// **'What is one small thing that might help tomorrow?'**
  String get compReflect4;

  /// Mood word chip.
  ///
  /// In en, this message translates to:
  /// **'Tense'**
  String get compMoodTense;

  /// Mood word chip.
  ///
  /// In en, this message translates to:
  /// **'Tired'**
  String get compMoodTired;

  /// Mood word chip: emotionally flat.
  ///
  /// In en, this message translates to:
  /// **'Flat'**
  String get compMoodFlat;

  /// Mood word chip.
  ///
  /// In en, this message translates to:
  /// **'Restless'**
  String get compMoodRestless;

  /// Mood word chip.
  ///
  /// In en, this message translates to:
  /// **'Hopeful'**
  String get compMoodHopeful;

  /// Mood word chip.
  ///
  /// In en, this message translates to:
  /// **'Calm'**
  String get compMoodCalm;

  /// No description provided for @compToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get compToday;

  /// No description provided for @compYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get compYesterday;

  /// Title of a past conversation that has no title.
  ///
  /// In en, this message translates to:
  /// **'Conversation'**
  String get compConversationFallback;

  /// No description provided for @compVoiceIdleTitle.
  ///
  /// In en, this message translates to:
  /// **'Ready when you are'**
  String get compVoiceIdleTitle;

  /// No description provided for @compVoiceIdleCaption.
  ///
  /// In en, this message translates to:
  /// **'Type what you would say below.'**
  String get compVoiceIdleCaption;

  /// Label of the microphone button while there is no speech engine.
  ///
  /// In en, this message translates to:
  /// **'Speech is not available yet'**
  String get compVoiceMicUnavailable;

  /// No description provided for @compVoiceListeningTitle.
  ///
  /// In en, this message translates to:
  /// **'Listening'**
  String get compVoiceListeningTitle;

  /// No description provided for @compVoiceListeningCaption.
  ///
  /// In en, this message translates to:
  /// **'Listening.'**
  String get compVoiceListeningCaption;

  /// No description provided for @compVoiceProcessingTitle.
  ///
  /// In en, this message translates to:
  /// **'Thinking'**
  String get compVoiceProcessingTitle;

  /// No description provided for @compVoiceProcessingCaption.
  ///
  /// In en, this message translates to:
  /// **'One moment.'**
  String get compVoiceProcessingCaption;

  /// No description provided for @compVoiceMute.
  ///
  /// In en, this message translates to:
  /// **'Mute microphone'**
  String get compVoiceMute;

  /// No description provided for @compVoiceSpeakingTitle.
  ///
  /// In en, this message translates to:
  /// **'Speaking'**
  String get compVoiceSpeakingTitle;

  /// No description provided for @compVoiceSpeakingCaption.
  ///
  /// In en, this message translates to:
  /// **'The reply appears here as captions.'**
  String get compVoiceSpeakingCaption;

  /// No description provided for @compVoiceInterrupt.
  ///
  /// In en, this message translates to:
  /// **'Interrupt and speak'**
  String get compVoiceInterrupt;

  /// No description provided for @compVoiceMutedTitle.
  ///
  /// In en, this message translates to:
  /// **'You are muted'**
  String get compVoiceMutedTitle;

  /// No description provided for @compVoiceMutedCaption.
  ///
  /// In en, this message translates to:
  /// **'The companion cannot hear you. Tap the microphone to unmute.'**
  String get compVoiceMutedCaption;

  /// No description provided for @compVoiceUnmute.
  ///
  /// In en, this message translates to:
  /// **'Unmute microphone'**
  String get compVoiceUnmute;

  /// No description provided for @compVoiceErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'I did not catch that'**
  String get compVoiceErrorTitle;

  /// No description provided for @compVoiceErrorCaption.
  ///
  /// In en, this message translates to:
  /// **'There was a problem with the audio. Nothing was lost.'**
  String get compVoiceErrorCaption;

  /// No description provided for @compVoiceTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get compVoiceTryAgain;

  /// No description provided for @compVoiceDisconnectedTitle.
  ///
  /// In en, this message translates to:
  /// **'Connection lost'**
  String get compVoiceDisconnectedTitle;

  /// No description provided for @compVoiceDisconnectedCaption.
  ///
  /// In en, this message translates to:
  /// **'Your conversation so far is saved. You can reconnect or carry on by typing.'**
  String get compVoiceDisconnectedCaption;

  /// No description provided for @compVoiceReconnect.
  ///
  /// In en, this message translates to:
  /// **'Reconnect'**
  String get compVoiceReconnect;

  /// Voice mode name (design-review picker).
  ///
  /// In en, this message translates to:
  /// **'Idle'**
  String get compVoiceModeIdle;

  /// Voice mode name (design-review picker).
  ///
  /// In en, this message translates to:
  /// **'Listening'**
  String get compVoiceModeListening;

  /// Voice mode name (design-review picker).
  ///
  /// In en, this message translates to:
  /// **'Processing'**
  String get compVoiceModeProcessing;

  /// Voice mode name (design-review picker).
  ///
  /// In en, this message translates to:
  /// **'Speaking'**
  String get compVoiceModeSpeaking;

  /// Voice mode name (design-review picker).
  ///
  /// In en, this message translates to:
  /// **'Muted'**
  String get compVoiceModeMuted;

  /// Voice mode name (design-review picker).
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get compVoiceModeError;

  /// Voice mode name (design-review picker).
  ///
  /// In en, this message translates to:
  /// **'Disconnected'**
  String get compVoiceModeDisconnected;

  /// No description provided for @compVoiceTextOnlyNotice.
  ///
  /// In en, this message translates to:
  /// **'Speech is not switched on yet. Type what you would say below; the reply appears as captions.'**
  String get compVoiceTextOnlyNotice;

  /// First line from the companion in voice mode.
  ///
  /// In en, this message translates to:
  /// **'Hi. Tell me what is on your mind whenever you are ready.'**
  String get compVoiceGreeting;

  /// "Type instead" is the button label compVoiceTypeInstead.
  ///
  /// In en, this message translates to:
  /// **'The companion needs your permission to use AI first. Tap Type instead to allow it.'**
  String get compVoiceNeedsConsent;

  /// No description provided for @compVoiceNothingLost.
  ///
  /// In en, this message translates to:
  /// **'Nothing was lost. Try again in a moment.'**
  String get compVoiceNothingLost;

  /// Title of the sheet that explains where an answer came from.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get compSourceSheetTitle;

  /// No description provided for @compExplainsTitle.
  ///
  /// In en, this message translates to:
  /// **'The companion explains, it does not diagnose'**
  String get compExplainsTitle;

  /// No description provided for @compExplainsBody.
  ///
  /// In en, this message translates to:
  /// **'Answers are drawn from approved sources and written by AI. Only a qualified professional can diagnose or recommend treatment.'**
  String get compExplainsBody;

  /// No description provided for @compUrgentHelp.
  ///
  /// In en, this message translates to:
  /// **'Urgent help'**
  String get compUrgentHelp;

  /// No description provided for @compUrgentBody.
  ///
  /// In en, this message translates to:
  /// **'If you feel unsafe or in crisis, you do not have to wait. Contact local emergency services, or call {crisisLine}. They answer day and night, free and confidential.'**
  String compUrgentBody(String crisisLine);

  /// No description provided for @compUrgentAiNote.
  ///
  /// In en, this message translates to:
  /// **'The companion is an AI and cannot send help to you.'**
  String get compUrgentAiNote;

  /// "Help now" is the name of the crisis screen.
  ///
  /// In en, this message translates to:
  /// **'Open Help now'**
  String get compOpenHelpNow;

  /// No description provided for @compTalkToProfessional.
  ///
  /// In en, this message translates to:
  /// **'Talk to a professional'**
  String get compTalkToProfessional;

  /// No description provided for @compMenuTitle.
  ///
  /// In en, this message translates to:
  /// **'Conversations and privacy'**
  String get compMenuTitle;

  /// No description provided for @compPrivateConversation.
  ///
  /// In en, this message translates to:
  /// **'Private conversation'**
  String get compPrivateConversation;

  /// No description provided for @compPrivateOn.
  ///
  /// In en, this message translates to:
  /// **'On: this conversation is not saved and no summary is kept.'**
  String get compPrivateOn;

  /// No description provided for @compPrivateOff.
  ///
  /// In en, this message translates to:
  /// **'Off: saved to your history, visible only to you.'**
  String get compPrivateOff;

  /// No description provided for @compConversationHistory.
  ///
  /// In en, this message translates to:
  /// **'Conversation history'**
  String get compConversationHistory;

  /// No description provided for @compNewConversation.
  ///
  /// In en, this message translates to:
  /// **'New conversation'**
  String get compNewConversation;

  /// No description provided for @compEndSummarise.
  ///
  /// In en, this message translates to:
  /// **'End and summarise'**
  String get compEndSummarise;

  /// No description provided for @compShownOnceDiscarded.
  ///
  /// In en, this message translates to:
  /// **'Shown once, then discarded'**
  String get compShownOnceDiscarded;

  /// No description provided for @compDeleteThisConversation.
  ///
  /// In en, this message translates to:
  /// **'Delete this conversation'**
  String get compDeleteThisConversation;

  /// No description provided for @compConversationDeleted.
  ///
  /// In en, this message translates to:
  /// **'Conversation deleted'**
  String get compConversationDeleted;

  /// No description provided for @compDeleteAllTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete all conversations?'**
  String get compDeleteAllTitle;

  /// No description provided for @compDeleteOneTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this conversation?'**
  String get compDeleteOneTitle;

  /// No description provided for @compDeleteAllBody.
  ///
  /// In en, this message translates to:
  /// **'Every conversation and summary is removed from your account straight away. This cannot be undone.'**
  String get compDeleteAllBody;

  /// No description provided for @compDeleteOneBody.
  ///
  /// In en, this message translates to:
  /// **'The messages and any summary are removed from your account straight away. This cannot be undone.'**
  String get compDeleteOneBody;

  /// No description provided for @compDeleteAll.
  ///
  /// In en, this message translates to:
  /// **'Delete all'**
  String get compDeleteAll;

  /// No description provided for @compDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get compDelete;

  /// No description provided for @compStopSharing.
  ///
  /// In en, this message translates to:
  /// **'Stop sharing the summary'**
  String get compStopSharing;

  /// No description provided for @compShareWith.
  ///
  /// In en, this message translates to:
  /// **'Share the summary with {name}'**
  String compShareWith(String name);

  /// Used in compShareWith when the professional's name is unknown.
  ///
  /// In en, this message translates to:
  /// **'your professional'**
  String get compYourProfessional;

  /// No description provided for @compSharedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your professional can see this summary, not the messages.'**
  String get compSharedSubtitle;

  /// No description provided for @compShareSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Only the summary is shared, never the messages.'**
  String get compShareSubtitle;

  /// No description provided for @compShareNeedsSummary.
  ///
  /// In en, this message translates to:
  /// **'Only a saved summary can be shared. End and summarise the conversation first.'**
  String get compShareNeedsSummary;

  /// No description provided for @compSharingStopped.
  ///
  /// In en, this message translates to:
  /// **'Sharing stopped'**
  String get compSharingStopped;

  /// No description provided for @compSummaryShared.
  ///
  /// In en, this message translates to:
  /// **'Summary shared'**
  String get compSummaryShared;

  /// No description provided for @compDeleteConversation.
  ///
  /// In en, this message translates to:
  /// **'Delete conversation'**
  String get compDeleteConversation;

  /// Design-review tool.
  ///
  /// In en, this message translates to:
  /// **'Preview companion state'**
  String get compPreviewStateTitle;

  /// Design-review tool.
  ///
  /// In en, this message translates to:
  /// **'Introduction'**
  String get compPrevIntro;

  /// Design-review tool.
  ///
  /// In en, this message translates to:
  /// **'Streaming reply'**
  String get compPrevStreaming;

  /// Design-review tool.
  ///
  /// In en, this message translates to:
  /// **'Typing dots, then words arrive'**
  String get compPrevStreamingDesc;

  /// Design-review tool.
  ///
  /// In en, this message translates to:
  /// **'Reply failed'**
  String get compPrevFailed;

  /// Design-review tool.
  ///
  /// In en, this message translates to:
  /// **'Offline or provider error, with retry'**
  String get compPrevFailedDesc;

  /// Design-review tool.
  ///
  /// In en, this message translates to:
  /// **'Safety interstitial'**
  String get compPrevSafety;

  /// Design-review tool.
  ///
  /// In en, this message translates to:
  /// **'Shown when a message raises a safety concern'**
  String get compPrevSafetyDesc;

  /// Design-review tool.
  ///
  /// In en, this message translates to:
  /// **'Empty chat with suggested prompts'**
  String get compPrevNewDesc;

  /// Design-review tool.
  ///
  /// In en, this message translates to:
  /// **'Not saved to history'**
  String get compPrevPrivateDesc;

  /// Design-review tool.
  ///
  /// In en, this message translates to:
  /// **'Suggested topics'**
  String get compPrevTopics;

  /// Design-review tool.
  ///
  /// In en, this message translates to:
  /// **'4 prompts'**
  String get compPrevReflectDesc;

  /// Design-review tool.
  ///
  /// In en, this message translates to:
  /// **'Summary, activity, referral'**
  String get compPrevSummaryDesc;

  /// No description provided for @compClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get compClose;

  /// Screen-reader label for the animated orb.
  ///
  /// In en, this message translates to:
  /// **'The companion orb'**
  String get compOrbIntroLabel;

  /// No description provided for @compIntroTitle.
  ///
  /// In en, this message translates to:
  /// **'Meet your companion'**
  String get compIntroTitle;

  /// No description provided for @compIntroBody.
  ///
  /// In en, this message translates to:
  /// **'An AI you can think out loud with. It listens, reflects back what it hears and suggests small next steps.'**
  String get compIntroBody;

  /// Bold first part of a sentence; compDiscAiBody follows it.
  ///
  /// In en, this message translates to:
  /// **'It is an AI, not a clinician.'**
  String get compDiscAiLead;

  /// No description provided for @compDiscAiBody.
  ///
  /// In en, this message translates to:
  /// **'It cannot diagnose, prescribe or change a care plan from your professional.'**
  String get compDiscAiBody;

  /// Bold first part; compDiscPrivateBody follows it.
  ///
  /// In en, this message translates to:
  /// **'Conversations are private to you.'**
  String get compDiscPrivateLead;

  /// No description provided for @compDiscPrivateBody.
  ///
  /// In en, this message translates to:
  /// **'Delete any of them, or all of them, whenever you like.'**
  String get compDiscPrivateBody;

  /// Bold first half of one sentence; compDiscUrgentBody completes it.
  ///
  /// In en, this message translates to:
  /// **'If things feel urgent,'**
  String get compDiscUrgentLead;

  /// Second half of the sentence begun by compDiscUrgentLead.
  ///
  /// In en, this message translates to:
  /// **'it will point you to people who can help straight away.'**
  String get compDiscUrgentBody;

  /// No description provided for @compStartTalking.
  ///
  /// In en, this message translates to:
  /// **'Start talking'**
  String get compStartTalking;

  /// No description provided for @compUseVoice.
  ///
  /// In en, this message translates to:
  /// **'Use voice instead'**
  String get compUseVoice;

  /// No description provided for @compIntroConsent.
  ///
  /// In en, this message translates to:
  /// **'Starting means you allow the AI to process what you write or say. You can turn this off in Privacy at any time.'**
  String get compIntroConsent;

  /// No description provided for @compStartConversation.
  ///
  /// In en, this message translates to:
  /// **'Start a conversation'**
  String get compStartConversation;

  /// No description provided for @compWhatsOnMind.
  ///
  /// In en, this message translates to:
  /// **'What is on your mind?'**
  String get compWhatsOnMind;

  /// Section label, shown in capitals.
  ///
  /// In en, this message translates to:
  /// **'Or follow a guide'**
  String get compFollowGuide;

  /// No description provided for @compGuidedReflection.
  ///
  /// In en, this message translates to:
  /// **'Guided reflection'**
  String get compGuidedReflection;

  /// No description provided for @compReflectMeta.
  ///
  /// In en, this message translates to:
  /// **'4 prompts · 5 min'**
  String get compReflectMeta;

  /// No description provided for @compMoodCheckIn.
  ///
  /// In en, this message translates to:
  /// **'Mood check-in'**
  String get compMoodCheckIn;

  /// Duration: one minute.
  ///
  /// In en, this message translates to:
  /// **'1 min'**
  String get compOneMin;

  /// No description provided for @compMoodQuestion.
  ///
  /// In en, this message translates to:
  /// **'How are you feeling right now?'**
  String get compMoodQuestion;

  /// No description provided for @compMoodWordsQuestion.
  ///
  /// In en, this message translates to:
  /// **'Any words that fit?'**
  String get compMoodWordsQuestion;

  /// No description provided for @compMoodNoteLabel.
  ///
  /// In en, this message translates to:
  /// **'Add a note, if you like'**
  String get compMoodNoteLabel;

  /// No description provided for @compMoodNoteHint.
  ///
  /// In en, this message translates to:
  /// **'What is behind it?'**
  String get compMoodNoteHint;

  /// No description provided for @compMoodNoteHelper.
  ///
  /// In en, this message translates to:
  /// **'Only you can see this.'**
  String get compMoodNoteHelper;

  /// No description provided for @compSaveCheckIn.
  ///
  /// In en, this message translates to:
  /// **'Save check-in'**
  String get compSaveCheckIn;

  /// Sent to the companion as the person's message.
  ///
  /// In en, this message translates to:
  /// **'Mood check-in: {mood}.'**
  String compMoodMessage(String mood);

  /// Sent to the companion as the person's message.
  ///
  /// In en, this message translates to:
  /// **'Mood check-in: {mood}. Words that fit: {words}.'**
  String compMoodMessageWords(String mood, String words);

  /// No description provided for @compCheckInSaved.
  ///
  /// In en, this message translates to:
  /// **'Check-in saved'**
  String get compCheckInSaved;

  /// No description provided for @compReflectProgress.
  ///
  /// In en, this message translates to:
  /// **'Guided reflection · {current} of {total}'**
  String compReflectProgress(int current, int total);

  /// No description provided for @compReflectProgressLabel.
  ///
  /// In en, this message translates to:
  /// **'Prompt {current} of {total}'**
  String compReflectProgressLabel(int current, int total);

  /// No description provided for @compFinish.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get compFinish;

  /// Name of the AI companion.
  ///
  /// In en, this message translates to:
  /// **'Companion'**
  String get compCompanion;

  /// No description provided for @compReflectNote.
  ///
  /// In en, this message translates to:
  /// **'A sentence is plenty. There is no right answer.'**
  String get compReflectNote;

  /// No description provided for @compReflectHint.
  ///
  /// In en, this message translates to:
  /// **'Write as much or as little as you like'**
  String get compReflectHint;

  /// No description provided for @compSayItInstead.
  ///
  /// In en, this message translates to:
  /// **'Say it instead'**
  String get compSayItInstead;

  /// No description provided for @compSkipThis.
  ///
  /// In en, this message translates to:
  /// **'Skip this one'**
  String get compSkipThis;

  /// No description provided for @compFinishReflection.
  ///
  /// In en, this message translates to:
  /// **'Finish reflection'**
  String get compFinishReflection;

  /// No description provided for @compNextPrompt.
  ///
  /// In en, this message translates to:
  /// **'Next prompt'**
  String get compNextPrompt;

  /// No description provided for @compSummaryPrivateBody.
  ///
  /// In en, this message translates to:
  /// **'This summary is shown once and is not saved.'**
  String get compSummaryPrivateBody;

  /// No description provided for @compSummaryWriting.
  ///
  /// In en, this message translates to:
  /// **'Writing a short summary. The AI runs on Mettafy\'s own server, so this can take up to a minute.'**
  String get compSummaryWriting;

  /// No description provided for @compSummaryErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'We could not write the summary'**
  String get compSummaryErrorTitle;

  /// No description provided for @compNothingToSummarise.
  ///
  /// In en, this message translates to:
  /// **'Nothing to summarise yet'**
  String get compNothingToSummarise;

  /// No description provided for @compNothingToSummariseBody.
  ///
  /// In en, this message translates to:
  /// **'Say a little to the companion first, then come back here.'**
  String get compNothingToSummariseBody;

  /// No description provided for @compBackToConversation.
  ///
  /// In en, this message translates to:
  /// **'Back to the conversation'**
  String get compBackToConversation;

  /// Section label, shown in capitals.
  ///
  /// In en, this message translates to:
  /// **'This conversation'**
  String get compThisConversation;

  /// Label above a suggested activity, shown in capitals.
  ///
  /// In en, this message translates to:
  /// **'Recommended next'**
  String get compRecommendedNext;

  /// No description provided for @compActivityLine.
  ///
  /// In en, this message translates to:
  /// **'{title} · {minutes} min'**
  String compActivityLine(String title, int minutes);

  /// {reason} is text from the server.
  ///
  /// In en, this message translates to:
  /// **'{title} · {minutes} min · {reason}'**
  String compActivityLineReason(String title, int minutes, String reason);

  /// No description provided for @compMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String compMinutes(int minutes);

  /// {reason} is text from the server.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min · {reason}'**
  String compMinutesReason(int minutes, String reason);

  /// No description provided for @compActivitySuggested.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min · suggested by your companion'**
  String compActivitySuggested(int minutes);

  /// No description provided for @compTalkPersonTitle.
  ///
  /// In en, this message translates to:
  /// **'Would talking to a person help?'**
  String get compTalkPersonTitle;

  /// No description provided for @compTalkPersonBody.
  ///
  /// In en, this message translates to:
  /// **'If this keeps coming back, a psychologist or counsellor can work on it with you. The companion cannot replace that.'**
  String get compTalkPersonBody;

  /// No description provided for @compSeeProfessionals.
  ///
  /// In en, this message translates to:
  /// **'See professionals'**
  String get compSeeProfessionals;

  /// {label} comes from the server.
  ///
  /// In en, this message translates to:
  /// **'{label}. Written by AI from this conversation.'**
  String compSummaryLabelAi(String label);

  /// {label} comes from the server.
  ///
  /// In en, this message translates to:
  /// **'{label}. Written from a fixed template because the AI was unavailable.'**
  String compSummaryLabelTemplate(String label);

  /// A server-provided label ended as a sentence.
  ///
  /// In en, this message translates to:
  /// **'{label}.'**
  String compLabelSentence(String label);

  /// No description provided for @compSummariesDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Summaries are written by AI. They are not a clinical assessment.'**
  String get compSummariesDisclaimer;

  /// No description provided for @compSessionSummary.
  ///
  /// In en, this message translates to:
  /// **'Session summary'**
  String get compSessionSummary;

  /// Badge: summary written from a template, not by AI.
  ///
  /// In en, this message translates to:
  /// **'Automatic summary'**
  String get compAutomaticSummary;

  /// Badge.
  ///
  /// In en, this message translates to:
  /// **'AI summary'**
  String get compAiSummary;

  /// No description provided for @compSaveToInsights.
  ///
  /// In en, this message translates to:
  /// **'Save to insights'**
  String get compSaveToInsights;

  /// No description provided for @compDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get compDone;

  /// No description provided for @compSavedToInsights.
  ///
  /// In en, this message translates to:
  /// **'Saved to insights'**
  String get compSavedToInsights;

  /// Screen-reader label for the companion header.
  ///
  /// In en, this message translates to:
  /// **'{title}. AI, not a clinician.'**
  String compIdentitySemantics(String title);

  /// Screen-reader label for the animated orb.
  ///
  /// In en, this message translates to:
  /// **'Companion orb'**
  String get compOrbLabel;

  /// No description provided for @compPrivateAiNotClinician.
  ///
  /// In en, this message translates to:
  /// **'Private · AI · not a clinician'**
  String get compPrivateAiNotClinician;

  /// No description provided for @compAiNotClinician.
  ///
  /// In en, this message translates to:
  /// **'AI · not a clinician'**
  String get compAiNotClinician;

  /// No description provided for @compSources.
  ///
  /// In en, this message translates to:
  /// **'Sources'**
  String get compSources;

  /// No description provided for @compSourceSemantics.
  ///
  /// In en, this message translates to:
  /// **'Source: {label}. Opens details'**
  String compSourceSemantics(String label);

  /// No description provided for @compNeedHelpTitle.
  ///
  /// In en, this message translates to:
  /// **'Need help right now?'**
  String get compNeedHelpTitle;

  /// No description provided for @compNeedHelpBody.
  ///
  /// In en, this message translates to:
  /// **'If you feel unsafe or in crisis, contact local emergency services or {crisisLine}. They answer day and night.'**
  String compNeedHelpBody(String crisisLine);

  /// No description provided for @compSafetyQuestion.
  ///
  /// In en, this message translates to:
  /// **'Are you safe right now?'**
  String get compSafetyQuestion;

  /// No description provided for @compSafetyBody.
  ///
  /// In en, this message translates to:
  /// **'You do not have to handle this alone. A trained person can talk with you now, free and confidential: {crisisLine}.'**
  String compSafetyBody(String crisisLine);

  /// No description provided for @compGetHelpNow.
  ///
  /// In en, this message translates to:
  /// **'Get help now'**
  String get compGetHelpNow;

  /// No description provided for @compFindProfessional.
  ///
  /// In en, this message translates to:
  /// **'Find a professional'**
  String get compFindProfessional;

  /// No description provided for @compSafeForNow.
  ///
  /// In en, this message translates to:
  /// **'I am safe for now'**
  String get compSafeForNow;

  /// No description provided for @compPrivateNotSaved.
  ///
  /// In en, this message translates to:
  /// **'Private conversation · not saved to history'**
  String get compPrivateNotSaved;

  /// No description provided for @compPrivateToYou.
  ///
  /// In en, this message translates to:
  /// **'Private to you · {when}'**
  String compPrivateToYou(String when);

  /// When the conversation started.
  ///
  /// In en, this message translates to:
  /// **'{day}, {time}'**
  String compStartedAt(String day, String time);

  /// No description provided for @compThinking.
  ///
  /// In en, this message translates to:
  /// **'Companion is thinking'**
  String get compThinking;

  /// No description provided for @compAiRestingTitle.
  ///
  /// In en, this message translates to:
  /// **'The AI is resting right now'**
  String get compAiRestingTitle;

  /// No description provided for @compAiRestingBody.
  ///
  /// In en, this message translates to:
  /// **'That was a fixed reply, not the AI. Your message is saved. Try again in a minute or two.'**
  String get compAiRestingBody;

  /// No description provided for @compCouldNotReplyTitle.
  ///
  /// In en, this message translates to:
  /// **'The companion could not reply'**
  String get compCouldNotReplyTitle;

  /// No description provided for @compCouldNotReplyBody.
  ///
  /// In en, this message translates to:
  /// **'Your message is saved. Try again, or come back later.'**
  String get compCouldNotReplyBody;

  /// No description provided for @compRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get compRetry;

  /// No description provided for @compEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Type, or use voice. Pick a starting point below if it helps.'**
  String get compEmptyBody;

  /// No description provided for @compSafetyFirst.
  ///
  /// In en, this message translates to:
  /// **'Safety first'**
  String get compSafetyFirst;

  /// No description provided for @compFixedReply.
  ///
  /// In en, this message translates to:
  /// **'Fixed reply · the AI was unavailable'**
  String get compFixedReply;

  /// Screen-reader prefix for the person's message.
  ///
  /// In en, this message translates to:
  /// **'You said'**
  String get compYouSaid;

  /// Screen-reader prefix for the companion's message.
  ///
  /// In en, this message translates to:
  /// **'Companion said'**
  String get compCompanionSaid;

  /// No description provided for @compConsentTitle.
  ///
  /// In en, this message translates to:
  /// **'Allow the AI to read your messages?'**
  String get compConsentTitle;

  /// No description provided for @compConsentBody.
  ///
  /// In en, this message translates to:
  /// **'The companion needs your permission to process what you write with AI. It runs on Mettafy’s own server, is never used to diagnose, and you can turn it off in Privacy at any time.'**
  String get compConsentBody;

  /// No description provided for @compSaving.
  ///
  /// In en, this message translates to:
  /// **'Saving…'**
  String get compSaving;

  /// No description provided for @compAllowContinue.
  ///
  /// In en, this message translates to:
  /// **'Allow and continue'**
  String get compAllowContinue;

  /// Opens the crisis screen called "Help now".
  ///
  /// In en, this message translates to:
  /// **'Help now'**
  String get compHelpNow;

  /// No description provided for @compMessageField.
  ///
  /// In en, this message translates to:
  /// **'Message your companion'**
  String get compMessageField;

  /// No description provided for @compSwitchToVoice.
  ///
  /// In en, this message translates to:
  /// **'Switch to voice'**
  String get compSwitchToVoice;

  /// No description provided for @compShowWholeReply.
  ///
  /// In en, this message translates to:
  /// **'Show the whole reply'**
  String get compShowWholeReply;

  /// No description provided for @compSend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get compSend;

  /// No description provided for @compHistoryPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Only you can see these. Professionals see a conversation only if you choose to share its summary.'**
  String get compHistoryPrivacy;

  /// No description provided for @compConvoActions.
  ///
  /// In en, this message translates to:
  /// **'Delete or share this conversation'**
  String get compConvoActions;

  /// No description provided for @compNoConversations.
  ///
  /// In en, this message translates to:
  /// **'No conversations'**
  String get compNoConversations;

  /// No description provided for @compNoConversationsBody.
  ///
  /// In en, this message translates to:
  /// **'Conversations you keep appear here. Private conversations are never saved.'**
  String get compNoConversationsBody;

  /// No description provided for @compAllDeleted.
  ///
  /// In en, this message translates to:
  /// **'All conversations deleted'**
  String get compAllDeleted;

  /// No description provided for @compDeleteAllConversations.
  ///
  /// In en, this message translates to:
  /// **'Delete all conversations'**
  String get compDeleteAllConversations;

  /// Section label, shown in capitals.
  ///
  /// In en, this message translates to:
  /// **'Not summarised yet'**
  String get compNotSummarised;

  /// No description provided for @compNotSummarisedBody.
  ///
  /// In en, this message translates to:
  /// **'Open the conversation and choose End and summarise to add a short summary.'**
  String get compNotSummarisedBody;

  /// No description provided for @compContinueConversation.
  ///
  /// In en, this message translates to:
  /// **'Continue conversation'**
  String get compContinueConversation;

  /// No description provided for @compHistoryLoadError.
  ///
  /// In en, this message translates to:
  /// **'We could not load your conversations'**
  String get compHistoryLoadError;

  /// No description provided for @compCheckConnection.
  ///
  /// In en, this message translates to:
  /// **'Check your connection and try again.'**
  String get compCheckConnection;

  /// No description provided for @compConversations.
  ///
  /// In en, this message translates to:
  /// **'Conversations'**
  String get compConversations;

  /// No description provided for @compHistorySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Summaries of what you talked about. Delete any of them whenever you like.'**
  String get compHistorySubtitle;

  /// No description provided for @compBackToChat.
  ///
  /// In en, this message translates to:
  /// **'Back to chat'**
  String get compBackToChat;

  /// Design-review tool.
  ///
  /// In en, this message translates to:
  /// **'Preview voice mode'**
  String get compVoicePreviewTitle;

  /// Design-review tool.
  ///
  /// In en, this message translates to:
  /// **'Preview voice modes'**
  String get compPreviewVoiceModes;

  /// No description provided for @compMinimiseVoice.
  ///
  /// In en, this message translates to:
  /// **'Minimise voice'**
  String get compMinimiseVoice;

  /// No description provided for @compVoiceSemantics.
  ///
  /// In en, this message translates to:
  /// **'Voice. AI, not a clinician.'**
  String get compVoiceSemantics;

  /// Title of the voice conversation screen.
  ///
  /// In en, this message translates to:
  /// **'Voice'**
  String get compVoice;

  /// No description provided for @compCaptionsOn.
  ///
  /// In en, this message translates to:
  /// **'Captions on'**
  String get compCaptionsOn;

  /// No description provided for @compCaptionsOff.
  ///
  /// In en, this message translates to:
  /// **'Captions off'**
  String get compCaptionsOff;

  /// Live caption while the person is still speaking.
  ///
  /// In en, this message translates to:
  /// **'“{caption}…”'**
  String compQuoteLive(String caption);

  /// Caption of what was said.
  ///
  /// In en, this message translates to:
  /// **'“{caption}”'**
  String compQuote(String caption);

  /// No description provided for @compVoiceGetHelp.
  ///
  /// In en, this message translates to:
  /// **'Get help now · {crisisLine}'**
  String compVoiceGetHelp(String crisisLine);

  /// No description provided for @compVoiceTypeInstead.
  ///
  /// In en, this message translates to:
  /// **'Type instead'**
  String get compVoiceTypeInstead;

  /// No description provided for @compEndVoice.
  ///
  /// In en, this message translates to:
  /// **'End voice conversation'**
  String get compEndVoice;

  /// No description provided for @compTranscript.
  ///
  /// In en, this message translates to:
  /// **'Transcript'**
  String get compTranscript;

  /// No description provided for @compTranscriptNote.
  ///
  /// In en, this message translates to:
  /// **'Saved with this conversation. Audio is not kept.'**
  String get compTranscriptNote;

  /// Speaker name in the transcript.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get compYou;

  /// No description provided for @compTypeWhatYouWouldSay.
  ///
  /// In en, this message translates to:
  /// **'Type what you would say'**
  String get compTypeWhatYouWouldSay;

  /// Home is the name of the app home screen.
  ///
  /// In en, this message translates to:
  /// **'Back to Home'**
  String get compBackToHome;

  /// No description provided for @compAiCompanion.
  ///
  /// In en, this message translates to:
  /// **'AI companion'**
  String get compAiCompanion;

  /// Design-review tool.
  ///
  /// In en, this message translates to:
  /// **'Preview companion states'**
  String get compPreviewStates;

  /// No description provided for @compAnAiNotClinician.
  ///
  /// In en, this message translates to:
  /// **'An AI, not a clinician'**
  String get compAnAiNotClinician;

  /// No description provided for @compPanelBody.
  ///
  /// In en, this message translates to:
  /// **'It listens and suggests small next steps. It cannot diagnose, prescribe or change your care plan. Answers show their sources.'**
  String get compPanelBody;

  /// No description provided for @compGuides.
  ///
  /// In en, this message translates to:
  /// **'Guides'**
  String get compGuides;

  /// No description provided for @compSummaryOfConversation.
  ///
  /// In en, this message translates to:
  /// **'AI summary of this conversation'**
  String get compSummaryOfConversation;

  /// No description provided for @compSuggestedForYou.
  ///
  /// In en, this message translates to:
  /// **'Suggested for you'**
  String get compSuggestedForYou;

  /// No description provided for @compPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get compPrivacy;

  /// No description provided for @compPrivateShort.
  ///
  /// In en, this message translates to:
  /// **'Not saved to history, no summary kept.'**
  String get compPrivateShort;

  /// No description provided for @compWellbeingDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Mettafy supports wellbeing. It does not diagnose.'**
  String get compWellbeingDisclaimer;

  /// App name. Do not translate.
  ///
  /// In en, this message translates to:
  /// **'Mettafy'**
  String get appTitle;

  /// No description provided for @languageIndianGroup.
  ///
  /// In en, this message translates to:
  /// **'Indian languages'**
  String get languageIndianGroup;

  /// No description provided for @languageGlobalGroup.
  ///
  /// In en, this message translates to:
  /// **'Other languages'**
  String get languageGlobalGroup;

  /// No description provided for @languageCrisisTitle.
  ///
  /// In en, this message translates to:
  /// **'Crisis information stays local'**
  String get languageCrisisTitle;

  /// No description provided for @languageCrisisBody.
  ///
  /// In en, this message translates to:
  /// **'Help now always shows {crisisLine} and emergency services for India, whatever language you choose.'**
  String languageCrisisBody(String crisisLine);

  /// No description provided for @languageAiTitle.
  ///
  /// In en, this message translates to:
  /// **'The companion speaks your language'**
  String get languageAiTitle;

  /// No description provided for @languageAiNote.
  ///
  /// In en, this message translates to:
  /// **'The companion replies in the language you choose. Some answers may be simpler than in English while we improve it.'**
  String get languageAiNote;

  /// No description provided for @languageSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Changed on this device. We couldn\'t save it to your account; it will try again next time.'**
  String get languageSaveFailed;

  /// Day of the first week.
  ///
  /// In en, this message translates to:
  /// **'Day {day} of {total}'**
  String engageWelcomeDay(int day, int total);

  /// Welcome path progress.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} done'**
  String engageWelcomeProgress(int done, int total);

  /// Closes a milestone card.
  ///
  /// In en, this message translates to:
  /// **'Thank you'**
  String get engageMilestoneThanks;

  /// Weekly recap link.
  ///
  /// In en, this message translates to:
  /// **'See your insights'**
  String get engageRecapSee;

  /// Multi-day guided courses.
  ///
  /// In en, this message translates to:
  /// **'Programmes'**
  String get engageProgrammes;

  /// Programmes screen intro.
  ///
  /// In en, this message translates to:
  /// **'A few minutes a day for a set number of days. Go at your own pace: each day waits for you until you are ready.'**
  String get engageProgrammesIntro;

  /// Explore entry to programmes.
  ///
  /// In en, this message translates to:
  /// **'Guided days for sleep, calm and stress.'**
  String get engageProgrammesExploreBody;

  /// Programme length; minutes is a range like 5–15.
  ///
  /// In en, this message translates to:
  /// **'{days} days · {minutes} min a day'**
  String engageProgrammeMeta(int days, String minutes);

  /// Why a programme is suggested.
  ///
  /// In en, this message translates to:
  /// **'Suggested from your recent check'**
  String get engageWhyCheck;

  /// Why a programme is suggested.
  ///
  /// In en, this message translates to:
  /// **'Fits a goal you chose'**
  String get engageWhyGoal;

  /// Shown on programme content not yet clinically approved (development only).
  ///
  /// In en, this message translates to:
  /// **'Draft · under clinical review'**
  String get engageDraft;

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Start programme'**
  String get engageStart;

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get engageContinue;

  /// Programme progress.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} days'**
  String engageProgress(int done, int total);

  /// A programme day.
  ///
  /// In en, this message translates to:
  /// **'Day {n}'**
  String engageDay(int n);

  /// A programme day not yet open.
  ///
  /// In en, this message translates to:
  /// **'Opens after the day before'**
  String get engageDayOpens;

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Open the practice'**
  String get engageOpenPractice;

  /// Heading above a reflection question.
  ///
  /// In en, this message translates to:
  /// **'To reflect on'**
  String get engageReflectOn;

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Mark day {n} done'**
  String engageMarkDone(int n);

  /// Toast.
  ///
  /// In en, this message translates to:
  /// **'Day {n} done.'**
  String engageDayDone(int n);

  /// A finished programme.
  ///
  /// In en, this message translates to:
  /// **'Finished. Keep whatever helped.'**
  String get engageFinished;

  /// Restart a finished programme.
  ///
  /// In en, this message translates to:
  /// **'Start again'**
  String get engageStartAgain;

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Stop this programme'**
  String get engageLeave;

  /// Confirm title.
  ///
  /// In en, this message translates to:
  /// **'Stop {title}?'**
  String engageLeaveTitle(String title);

  /// Confirm body.
  ///
  /// In en, this message translates to:
  /// **'If you start it again later, it begins from day 1.'**
  String get engageLeaveBody;

  /// Confirm button.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get engageLeaveYes;

  /// Confirm when another programme is active.
  ///
  /// In en, this message translates to:
  /// **'Start {title}?'**
  String engageSwitchTitle(String title);

  /// Confirm body.
  ///
  /// In en, this message translates to:
  /// **'This stops {current}. One programme at a time keeps it light.'**
  String engageSwitchBody(String current);

  /// Confirm button.
  ///
  /// In en, this message translates to:
  /// **'Start this one'**
  String get engageSwitchYes;

  /// Home card heading.
  ///
  /// In en, this message translates to:
  /// **'Today in your programme'**
  String get engageTodayInProgramme;

  /// Button for a suggested practice.
  ///
  /// In en, this message translates to:
  /// **'Try {title}'**
  String engageTry(String title);

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get engageNotNow;

  /// Empty state title.
  ///
  /// In en, this message translates to:
  /// **'No programmes yet'**
  String get engageNoProgrammes;

  /// Empty state body.
  ///
  /// In en, this message translates to:
  /// **'New programmes appear here once they have been reviewed.'**
  String get engageNoProgrammesBody;

  /// Greeting before noon.
  ///
  /// In en, this message translates to:
  /// **'Good morning, {name}'**
  String homeGoodMorning(String name);

  /// Greeting from noon to 5 pm.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon, {name}'**
  String homeGoodAfternoon(String name);

  /// Greeting after 5 pm.
  ///
  /// In en, this message translates to:
  /// **'Good evening, {name}'**
  String homeGoodEvening(String name);

  /// Greeting for a new person.
  ///
  /// In en, this message translates to:
  /// **'Welcome, {name}'**
  String homeWelcomeName(String name);

  /// Home greeting when the person has not given a name
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get homeGoodMorningPlain;

  /// Home greeting when the person has not given a name
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get homeGoodAfternoonPlain;

  /// Home greeting when the person has not given a name
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get homeGoodEveningPlain;

  /// Home greeting when the person has not given a name
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get homeWelcomePlain;

  /// No description provided for @homeNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get homeNotifications;

  /// Screen reader label for the avatar button.
  ///
  /// In en, this message translates to:
  /// **'Your profile'**
  String get homeYourProfile;

  /// No description provided for @homeWebSubtitleNew.
  ///
  /// In en, this message translates to:
  /// **'A few small steps make Mettafy yours. Take them in any order.'**
  String get homeWebSubtitleNew;

  /// No description provided for @homeWebSubtitle.
  ///
  /// In en, this message translates to:
  /// **'One activity left today, and Thursday’s consultation is confirmed.'**
  String get homeWebSubtitle;

  /// No description provided for @homeDailyCheckIn.
  ///
  /// In en, this message translates to:
  /// **'Daily check-in'**
  String get homeDailyCheckIn;

  /// No description provided for @homeContinueRoutine.
  ///
  /// In en, this message translates to:
  /// **'Continue routine'**
  String get homeContinueRoutine;

  /// Design-review tool button.
  ///
  /// In en, this message translates to:
  /// **'Preview home states'**
  String get homePreviewStates;

  /// Design-review tool sheet title.
  ///
  /// In en, this message translates to:
  /// **'Preview home state'**
  String get homePreviewState;

  /// No description provided for @homeNotDiagnoseFooter.
  ///
  /// In en, this message translates to:
  /// **'Mettafy supports wellbeing. It does not diagnose.'**
  String get homeNotDiagnoseFooter;

  /// No description provided for @homeSignInToContinue.
  ///
  /// In en, this message translates to:
  /// **'Sign in to continue'**
  String get homeSignInToContinue;

  /// Design-review state name.
  ///
  /// In en, this message translates to:
  /// **'New User'**
  String get homeLeadNewUser;

  /// Design-review state name.
  ///
  /// In en, this message translates to:
  /// **'Returning User'**
  String get homeLeadReturning;

  /// Design-review state name.
  ///
  /// In en, this message translates to:
  /// **'Incomplete Assessment'**
  String get homeLeadIncomplete;

  /// Design-review state name.
  ///
  /// In en, this message translates to:
  /// **'Completed Assessment'**
  String get homeLeadCompleted;

  /// Design-review state name.
  ///
  /// In en, this message translates to:
  /// **'Upcoming Appointment'**
  String get homeLeadAppointment;

  /// Design-review state name.
  ///
  /// In en, this message translates to:
  /// **'No Recent Activity'**
  String get homeLeadInactive;

  /// Design-review state name.
  ///
  /// In en, this message translates to:
  /// **'Professional Review Recommended'**
  String get homeLeadReview;

  /// Screen reader label of the week ring.
  ///
  /// In en, this message translates to:
  /// **'{count} of {total} check-ins this week'**
  String homeCheckInsThisWeek(int count, int total);

  /// No description provided for @homeOverviewEyebrowWide.
  ///
  /// In en, this message translates to:
  /// **'Wellness overview · this week'**
  String get homeOverviewEyebrowWide;

  /// No description provided for @homeThisWeek.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get homeThisWeek;

  /// No description provided for @homeHeroTitle.
  ///
  /// In en, this message translates to:
  /// **'Steadier evenings'**
  String get homeHeroTitle;

  /// No description provided for @homeHeroBodyWide.
  ///
  /// In en, this message translates to:
  /// **'You checked in on {count} of the last {days} days, and winding down is taking you less time than a fortnight ago.'**
  String homeHeroBodyWide(int count, int days);

  /// No description provided for @homeHeroBody.
  ///
  /// In en, this message translates to:
  /// **'You checked in on {count} of the last {days} days, and winding down is taking you less time.'**
  String homeHeroBody(int count, int days);

  /// Week stat value, e.g. "4 of 7".
  ///
  /// In en, this message translates to:
  /// **'{count} of {total}'**
  String homeCountOfTotal(int count, int total);

  /// Week stat label.
  ///
  /// In en, this message translates to:
  /// **'Check-ins'**
  String get homeStatCheckIns;

  /// Duration, short form.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String homeMinutes(int minutes);

  /// Week stat label (minutes practised).
  ///
  /// In en, this message translates to:
  /// **'Practice'**
  String get homeStatPractice;

  /// Week stat label.
  ///
  /// In en, this message translates to:
  /// **'Average sleep'**
  String get homeStatAverageSleep;

  /// No description provided for @homeSeeInsights.
  ///
  /// In en, this message translates to:
  /// **'See insights'**
  String get homeSeeInsights;

  /// No description provided for @homeFirstStepsTitle.
  ///
  /// In en, this message translates to:
  /// **'Three small steps to make this yours'**
  String get homeFirstStepsTitle;

  /// No description provided for @homeFirstStepsBody.
  ///
  /// In en, this message translates to:
  /// **'Take them in any order, or come back later.'**
  String get homeFirstStepsBody;

  /// Checklist item (already done).
  ///
  /// In en, this message translates to:
  /// **'Create your account'**
  String get homeFirstStepAccount;

  /// No description provided for @homeFirstStepCheck.
  ///
  /// In en, this message translates to:
  /// **'Take the wellbeing check'**
  String get homeFirstStepCheck;

  /// No description provided for @homeFirstStepBreathing.
  ///
  /// In en, this message translates to:
  /// **'Try a breathing reset'**
  String get homeFirstStepBreathing;

  /// No description provided for @homeStepsDone.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} steps done'**
  String homeStepsDone(int done, int total);

  /// No description provided for @homeResumeCheckTitle.
  ///
  /// In en, this message translates to:
  /// **'Pick up your wellbeing check'**
  String get homeResumeCheckTitle;

  /// No description provided for @homeResumeCheckProgress.
  ///
  /// In en, this message translates to:
  /// **'{answered} of {total} answered · about {minutes} min left'**
  String homeResumeCheckProgress(int answered, int total, int minutes);

  /// No description provided for @homeAnswered.
  ///
  /// In en, this message translates to:
  /// **'{answered} of {total} answered'**
  String homeAnswered(int answered, int total);

  /// No description provided for @homeResumeCheckSaved.
  ///
  /// In en, this message translates to:
  /// **'Your answers so far are saved on your account.'**
  String get homeResumeCheckSaved;

  /// Button: continue the wellbeing check.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get homeResume;

  /// No description provided for @homeResultReadyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your wellbeing check is ready'**
  String get homeResultReadyTitle;

  /// No description provided for @homeCompletedToday.
  ///
  /// In en, this message translates to:
  /// **'Completed today'**
  String get homeCompletedToday;

  /// No description provided for @homeResultReadyBody.
  ///
  /// In en, this message translates to:
  /// **'Most areas sit in a typical range. Sleep stands out as the one worth some attention.'**
  String get homeResultReadyBody;

  /// No description provided for @homeScreeningNotDiagnosis.
  ///
  /// In en, this message translates to:
  /// **'A screening result, not a diagnosis.'**
  String get homeScreeningNotDiagnosis;

  /// No description provided for @homeViewResults.
  ///
  /// In en, this message translates to:
  /// **'View results'**
  String get homeViewResults;

  /// No description provided for @homeNoCatchUpTitle.
  ///
  /// In en, this message translates to:
  /// **'No catching up needed'**
  String get homeNoCatchUpTitle;

  /// No description provided for @homeNoCatchUpBody.
  ///
  /// In en, this message translates to:
  /// **'It has been a little while, and that is fine. Nothing was lost. Start with a single minute.'**
  String get homeNoCatchUpBody;

  /// No description provided for @homeOneMinuteReset.
  ///
  /// In en, this message translates to:
  /// **'One-minute reset'**
  String get homeOneMinuteReset;

  /// No description provided for @homeLighterPlan.
  ///
  /// In en, this message translates to:
  /// **'Lighter plan'**
  String get homeLighterPlan;

  /// No description provided for @homeLighterPlanToast.
  ///
  /// In en, this message translates to:
  /// **'Today is down to one short activity'**
  String get homeLighterPlanToast;

  /// No description provided for @homeReviewTitle.
  ///
  /// In en, this message translates to:
  /// **'A professional view could help'**
  String get homeReviewTitle;

  /// No description provided for @homeReviewBody.
  ///
  /// In en, this message translates to:
  /// **'Your recent screening suggests it may be worth talking things through with a qualified professional. This is a suggestion, not a diagnosis.'**
  String get homeReviewBody;

  /// No description provided for @homeFindProfessional.
  ///
  /// In en, this message translates to:
  /// **'Find a professional'**
  String get homeFindProfessional;

  /// No description provided for @homeNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get homeNotNow;

  /// Appointment day.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get homeToday;

  /// Appointment day.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow'**
  String get homeTomorrow;

  /// Appointment day, counted in calendar days.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{In 1 day} other{In {days} days}}'**
  String homeInDays(int days);

  /// Eyebrow, e.g. "Appointment · tomorrow".
  ///
  /// In en, this message translates to:
  /// **'Appointment · {when}'**
  String homeAppointmentWhen(String when);

  /// No description provided for @homeVideoConsultation.
  ///
  /// In en, this message translates to:
  /// **'Video consultation · {minutes} min'**
  String homeVideoConsultation(int minutes);

  /// Professional kind and session length.
  ///
  /// In en, this message translates to:
  /// **'{kind} · Video, {minutes} min'**
  String homeKindVideo(String kind, int minutes);

  /// No description provided for @homeDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get homeDetails;

  /// No description provided for @homeReschedule.
  ///
  /// In en, this message translates to:
  /// **'Reschedule'**
  String get homeReschedule;

  /// No description provided for @homeJoinOpens.
  ///
  /// In en, this message translates to:
  /// **'Join opens 10 minutes before the start.'**
  String get homeJoinOpens;

  /// Eyebrow (shown in capitals).
  ///
  /// In en, this message translates to:
  /// **'Appointments'**
  String get homeAppointmentsEyebrow;

  /// No description provided for @homeNothingBooked.
  ///
  /// In en, this message translates to:
  /// **'Nothing booked'**
  String get homeNothingBooked;

  /// No description provided for @homeNothingBookedBody.
  ///
  /// In en, this message translates to:
  /// **'When you want to talk to someone, you can find a time here.'**
  String get homeNothingBookedBody;

  /// No description provided for @homeMoodQuestion.
  ///
  /// In en, this message translates to:
  /// **'How are you right now?'**
  String get homeMoodQuestion;

  /// No description provided for @homeTapToCheckIn.
  ///
  /// In en, this message translates to:
  /// **'Tap to check in'**
  String get homeTapToCheckIn;

  /// Toast after saving; mood is the chosen mood label.
  ///
  /// In en, this message translates to:
  /// **'Check-in saved · {mood}'**
  String homeCheckInSavedMood(String mood);

  /// Toast action: open the full check-in.
  ///
  /// In en, this message translates to:
  /// **'Add detail'**
  String get homeAddDetail;

  /// No description provided for @homeRoutineLoadError.
  ///
  /// In en, this message translates to:
  /// **'Your routine didn’t load'**
  String get homeRoutineLoadError;

  /// No description provided for @homeDailyPlan.
  ///
  /// In en, this message translates to:
  /// **'Daily activity plan'**
  String get homeDailyPlan;

  /// No description provided for @homeTodaysRoutine.
  ///
  /// In en, this message translates to:
  /// **'Today’s routine'**
  String get homeTodaysRoutine;

  /// No description provided for @homeDoneCount.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} done'**
  String homeDoneCount(int done, int total);

  /// No description provided for @homeSeeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get homeSeeAll;

  /// No description provided for @homeNothingPlanned.
  ///
  /// In en, this message translates to:
  /// **'Nothing planned for today. Rest counts too.'**
  String get homeNothingPlanned;

  /// Routine row, e.g. "Morning · 8 min".
  ///
  /// In en, this message translates to:
  /// **'{slot} · {minutes} min'**
  String homeRoutineMeta(String slot, int minutes);

  /// No description provided for @homeRoutineMetaWeb.
  ///
  /// In en, this message translates to:
  /// **'{slot} · {minutes} min · {category}'**
  String homeRoutineMetaWeb(String slot, int minutes, String category);

  /// Screen reader label of a routine row.
  ///
  /// In en, this message translates to:
  /// **'{title}, {meta}'**
  String homeRoutineRowLabel(String title, String meta);

  /// No description provided for @homeRoutineSkipped.
  ///
  /// In en, this message translates to:
  /// **'{meta} · skipped'**
  String homeRoutineSkipped(String meta);

  /// No description provided for @homeReplaceOrSkip.
  ///
  /// In en, this message translates to:
  /// **'Replace or skip'**
  String get homeReplaceOrSkip;

  /// No description provided for @homeNotTodayTitle.
  ///
  /// In en, this message translates to:
  /// **'Not today?'**
  String get homeNotTodayTitle;

  /// No description provided for @homeSwapShorter.
  ///
  /// In en, this message translates to:
  /// **'Swap for something shorter'**
  String get homeSwapShorter;

  /// No description provided for @homeSwappedToast.
  ///
  /// In en, this message translates to:
  /// **'Swapped for a 3-minute grounding'**
  String get homeSwappedToast;

  /// No description provided for @homeSkipKeepWeek.
  ///
  /// In en, this message translates to:
  /// **'Skip for today'**
  String get homeSkipKeepWeek;

  /// No description provided for @homeSkippedToast.
  ///
  /// In en, this message translates to:
  /// **'Skipped. That is completely fine.'**
  String get homeSkippedToast;

  /// No description provided for @homeTalkItThrough.
  ///
  /// In en, this message translates to:
  /// **'Talk it through'**
  String get homeTalkItThrough;

  /// Home: full-width invitation to open the AI companion (phone)
  ///
  /// In en, this message translates to:
  /// **'Want to talk it through?'**
  String get homeTalkPrompt;

  /// No description provided for @homeAiCompanion.
  ///
  /// In en, this message translates to:
  /// **'AI companion'**
  String get homeAiCompanion;

  /// No description provided for @homeHumanSupport.
  ///
  /// In en, this message translates to:
  /// **'Human support'**
  String get homeHumanSupport;

  /// No description provided for @homeAiNotClinician.
  ///
  /// In en, this message translates to:
  /// **'AI · not a clinician'**
  String get homeAiNotClinician;

  /// No description provided for @homeCompanionPrompt.
  ///
  /// In en, this message translates to:
  /// **'Whatever is on your mind, you can talk it through here, in your own words.'**
  String get homeCompanionPrompt;

  /// No description provided for @homeContinueConversation.
  ///
  /// In en, this message translates to:
  /// **'Continue the conversation'**
  String get homeContinueConversation;

  /// No description provided for @homeTalkByVoice.
  ///
  /// In en, this message translates to:
  /// **'Talk by voice'**
  String get homeTalkByVoice;

  /// No description provided for @homeMoodWeekFew.
  ///
  /// In en, this message translates to:
  /// **'Check in on a few more days to see your week take shape.'**
  String get homeMoodWeekFew;

  /// No description provided for @homeMoodWeekSteady.
  ///
  /// In en, this message translates to:
  /// **'Steady across the days you checked in.'**
  String get homeMoodWeekSteady;

  /// Weekday names.
  ///
  /// In en, this message translates to:
  /// **'Lowest on {low}, highest on {high}.'**
  String homeMoodWeekRange(String low, String high);

  /// No description provided for @homeMoodMonthFew.
  ///
  /// In en, this message translates to:
  /// **'A few more weeks of check-ins will show your trend.'**
  String get homeMoodMonthFew;

  /// No description provided for @homeMoodMonthUp.
  ///
  /// In en, this message translates to:
  /// **'A gentle upward drift over the last few weeks.'**
  String get homeMoodMonthUp;

  /// No description provided for @homeMoodMonthDown.
  ///
  /// In en, this message translates to:
  /// **'A little lower than a few weeks ago.'**
  String get homeMoodMonthDown;

  /// No description provided for @homeMoodMonthSteady.
  ///
  /// In en, this message translates to:
  /// **'Fairly steady over the last few weeks.'**
  String get homeMoodMonthSteady;

  /// No description provided for @homeMoodThisWeek.
  ///
  /// In en, this message translates to:
  /// **'Mood this week'**
  String get homeMoodThisWeek;

  /// No description provided for @homeMoodThisMonth.
  ///
  /// In en, this message translates to:
  /// **'Mood this month'**
  String get homeMoodThisMonth;

  /// Chart range toggle.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get homeRangeWeek;

  /// Chart range toggle.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get homeRangeMonth;

  /// Screen reader label of the mood chart.
  ///
  /// In en, this message translates to:
  /// **'{title}. {summary}'**
  String homeChartLabel(String title, String summary);

  /// No description provided for @homeAssessmentSummary.
  ///
  /// In en, this message translates to:
  /// **'Assessment summary'**
  String get homeAssessmentSummary;

  /// No description provided for @homeMoodCheckTypical.
  ///
  /// In en, this message translates to:
  /// **'Mood check · typical range'**
  String get homeMoodCheckTypical;

  /// No description provided for @homeTodayScreening.
  ///
  /// In en, this message translates to:
  /// **'Today · a screening, not a diagnosis'**
  String get homeTodayScreening;

  /// No description provided for @homeResultTypicalLabel.
  ///
  /// In en, this message translates to:
  /// **'Result in the typical part of the range'**
  String get homeResultTypicalLabel;

  /// No description provided for @homeWellbeingCheck.
  ///
  /// In en, this message translates to:
  /// **'Wellbeing check'**
  String get homeWellbeingCheck;

  /// No description provided for @homeSleepThisWeek.
  ///
  /// In en, this message translates to:
  /// **'Sleep this week'**
  String get homeSleepThisWeek;

  /// Card title.
  ///
  /// In en, this message translates to:
  /// **'Sleep'**
  String get homeSleep;

  /// After the average sleep value, e.g. "7h 10m average".
  ///
  /// In en, this message translates to:
  /// **'average'**
  String get homeAverage;

  /// No description provided for @homeSleepChartLabel.
  ///
  /// In en, this message translates to:
  /// **'Sleep each night this week, from your check-ins. Average {average}.'**
  String homeSleepChartLabel(String average);

  /// No description provided for @homeSleepLongest.
  ///
  /// In en, this message translates to:
  /// **'Longest on {day}, from your check-in answers.'**
  String homeSleepLongest(String day);

  /// No description provided for @homeSleepEmpty.
  ///
  /// In en, this message translates to:
  /// **'Answer the sleep question in your check-in to see your nights here.'**
  String get homeSleepEmpty;

  /// No description provided for @homeSupportTitle.
  ///
  /// In en, this message translates to:
  /// **'Support, when you want it'**
  String get homeSupportTitle;

  /// No description provided for @homeSupportBody.
  ///
  /// In en, this message translates to:
  /// **'Psychiatrists, psychologists and counsellors with time this week.'**
  String get homeSupportBody;

  /// No description provided for @homeNeedHelpNow.
  ///
  /// In en, this message translates to:
  /// **'Need help right now?'**
  String get homeNeedHelpNow;

  /// No description provided for @homeContactEmergency.
  ///
  /// In en, this message translates to:
  /// **'Contact local emergency services or {crisisLine}.'**
  String homeContactEmergency(String crisisLine);

  /// Page eyebrow: the Home section.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get homeEyebrow;

  /// No description provided for @homeCheckInSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A minute to notice how you are. Only the mood is needed; everything else is optional.'**
  String get homeCheckInSubtitle;

  /// No description provided for @homeCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get homeCancel;

  /// No description provided for @homeSaveCheckIn.
  ///
  /// In en, this message translates to:
  /// **'Save check-in'**
  String get homeSaveCheckIn;

  /// No description provided for @homeScaleEnergyQuestion.
  ///
  /// In en, this message translates to:
  /// **'How is your energy?'**
  String get homeScaleEnergyQuestion;

  /// Energy level.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get homeEnergyLow;

  /// Energy level.
  ///
  /// In en, this message translates to:
  /// **'Steady'**
  String get homeEnergySteady;

  /// Energy level.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get homeEnergyHigh;

  /// No description provided for @homeScaleSleepQuestion.
  ///
  /// In en, this message translates to:
  /// **'How did you sleep last night?'**
  String get homeScaleSleepQuestion;

  /// How you slept.
  ///
  /// In en, this message translates to:
  /// **'Poorly'**
  String get homeSleepPoorly;

  /// How you slept.
  ///
  /// In en, this message translates to:
  /// **'Lightly'**
  String get homeSleepLightly;

  /// How you slept.
  ///
  /// In en, this message translates to:
  /// **'Okay'**
  String get homeSleepOkay;

  /// How you slept.
  ///
  /// In en, this message translates to:
  /// **'Well'**
  String get homeSleepWell;

  /// No description provided for @homeScaleStressQuestion.
  ///
  /// In en, this message translates to:
  /// **'How much stress have you felt today?'**
  String get homeScaleStressQuestion;

  /// Amount of stress.
  ///
  /// In en, this message translates to:
  /// **'Very little'**
  String get homeStressVeryLittle;

  /// Amount of stress.
  ///
  /// In en, this message translates to:
  /// **'Some'**
  String get homeStressSome;

  /// Amount of stress.
  ///
  /// In en, this message translates to:
  /// **'Quite a lot'**
  String get homeStressQuiteALot;

  /// Shown until a mood is chosen.
  ///
  /// In en, this message translates to:
  /// **'Choose one'**
  String get homeChooseOne;

  /// Marks an optional question.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get homeOptional;

  /// No description provided for @homeNoteLabel.
  ///
  /// In en, this message translates to:
  /// **'Anything you want to remember? (optional)'**
  String get homeNoteLabel;

  /// No description provided for @homeNoteHint.
  ///
  /// In en, this message translates to:
  /// **'A word or a few lines about today'**
  String get homeNoteHint;

  /// No description provided for @homeNoteHelper.
  ///
  /// In en, this message translates to:
  /// **'Only you can see this note.'**
  String get homeNoteHelper;

  /// No description provided for @homeCheckInPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Check-ins help you notice patterns over time. They are private to you and are not a diagnosis. Skip anything you like.'**
  String get homeCheckInPrivacy;

  /// Safety: shown when a check-in note suggests risk.
  ///
  /// In en, this message translates to:
  /// **'You don’t have to face this alone'**
  String get homeSupportSheetTitle;

  /// Safety text: have it reviewed by a native speaker.
  ///
  /// In en, this message translates to:
  /// **'Your check-in is saved. What you wrote sounds really hard. If you might act on thoughts of harming yourself, or you are not safe right now, please talk to someone now.'**
  String get homeSupportSheetBody;

  /// Button: phone a crisis line.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get homeCall;

  /// No description provided for @homeMoreHelp.
  ///
  /// In en, this message translates to:
  /// **'More ways to get help now'**
  String get homeMoreHelp;

  /// No description provided for @homeBackToHome.
  ///
  /// In en, this message translates to:
  /// **'Back to Home'**
  String get homeBackToHome;

  /// No description provided for @homeNotEmergency.
  ///
  /// In en, this message translates to:
  /// **'Mettafy is not an emergency service and does not monitor check-ins.'**
  String get homeNotEmergency;

  /// No description provided for @homeConnectionError.
  ///
  /// In en, this message translates to:
  /// **'Check your connection and try again.'**
  String get homeConnectionError;

  /// No description provided for @homeMarkAllRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all as read'**
  String get homeMarkAllRead;

  /// No description provided for @homeNotificationSettings.
  ///
  /// In en, this message translates to:
  /// **'Notification settings'**
  String get homeNotificationSettings;

  /// Group of new notifications.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get homeNotificationsNew;

  /// Group of older notifications.
  ///
  /// In en, this message translates to:
  /// **'Earlier'**
  String get homeNotificationsEarlier;

  /// No description provided for @homeAllCaughtUpSentence.
  ///
  /// In en, this message translates to:
  /// **'You are all caught up.'**
  String get homeAllCaughtUpSentence;

  /// No description provided for @homeNewSinceLastLooked.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 new since you last looked.} other{{count} new since you last looked.}}'**
  String homeNewSinceLastLooked(int count);

  /// Screen reader label of a notification.
  ///
  /// In en, this message translates to:
  /// **'{title}. {body}. {when}'**
  String homeNotificationLabel(String title, String body, String when);

  /// Screen reader label of an unread notification.
  ///
  /// In en, this message translates to:
  /// **'Unread. {title}. {body}. {when}'**
  String homeNotificationUnreadLabel(String title, String body, String when);

  /// No description provided for @homeNotificationPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Notifications never show results, professional names or conversation text on your lock screen.'**
  String get homeNotificationPrivacy;

  /// Filter chip.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get homeFilterAll;

  /// Filter chip.
  ///
  /// In en, this message translates to:
  /// **'Unread'**
  String get homeFilterUnread;

  /// Filter chip with the unread count.
  ///
  /// In en, this message translates to:
  /// **'Unread · {count}'**
  String homeFilterUnreadCount(int count);

  /// No description provided for @homeAllCaughtUp.
  ///
  /// In en, this message translates to:
  /// **'You are all caught up'**
  String get homeAllCaughtUp;

  /// No description provided for @homeAllCaughtUpBody.
  ///
  /// In en, this message translates to:
  /// **'New reminders and updates will appear here.'**
  String get homeAllCaughtUpBody;

  /// No description provided for @homeNothingHereYet.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet'**
  String get homeNothingHereYet;

  /// No description provided for @homeNothingHereYetBody.
  ///
  /// In en, this message translates to:
  /// **'Reminders, appointment updates and your weekly review will appear here.'**
  String get homeNothingHereYetBody;

  /// No description provided for @homeShowAll.
  ///
  /// In en, this message translates to:
  /// **'Show all'**
  String get homeShowAll;

  /// No description provided for @homeNotificationsLoadError.
  ///
  /// In en, this message translates to:
  /// **'We could not load your notifications'**
  String get homeNotificationsLoadError;

  /// Notification time.
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get homeJustNow;

  /// Notification time.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min ago'**
  String homeMinutesAgo(int minutes);

  /// Notification time.
  ///
  /// In en, this message translates to:
  /// **'{hours} h ago'**
  String homeHoursAgo(int hours);

  /// Notification time.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get homeYesterday;

  /// No description provided for @homeSkyNoteWaiting.
  ///
  /// In en, this message translates to:
  /// **'A note from last night\'s you is waiting below.'**
  String get homeSkyNoteWaiting;

  /// No description provided for @homeSkyPracticeWeek.
  ///
  /// In en, this message translates to:
  /// **'{minutes, plural, =1{1 minute} other{{minutes} minutes}} of practice this week. It all adds up.'**
  String homeSkyPracticeWeek(int minutes);

  /// No description provided for @homeSkyCheckInsWeek.
  ///
  /// In en, this message translates to:
  /// **'You checked in on {count, plural, =1{1 day} other{{count} days}} this week.'**
  String homeSkyCheckInsWeek(int count);

  /// No description provided for @homeSkyFresh.
  ///
  /// In en, this message translates to:
  /// **'One small step is enough today.'**
  String get homeSkyFresh;

  /// No description provided for @homeSkyCaredToday.
  ///
  /// In en, this message translates to:
  /// **'You have already made time for yourself today.'**
  String get homeSkyCaredToday;

  /// Shown after a low mood check-in on Home.
  ///
  /// In en, this message translates to:
  /// **'Thank you for telling me. Let\'s keep today small and kind.'**
  String get homeMoodReplyLow;

  /// Shown after an okay mood check-in on Home.
  ///
  /// In en, this message translates to:
  /// **'Thanks for checking in. Here\'s something steady for you.'**
  String get homeMoodReplyOkay;

  /// Shown after a good or great mood check-in on Home.
  ///
  /// In en, this message translates to:
  /// **'Lovely. Let\'s help that feeling last.'**
  String get homeMoodReplyHigh;

  /// No description provided for @homeSupportStripTitle.
  ///
  /// In en, this message translates to:
  /// **'Want to talk to someone?'**
  String get homeSupportStripTitle;

  /// No description provided for @homeSupportStripBody.
  ///
  /// In en, this message translates to:
  /// **'Free, confidential support is there any time.'**
  String get homeSupportStripBody;

  /// Button that opens the help-now page.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get homeSupportStripAction;

  /// Label over the one practice suggested on Home.
  ///
  /// In en, this message translates to:
  /// **'Your moment for today'**
  String get homeMomentEyebrow;

  /// No description provided for @homeMomentWhyLow.
  ///
  /// In en, this message translates to:
  /// **'Small and steady, for when things feel heavy. Nothing to get right.'**
  String get homeMomentWhyLow;

  /// No description provided for @homeMomentWhyHigh.
  ///
  /// In en, this message translates to:
  /// **'Good moments last longer when you stop to notice them.'**
  String get homeMomentWhyHigh;

  /// No description provided for @homeMomentDone.
  ///
  /// In en, this message translates to:
  /// **'Done today. Anything more is a bonus.'**
  String get homeMomentDone;

  /// Starts the suggested practice.
  ///
  /// In en, this message translates to:
  /// **'Begin'**
  String get homeMomentBegin;

  /// No description provided for @homeMomentOtherIdeas.
  ///
  /// In en, this message translates to:
  /// **'Other ideas'**
  String get homeMomentOtherIdeas;

  /// No description provided for @homeMomentFewerIdeas.
  ///
  /// In en, this message translates to:
  /// **'Fewer ideas'**
  String get homeMomentFewerIdeas;

  /// No description provided for @homeMomentOrIfYouPrefer.
  ///
  /// In en, this message translates to:
  /// **'Or, if you prefer'**
  String get homeMomentOrIfYouPrefer;

  /// No description provided for @homeMomentAllDone.
  ///
  /// In en, this message translates to:
  /// **'Today\'s plan is done. Anything more is a bonus.'**
  String get homeMomentAllDone;

  /// No description provided for @homeMomentExplore.
  ///
  /// In en, this message translates to:
  /// **'Explore practices'**
  String get homeMomentExplore;

  /// Card where every practice and check-in adds a star.
  ///
  /// In en, this message translates to:
  /// **'Your sky'**
  String get homeSkyTitle;

  /// No description provided for @homeSkyStay.
  ///
  /// In en, this message translates to:
  /// **'Stars stay. Always.'**
  String get homeSkyStay;

  /// No description provided for @homeSkyMoments.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Your first star is one moment away} =1{1 moment of care so far} other{{count} moments of care so far}}'**
  String homeSkyMoments(int count);

  /// No description provided for @homeSkyNext.
  ///
  /// In en, this message translates to:
  /// **'Every practice and check-in adds a star. A new constellation forms at {next}.'**
  String homeSkyNext(int next);

  /// Screen reader label for the star picture.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 star} other{{count} stars}}, one for each moment of care'**
  String homeSkyLabel(int count);

  /// Label over the companion's follow-up question.
  ///
  /// In en, this message translates to:
  /// **'Picking up where you left off'**
  String get homeFollowEyebrow;

  /// Quick reply to the companion's follow-up.
  ///
  /// In en, this message translates to:
  /// **'Better than I thought'**
  String get homeFollowBetter;

  /// Quick reply to the companion's follow-up.
  ///
  /// In en, this message translates to:
  /// **'Still on my mind'**
  String get homeFollowStill;

  /// Quick reply that opens the companion.
  ///
  /// In en, this message translates to:
  /// **'Talk it through'**
  String get homeFollowTalk;

  /// No description provided for @homeFollowBetterReply.
  ///
  /// In en, this message translates to:
  /// **'Glad it went better than you feared. Worth remembering next time.'**
  String get homeFollowBetterReply;

  /// No description provided for @homeFollowStillReply.
  ///
  /// In en, this message translates to:
  /// **'That\'s okay. Putting it down for a few minutes can help, or we can talk it through.'**
  String get homeFollowStillReply;

  /// No description provided for @homePatternEyebrow.
  ///
  /// In en, this message translates to:
  /// **'Your pattern is taking shape'**
  String get homePatternEyebrow;

  /// No description provided for @homePatternBadge.
  ///
  /// In en, this message translates to:
  /// **'What helps you most · coming soon'**
  String get homePatternBadge;

  /// No description provided for @homePatternBody.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{One more check-in} other{{count} more check-ins}} and your first pattern appears here, like which practice lifts your evenings.'**
  String homePatternBody(int count);

  /// No description provided for @homePatternReadyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your first pattern is ready'**
  String get homePatternReadyTitle;

  /// No description provided for @homePatternReadyBody.
  ///
  /// In en, this message translates to:
  /// **'See what tends to lift your days, from your own check-ins.'**
  String get homePatternReadyBody;

  /// No description provided for @homeThoughtEyebrow.
  ///
  /// In en, this message translates to:
  /// **'Today\'s thought'**
  String get homeThoughtEyebrow;

  /// No description provided for @homeThoughtAnother.
  ///
  /// In en, this message translates to:
  /// **'Another thought'**
  String get homeThoughtAnother;

  /// Daily thought. Content pending clinical review.
  ///
  /// In en, this message translates to:
  /// **'Name it to tame it.'**
  String get homeThought1Head;

  /// No description provided for @homeThought1Body.
  ///
  /// In en, this message translates to:
  /// **'Putting a feeling into words can make it feel a little smaller.'**
  String get homeThought1Body;

  /// No description provided for @homeThought2Head.
  ///
  /// In en, this message translates to:
  /// **'Rest is part of the work.'**
  String get homeThought2Head;

  /// No description provided for @homeThought2Body.
  ///
  /// In en, this message translates to:
  /// **'A pause now is how you keep going later.'**
  String get homeThought2Body;

  /// No description provided for @homeThought3Head.
  ///
  /// In en, this message translates to:
  /// **'Your breath is always with you.'**
  String get homeThought3Head;

  /// No description provided for @homeThought3Body.
  ///
  /// In en, this message translates to:
  /// **'A slow out-breath helps your body settle.'**
  String get homeThought3Body;

  /// No description provided for @homeThought4Head.
  ///
  /// In en, this message translates to:
  /// **'Small counts.'**
  String get homeThought4Head;

  /// No description provided for @homeThought4Body.
  ///
  /// In en, this message translates to:
  /// **'Two minutes of something kind is still something kind.'**
  String get homeThought4Body;

  /// No description provided for @homeThought5Head.
  ///
  /// In en, this message translates to:
  /// **'Feelings are visitors.'**
  String get homeThought5Head;

  /// No description provided for @homeThought5Body.
  ///
  /// In en, this message translates to:
  /// **'They arrive, they stay a while, and they move on.'**
  String get homeThought5Body;

  /// No description provided for @homeThought6Head.
  ///
  /// In en, this message translates to:
  /// **'Be a friend to yourself.'**
  String get homeThought6Head;

  /// No description provided for @homeThought6Body.
  ///
  /// In en, this message translates to:
  /// **'What would you say to a friend who had your day? Try saying it to you.'**
  String get homeThought6Body;

  /// No description provided for @homeThought7Head.
  ///
  /// In en, this message translates to:
  /// **'Notice one good thing.'**
  String get homeThought7Head;

  /// No description provided for @homeThought7Body.
  ///
  /// In en, this message translates to:
  /// **'It doesn\'t have to be big. A warm cup, a kind word, a bit of sky.'**
  String get homeThought7Body;

  /// No description provided for @homeNoteEyebrowWrite.
  ///
  /// In en, this message translates to:
  /// **'A note to tomorrow-you'**
  String get homeNoteEyebrowWrite;

  /// No description provided for @homeNoteEyebrowRead.
  ///
  /// In en, this message translates to:
  /// **'A note from last night'**
  String get homeNoteEyebrowRead;

  /// No description provided for @homeNotePrompt.
  ///
  /// In en, this message translates to:
  /// **'Leave one kind line for the morning'**
  String get homeNotePrompt;

  /// Example text in the empty note field.
  ///
  /// In en, this message translates to:
  /// **'You handled today. Go slow.'**
  String get homeTomorrowNoteHint;

  /// No description provided for @homeNoteSave.
  ///
  /// In en, this message translates to:
  /// **'Keep it for tomorrow'**
  String get homeNoteSave;

  /// No description provided for @homeNoteSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved. It will be waiting for you when you wake up.'**
  String get homeNoteSaved;

  /// No description provided for @homeNoteChange.
  ///
  /// In en, this message translates to:
  /// **'Write a new one'**
  String get homeNoteChange;

  /// Under a note the person wrote to themselves the night before.
  ///
  /// In en, this message translates to:
  /// **'Written by you at {time}'**
  String homeNoteWritten(String time);

  /// No description provided for @homeNoteNotSaved.
  ///
  /// In en, this message translates to:
  /// **'Your note wasn\'t saved. Please try again.'**
  String get homeNoteNotSaved;

  /// No description provided for @homeRhythmTitle.
  ///
  /// In en, this message translates to:
  /// **'When would you like a gentle check-in?'**
  String get homeRhythmTitle;

  /// No description provided for @homeRhythmBody.
  ///
  /// In en, this message translates to:
  /// **'Only at times you pick, never more than twice a day. You can change it any time in Settings.'**
  String get homeRhythmBody;

  /// No description provided for @homeRhythmMornings.
  ///
  /// In en, this message translates to:
  /// **'Mornings'**
  String get homeRhythmMornings;

  /// No description provided for @homeRhythmEvenings.
  ///
  /// In en, this message translates to:
  /// **'Evenings'**
  String get homeRhythmEvenings;

  /// No description provided for @homeRhythmBoth.
  ///
  /// In en, this message translates to:
  /// **'Both'**
  String get homeRhythmBoth;

  /// No description provided for @homeRhythmNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get homeRhythmNotNow;

  /// No description provided for @homeRhythmSaved.
  ///
  /// In en, this message translates to:
  /// **'Done. You can change the times any time in Settings.'**
  String get homeRhythmSaved;

  /// No description provided for @homeRhythmOff.
  ///
  /// In en, this message translates to:
  /// **'No check-ins. Mettafy is here whenever you open it.'**
  String get homeRhythmOff;

  /// Real count, shown only when it is large.
  ///
  /// In en, this message translates to:
  /// **'{count} people took a calm moment with Mettafy in the last hour'**
  String homeCompany(int count);

  /// No description provided for @homeWeekMoodDays.
  ///
  /// In en, this message translates to:
  /// **'Mood on the days you checked in'**
  String get homeWeekMoodDays;

  /// Screen reader label for one day of the mood strip.
  ///
  /// In en, this message translates to:
  /// **'{day}: {mood}'**
  String homeWeekDayMood(String day, String mood);

  /// Screen reader text for a day without a check-in. Neutral, never 'missed'.
  ///
  /// In en, this message translates to:
  /// **'no check-in'**
  String get homeWeekNoCheckIn;

  /// Above the next programme day once today's is done. {day} is e.g. 'Day 4 of 7'.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow · {day}'**
  String homeTomorrowEyebrow(String day);

  /// Under the next programme day. Gentle: the day waits, nothing is missed.
  ///
  /// In en, this message translates to:
  /// **'It will be here whenever you are ready.'**
  String get homeTomorrowWaits;

  /// Range selector option.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get insRangeWeek;

  /// Range selector option.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get insRangeMonth;

  /// Range selector option.
  ///
  /// In en, this message translates to:
  /// **'3 months'**
  String get insRangeQuarter;

  /// Used inside sentences, e.g. "Mood over this week".
  ///
  /// In en, this message translates to:
  /// **'this week'**
  String get insRangeWeekPhrase;

  /// Used inside sentences, e.g. "Mood over the last four weeks".
  ///
  /// In en, this message translates to:
  /// **'the last four weeks'**
  String get insRangeMonthPhrase;

  /// Used inside sentences, e.g. "Mood over the last three months".
  ///
  /// In en, this message translates to:
  /// **'the last three months'**
  String get insRangeQuarterPhrase;

  /// Date range, e.g. "30 November to 6 December".
  ///
  /// In en, this message translates to:
  /// **'{start} to {end}'**
  String insPeriod(String start, String end);

  /// Metric name.
  ///
  /// In en, this message translates to:
  /// **'Mood'**
  String get insMetricMood;

  /// Metric name.
  ///
  /// In en, this message translates to:
  /// **'Sleep'**
  String get insMetricSleep;

  /// Metric name.
  ///
  /// In en, this message translates to:
  /// **'Stress'**
  String get insMetricStress;

  /// Metric name.
  ///
  /// In en, this message translates to:
  /// **'Energy'**
  String get insMetricEnergy;

  /// Metric name: minutes of wellbeing practice.
  ///
  /// In en, this message translates to:
  /// **'Practice'**
  String get insMetricPractice;

  /// Metric name: daily check-ins.
  ///
  /// In en, this message translates to:
  /// **'Check-ins'**
  String get insMetricCheckins;

  /// Chart legend.
  ///
  /// In en, this message translates to:
  /// **'Mood, self-rated'**
  String get insLegendMood;

  /// Chart legend.
  ///
  /// In en, this message translates to:
  /// **'Sleep, hours (estimated)'**
  String get insLegendSleep;

  /// Chart legend.
  ///
  /// In en, this message translates to:
  /// **'Stress, self-rated'**
  String get insLegendStress;

  /// Chart legend.
  ///
  /// In en, this message translates to:
  /// **'Energy, self-rated'**
  String get insLegendEnergy;

  /// Chart legend.
  ///
  /// In en, this message translates to:
  /// **'Practice, minutes'**
  String get insLegendPractice;

  /// Chart legend.
  ///
  /// In en, this message translates to:
  /// **'Check-ins'**
  String get insLegendCheckins;

  /// Minutes, abbreviated.
  ///
  /// In en, this message translates to:
  /// **'{count} min'**
  String insMinutes(int count);

  /// Value: the person checked in that day.
  ///
  /// In en, this message translates to:
  /// **'Checked in'**
  String get insCheckedIn;

  /// Value: no check-in that day.
  ///
  /// In en, this message translates to:
  /// **'No check-in'**
  String get insNoCheckIn;

  /// e.g. "5 of 7 days".
  ///
  /// In en, this message translates to:
  /// **'{count} of {total} days'**
  String insDaysOfTotal(int count, int total);

  /// e.g. "5 of 7" (days checked in).
  ///
  /// In en, this message translates to:
  /// **'{count} of {total}'**
  String insCountOfTotal(int count, int total);

  /// Duration, e.g. "7 h 05 m"; minutes are always two digits.
  ///
  /// In en, this message translates to:
  /// **'{hours} h {minutes} m'**
  String insHoursMinutes(int hours, String minutes);

  /// Chart marker: a day with a note (the note text is never shown).
  ///
  /// In en, this message translates to:
  /// **'You added a note.'**
  String get insYouAddedNote;

  /// Neutral comparison with the person's own baseline.
  ///
  /// In en, this message translates to:
  /// **'Your usual range is still forming.'**
  String get insUsualForming;

  /// Neutral comparison; value like "3.4" or "7 h 05 m".
  ///
  /// In en, this message translates to:
  /// **'Close to your usual ({value}).'**
  String insUsualClose(String value);

  /// Neutral comparison, never a judgement.
  ///
  /// In en, this message translates to:
  /// **'A little lower than your usual ({value}).'**
  String insUsualLower(String value);

  /// Neutral comparison, never a judgement.
  ///
  /// In en, this message translates to:
  /// **'A little higher than your usual ({value}).'**
  String insUsualHigher(String value);

  /// Chart text alternative; range is a phrase like "this week".
  ///
  /// In en, this message translates to:
  /// **'{metric}: no entries for {range}.'**
  String insChartNoEntries(String metric, String range);

  /// Chart text alternative for screen readers; range like "this week", lowDay/highDay are day labels, baseline is a sentence.
  ///
  /// In en, this message translates to:
  /// **'{metric} over {range}. Lowest {low} on {lowDay}, highest {high} on {highDay}. {baseline}'**
  String insChartSummary(
    String metric,
    String range,
    String low,
    String lowDay,
    String high,
    String highDay,
    String baseline,
  );

  /// One marked day in the chart text alternative.
  ///
  /// In en, this message translates to:
  /// **'{day}, {note}'**
  String insChartEvent(String day, String note);

  /// Chart text alternative followed by the marked days.
  ///
  /// In en, this message translates to:
  /// **'{summary} Marked: {markers}'**
  String insChartWithMarkers(String summary, String markers);

  /// Button / link.
  ///
  /// In en, this message translates to:
  /// **'See the trend'**
  String get insSeeTrend;

  /// Button / link.
  ///
  /// In en, this message translates to:
  /// **'Find a professional'**
  String get insFindProfessional;

  /// Error message.
  ///
  /// In en, this message translates to:
  /// **'Sign in to continue'**
  String get insSignInToContinue;

  /// Design-review state picker option.
  ///
  /// In en, this message translates to:
  /// **'Overview with data'**
  String get insStateReady;

  /// Design-review state picker option.
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get insStateLoading;

  /// Design-review state picker option.
  ///
  /// In en, this message translates to:
  /// **'Empty · no check-ins yet'**
  String get insStateEmpty;

  /// Design-review state picker option.
  ///
  /// In en, this message translates to:
  /// **'Building baseline · fewer than 3 check-ins'**
  String get insStateInsufficient;

  /// Design-review state picker option.
  ///
  /// In en, this message translates to:
  /// **'Trends consent needed'**
  String get insStateConsent;

  /// Design-review state picker option. Do not translate "Mettafy Pro".
  ///
  /// In en, this message translates to:
  /// **'Needs Mettafy Pro · 3-month view'**
  String get insStateUpgrade;

  /// Design-review state picker option.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get insStateError;

  /// Report section.
  ///
  /// In en, this message translates to:
  /// **'Mood and stress'**
  String get insSectionMoodStress;

  /// Report section description.
  ///
  /// In en, this message translates to:
  /// **'Averages and how many days you added a note (never the note itself)'**
  String get insSectionMoodStressDesc;

  /// Report section.
  ///
  /// In en, this message translates to:
  /// **'Sleep'**
  String get insSectionSleep;

  /// Report section description.
  ///
  /// In en, this message translates to:
  /// **'Average hours and nights below your usual'**
  String get insSectionSleepDesc;

  /// Report section.
  ///
  /// In en, this message translates to:
  /// **'Practice and routine'**
  String get insSectionPractice;

  /// Report section description.
  ///
  /// In en, this message translates to:
  /// **'Sessions and minutes'**
  String get insSectionPracticeDesc;

  /// Report section.
  ///
  /// In en, this message translates to:
  /// **'Check-in consistency'**
  String get insSectionCheckins;

  /// Report section description.
  ///
  /// In en, this message translates to:
  /// **'How many days you checked in'**
  String get insSectionCheckinsDesc;

  /// Report section.
  ///
  /// In en, this message translates to:
  /// **'Your check-in notes'**
  String get insSectionNotes;

  /// Report section description.
  ///
  /// In en, this message translates to:
  /// **'Off by default. Notes stay private unless you include them'**
  String get insSectionNotesDesc;

  /// Report section.
  ///
  /// In en, this message translates to:
  /// **'Screening results'**
  String get insSectionScreenings;

  /// Report section description.
  ///
  /// In en, this message translates to:
  /// **'Latest results only. A screening result, not a diagnosis'**
  String get insSectionScreeningsDesc;

  /// Chart text alternative with a compared metric; reading is a sentence from the server.
  ///
  /// In en, this message translates to:
  /// **'{summary} Compared with {metric}: {reading}'**
  String insChartCompared(String summary, String metric, String reading);

  /// Chart legend: the shaded band.
  ///
  /// In en, this message translates to:
  /// **'Your usual range'**
  String get insLegendUsualRange;

  /// Chart legend: marker for a day with a note.
  ///
  /// In en, this message translates to:
  /// **'Something you noted'**
  String get insLegendNoted;

  /// Table cell: the usual range is not known yet.
  ///
  /// In en, this message translates to:
  /// **'Usual still forming'**
  String get insTableUsualForming;

  /// Table cell.
  ///
  /// In en, this message translates to:
  /// **'Near your usual'**
  String get insTableNearUsual;

  /// Table cell.
  ///
  /// In en, this message translates to:
  /// **'Above your usual'**
  String get insTableAboveUsual;

  /// Table cell.
  ///
  /// In en, this message translates to:
  /// **'Below your usual'**
  String get insTableBelowUsual;

  /// Table column heading.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get insTableDay;

  /// Table column heading.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get insTableDate;

  /// Table column heading.
  ///
  /// In en, this message translates to:
  /// **'Compared with usual'**
  String get insTableCompared;

  /// Table cell: nothing recorded that day.
  ///
  /// In en, this message translates to:
  /// **'No entry'**
  String get insTableNoEntry;

  /// Table cell: no value is guessed for missing days.
  ///
  /// In en, this message translates to:
  /// **'Not estimated'**
  String get insTableNotEstimated;

  /// Screen-reader label of the range selector.
  ///
  /// In en, this message translates to:
  /// **'Time range'**
  String get insTimeRange;

  /// Caption naming the range shown.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get insCaptionWeek;

  /// Caption naming the range shown.
  ///
  /// In en, this message translates to:
  /// **'Last 4 weeks'**
  String get insCaptionMonth;

  /// Caption naming the range shown.
  ///
  /// In en, this message translates to:
  /// **'Last 3 months'**
  String get insCaptionQuarter;

  /// Screen-reader label of a card.
  ///
  /// In en, this message translates to:
  /// **'{metric}, open the detailed trend'**
  String insOpenTrend(String metric);

  /// Number of check-ins used by the chart.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 check-in} other{{count} check-ins}}'**
  String insCheckinsCount(int count);

  /// Two sentences shown one after the other (both from the server).
  ///
  /// In en, this message translates to:
  /// **'{first} {second}'**
  String insTwoSentences(String first, String second);

  /// Follows a score, e.g. "3.4 of 5".
  ///
  /// In en, this message translates to:
  /// **'of 5'**
  String get insOutOfFive;

  /// progress like "5 of 14 days".
  ///
  /// In en, this message translates to:
  /// **'Usual range forming · {progress}'**
  String insUsualFormingProgress(String progress);

  /// Heatmap legend: low end of the scale.
  ///
  /// In en, this message translates to:
  /// **'Less'**
  String get insHeatLess;

  /// Heatmap legend: high end of the scale.
  ///
  /// In en, this message translates to:
  /// **'More minutes'**
  String get insHeatMoreMinutes;

  /// Screen-reader label of the practice heatmap.
  ///
  /// In en, this message translates to:
  /// **'Practice on {days} of the last {total} days'**
  String insPracticeHeatSemantics(int days, int total);

  /// Card title.
  ///
  /// In en, this message translates to:
  /// **'Check-in consistency'**
  String get insCheckinConsistency;

  /// Screen-reader label of the check-in heatmap.
  ///
  /// In en, this message translates to:
  /// **'Checked in on {days} of the last {total} days'**
  String insCheckinHeatSemantics(int days, int total);

  /// Note.
  ///
  /// In en, this message translates to:
  /// **'Missed days are fine. Trends use what is there and never fill gaps with estimates.'**
  String get insMissedDaysNote;

  /// Card title.
  ///
  /// In en, this message translates to:
  /// **'Personal goals'**
  String get insPersonalGoals;

  /// Screen-reader label of a goal (both parts from the server).
  ///
  /// In en, this message translates to:
  /// **'{title}: {caption}'**
  String insGoalSemantics(String title, String caption);

  /// Expandable section toggle.
  ///
  /// In en, this message translates to:
  /// **'How this was worked out'**
  String get insHowWorkedOut;

  /// Screen-reader label when expanded.
  ///
  /// In en, this message translates to:
  /// **'Hide how this was worked out'**
  String get insHideHowWorkedOut;

  /// Label (shown uppercase) before the data an insight used.
  ///
  /// In en, this message translates to:
  /// **'What it used'**
  String get insFactUsed;

  /// Label (shown uppercase) before when the data was collected.
  ///
  /// In en, this message translates to:
  /// **'When'**
  String get insFactWhen;

  /// Label (shown uppercase).
  ///
  /// In en, this message translates to:
  /// **'What it may mean'**
  String get insFactMayMean;

  /// Label (shown uppercase).
  ///
  /// In en, this message translates to:
  /// **'What it cannot tell you'**
  String get insFactCannotTell;

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get insNotNow;

  /// Note under a suggestion to talk to a professional.
  ///
  /// In en, this message translates to:
  /// **'A suggestion, not a diagnosis. Nothing is shared unless you choose to.'**
  String get insReviewPromptNote;

  /// State title.
  ///
  /// In en, this message translates to:
  /// **'Nearly enough for a trend'**
  String get insInsufficientTitle;

  /// Start of "… so far" in the building-baseline message.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No check-ins} =1{One check-in} =2{Two check-ins} other{{count} check-ins}}'**
  String insCheckinsSoFar(int count);

  /// Check-ins still needed, in the building-baseline message.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{One more} other{{count} more}}'**
  String insMoreToGo(int count);

  /// soFar like "Two check-ins", more like "One more".
  ///
  /// In en, this message translates to:
  /// **'{soFar} so far. {more} and we can draw your first line without guessing.'**
  String insInsufficientBody(String soFar, String more);

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Check in now'**
  String get insCheckInNow;

  /// Note.
  ///
  /// In en, this message translates to:
  /// **'We never fill gaps with estimates.'**
  String get insInsufficientNote;

  /// State title.
  ///
  /// In en, this message translates to:
  /// **'Turn on trends and insights'**
  String get insConsentTitle;

  /// State body.
  ///
  /// In en, this message translates to:
  /// **'Insights compare your own check-ins and practice with your usual, and point out patterns. Nothing is shared with anyone.'**
  String get insConsentBody;

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Turn on insights'**
  String get insConsentCta;

  /// Note.
  ///
  /// In en, this message translates to:
  /// **'You can turn this off at any time in Privacy settings.'**
  String get insConsentNote;

  /// Error title.
  ///
  /// In en, this message translates to:
  /// **'We could not load your insights'**
  String get insErrorTitle;

  /// Error body.
  ///
  /// In en, this message translates to:
  /// **'This is a problem on our side or with the connection. Your data is safe.'**
  String get insErrorBody;

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get insTryAgain;

  /// Note.
  ///
  /// In en, this message translates to:
  /// **'Still not working? Check-ins you make now will be added once we are back.'**
  String get insErrorNote;

  /// Empty state title.
  ///
  /// In en, this message translates to:
  /// **'Your trends start here'**
  String get insEmptyTitle;

  /// Empty state body.
  ///
  /// In en, this message translates to:
  /// **'Check in a few times and this page fills with your own patterns: mood, sleep and practice.'**
  String get insEmptyBody;

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Do a first check-in'**
  String get insEmptyCta;

  /// Note.
  ///
  /// In en, this message translates to:
  /// **'It takes about ten seconds.'**
  String get insEmptyNote;

  /// Screen-reader label of the progress dots.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} check-ins done'**
  String insCheckinsDone(int done, int total);

  /// Screen-reader label while loading.
  ///
  /// In en, this message translates to:
  /// **'Loading your insights'**
  String get insLoading;

  /// Design-review sheet title.
  ///
  /// In en, this message translates to:
  /// **'Preview insights state'**
  String get insStatePickerTitle;

  /// Title when two metrics are compared, e.g. "Stress and sleep".
  ///
  /// In en, this message translates to:
  /// **'{first} and {second}'**
  String insMetricAndMetric(String first, String second);

  /// A marked day and its note, e.g. "Tue 2 Dec: You added a note."
  ///
  /// In en, this message translates to:
  /// **'{day}: {note}'**
  String insEventLine(String day, String note);

  /// Label before a metric chip.
  ///
  /// In en, this message translates to:
  /// **'Compare with'**
  String get insCompareWith;

  /// Card title.
  ///
  /// In en, this message translates to:
  /// **'Your usual range is still forming'**
  String get insUsualFormingTitle;

  /// metric is a lower-case metric name like "mood".
  ///
  /// In en, this message translates to:
  /// **'We set it from 14 days of {metric} ratings. Until then the line shows only what you entered, and we make no comparisons.'**
  String insUsualFormingBody(String metric);

  /// Screen-reader label; progress like "5 of 14 days".
  ///
  /// In en, this message translates to:
  /// **'Usual range: {progress}'**
  String insUsualRangeProgress(String progress);

  /// count may be a decimal like "4.5".
  ///
  /// In en, this message translates to:
  /// **'{count} days a week'**
  String insDaysAWeek(String count);

  /// value like "40 min".
  ///
  /// In en, this message translates to:
  /// **'{value} a week'**
  String insPerWeek(String value);

  /// Card title.
  ///
  /// In en, this message translates to:
  /// **'Compared with your usual'**
  String get insComparedWithUsual;

  /// Label under the usual value.
  ///
  /// In en, this message translates to:
  /// **'Your usual'**
  String get insYourUsual;

  /// Explanation.
  ///
  /// In en, this message translates to:
  /// **'Your usual is the middle of your own entries over the four weeks before this week.'**
  String get insUsualExplained;

  /// Section heading.
  ///
  /// In en, this message translates to:
  /// **'What this shows'**
  String get insExplainShows;

  /// Section heading.
  ///
  /// In en, this message translates to:
  /// **'What it does not show'**
  String get insExplainNotShow;

  /// Section heading.
  ///
  /// In en, this message translates to:
  /// **'What you could do next'**
  String get insExplainNext;

  /// Card title.
  ///
  /// In en, this message translates to:
  /// **'Things you noted'**
  String get insThingsNoted;

  /// Empty state.
  ///
  /// In en, this message translates to:
  /// **'Nothing noted in this period. Days you add a note to a check-in are marked here and on the chart; the note itself stays private.'**
  String get insNothingNoted;

  /// Card title.
  ///
  /// In en, this message translates to:
  /// **'Keep it going'**
  String get insKeepItGoing;

  /// Card title.
  ///
  /// In en, this message translates to:
  /// **'Related activities'**
  String get insRelatedActivities;

  /// Activity details, e.g. "5 min · Breathing".
  ///
  /// In en, this message translates to:
  /// **'{minutes} min · {category}'**
  String insActivityMeta(int minutes, String category);

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Share this view with a professional'**
  String get insShareView;

  /// Report title.
  ///
  /// In en, this message translates to:
  /// **'Weekly report'**
  String get insReportWeekly;

  /// Report title.
  ///
  /// In en, this message translates to:
  /// **'Monthly report'**
  String get insReportMonthly;

  /// Report title.
  ///
  /// In en, this message translates to:
  /// **'Three-month summary'**
  String get insReportQuarterly;

  /// Toast.
  ///
  /// In en, this message translates to:
  /// **'Summary copied. PDF export is not ready in this version yet.'**
  String get insExportCopied;

  /// Upgrade card title. Do not translate "Mettafy Pro".
  ///
  /// In en, this message translates to:
  /// **'The quarterly report comes with Mettafy Pro'**
  String get insQuarterlyUpgradeTitle;

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Use the monthly report'**
  String get insUseMonthlyReport;

  /// Error title.
  ///
  /// In en, this message translates to:
  /// **'We could not load your report'**
  String get insReportLoadFailed;

  /// Error body.
  ///
  /// In en, this message translates to:
  /// **'Check your connection and try again.'**
  String get insCheckConnection;

  /// Screen-reader label while loading.
  ///
  /// In en, this message translates to:
  /// **'Loading your report'**
  String get insReportLoading;

  /// Stat tile label.
  ///
  /// In en, this message translates to:
  /// **'Check-ins'**
  String get insStatCheckins;

  /// Stat tile label.
  ///
  /// In en, this message translates to:
  /// **'Practice'**
  String get insStatPractice;

  /// Stat tile label: average sleep.
  ///
  /// In en, this message translates to:
  /// **'Avg sleep'**
  String get insStatAvgSleep;

  /// Report heading.
  ///
  /// In en, this message translates to:
  /// **'What went well'**
  String get insWentWell;

  /// Report heading.
  ///
  /// In en, this message translates to:
  /// **'Worth noticing'**
  String get insWorthNoticing;

  /// Small uppercase label.
  ///
  /// In en, this message translates to:
  /// **'SUGGESTION FOR NEXT WEEK'**
  String get insSuggestionNextWeek;

  /// Small uppercase label.
  ///
  /// In en, this message translates to:
  /// **'SUGGESTION'**
  String get insSuggestion;

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Update my routine'**
  String get insUpdateRoutine;

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Try it'**
  String get insTryIt;

  /// Footnote.
  ///
  /// In en, this message translates to:
  /// **'Built from your own check-ins and activity. Not a clinical assessment. Weekly, monthly and three-month reports follow the same format.'**
  String get insReportFootnote;

  /// Card title.
  ///
  /// In en, this message translates to:
  /// **'Share with a professional'**
  String get insShareWithPro;

  /// Card intro.
  ///
  /// In en, this message translates to:
  /// **'Choose what goes in. Nothing is sent until you agree below, and you can withdraw access later.'**
  String get insShareIntro;

  /// Banner title / toast; name is a professional's name.
  ///
  /// In en, this message translates to:
  /// **'Shared with {name}'**
  String insSharedWith(String name);

  /// Banner title when the name is unknown.
  ///
  /// In en, this message translates to:
  /// **'Shared with your professional'**
  String get insSharedWithGeneric;

  /// period like "30 November to 6 December".
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{They see only the 1 section you chose, for {period}.} other{They see only the {count} sections you chose, for {period}.}}'**
  String insSharedBody(int count, String period);

  /// Button: withdraw access to the shared summary.
  ///
  /// In en, this message translates to:
  /// **'Withdraw'**
  String get insWithdraw;

  /// Toast.
  ///
  /// In en, this message translates to:
  /// **'Access withdrawn. The summary is no longer shared.'**
  String get insWithdrawn;

  /// Section label (shown uppercase).
  ///
  /// In en, this message translates to:
  /// **'What to include'**
  String get insWhatToInclude;

  /// Section label (shown uppercase).
  ///
  /// In en, this message translates to:
  /// **'Send to'**
  String get insSendTo;

  /// Under a professional's name; kind like "Psychologist".
  ///
  /// In en, this message translates to:
  /// **'{kind} · your care team'**
  String insCareTeamMember(String kind);

  /// Option.
  ///
  /// In en, this message translates to:
  /// **'Nobody, I will download it'**
  String get insNobodyDownload;

  /// Option description.
  ///
  /// In en, this message translates to:
  /// **'Keep a copy for yourself'**
  String get insKeepCopy;

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Preview what they will see'**
  String get insPreviewWhatTheySee;

  /// Sheet title.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get insPreview;

  /// Hint.
  ///
  /// In en, this message translates to:
  /// **'Choose at least one section to continue.'**
  String get insChooseOneSection;

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Share summary'**
  String get insShareSummary;

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Export PDF'**
  String get insExportPdf;

  /// Consent checkbox, first sentence; name is a professional's name.
  ///
  /// In en, this message translates to:
  /// **'I agree to share this summary with {name}.'**
  String insConsentAgree(String name);

  /// Consent checkbox, second sentence (in the person's own voice).
  ///
  /// In en, this message translates to:
  /// **'They will see only the sections above. I can withdraw access at any time in Privacy settings.'**
  String get insConsentDetail;

  /// Screen-reader label: the consent sentence then "Checked"/"Not checked".
  ///
  /// In en, this message translates to:
  /// **'{agree} {state}'**
  String insConsentSemantics(String agree, String state);

  /// Checkbox state for screen readers.
  ///
  /// In en, this message translates to:
  /// **'Checked'**
  String get insChecked;

  /// Checkbox state for screen readers.
  ///
  /// In en, this message translates to:
  /// **'Not checked'**
  String get insNotChecked;

  /// Preview line for a report section.
  ///
  /// In en, this message translates to:
  /// **'Your check-in notes from this period, shown in full.'**
  String get insPreviewNotes;

  /// Preview line for a report section.
  ///
  /// In en, this message translates to:
  /// **'Your latest screening results. A screening result, not a diagnosis.'**
  String get insPreviewScreenings;

  /// Report preview header, e.g. "Asha · Weekly report".
  ///
  /// In en, this message translates to:
  /// **'{name} · {title}'**
  String insPreviewHeader(String name, String title);

  /// name is the person's first name.
  ///
  /// In en, this message translates to:
  /// **'Self-reported data shared by {name} with consent. Not a clinical assessment.'**
  String insPreviewFootnote(String name);

  /// sections is a comma-separated list of section names.
  ///
  /// In en, this message translates to:
  /// **'Not included: {sections}.'**
  String insNotIncluded(String sections);

  /// When every section is included.
  ///
  /// In en, this message translates to:
  /// **'Not included: nothing left out.'**
  String get insNotIncludedNothing;

  /// Page title.
  ///
  /// In en, this message translates to:
  /// **'Insights'**
  String get insTitle;

  /// Section heading.
  ///
  /// In en, this message translates to:
  /// **'What we noticed'**
  String get insWhatWeNoticed;

  /// Footnote.
  ///
  /// In en, this message translates to:
  /// **'Built from your own check-ins and activity. Not a clinical assessment.'**
  String get insOverviewFootnote;

  /// Button label.
  ///
  /// In en, this message translates to:
  /// **'View as chart'**
  String get insViewAsChart;

  /// Button label.
  ///
  /// In en, this message translates to:
  /// **'View as table'**
  String get insViewAsTable;

  /// Button label.
  ///
  /// In en, this message translates to:
  /// **'Download as PDF'**
  String get insDownloadPdf;

  /// Page subtitle.
  ///
  /// In en, this message translates to:
  /// **'Your own patterns, compared with your usual. Built from your check-ins and activity.'**
  String get insWebSubtitle;

  /// Design-review button label.
  ///
  /// In en, this message translates to:
  /// **'Preview insights states'**
  String get insPreviewStates;

  /// Stat tile label.
  ///
  /// In en, this message translates to:
  /// **'Check-in days'**
  String get insStatCheckinDays;

  /// Stat tile label.
  ///
  /// In en, this message translates to:
  /// **'Average sleep'**
  String get insStatAverageSleep;

  /// Stat tile label.
  ///
  /// In en, this message translates to:
  /// **'Average mood, out of 5'**
  String get insStatAverageMood;

  /// Detail page subtitle: where the data comes from (server text), then the date range.
  ///
  /// In en, this message translates to:
  /// **'{source}. {period}.'**
  String insDetailSubtitle(String source, String period);

  /// period like "30 November to 6 December".
  ///
  /// In en, this message translates to:
  /// **'{period}. Keep it for yourself or share it with someone in your care team.'**
  String insReportSubtitle(String period);

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Download PDF'**
  String get insDownloadPdfShort;

  /// Brand promise under the logo (splash and welcome).
  ///
  /// In en, this message translates to:
  /// **'Feel steadier, one day at a time'**
  String get onbTagline;

  /// Screen reader label while the splash screen shows.
  ///
  /// In en, this message translates to:
  /// **'Mettafy is opening'**
  String get onbSplashOpening;

  /// Onboarding progress.
  ///
  /// In en, this message translates to:
  /// **'Step {step} of {total}'**
  String onbStepOf(int step, int total);

  /// Back button tooltip.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get onbBack;

  /// Skip an optional onboarding step.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get onbSkip;

  /// Default button to go to the next step.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get onbContinue;

  /// Note on an optional consent choice.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get onbOptional;

  /// Closes the routine editor sheet.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get onbDone;

  /// Screen reader label for the animated orb.
  ///
  /// In en, this message translates to:
  /// **'The Mettafy companion'**
  String get onbWelcomeOrbLabel;

  /// No description provided for @onbWelcomeBody.
  ///
  /// In en, this message translates to:
  /// **'A companion for your mind: check in, practise, and reach a professional when you want one.'**
  String get onbWelcomeBody;

  /// Button on the welcome screen.
  ///
  /// In en, this message translates to:
  /// **'Create your account'**
  String get onbCreateAccount;

  /// Button: go to sign in.
  ///
  /// In en, this message translates to:
  /// **'I already have an account'**
  String get onbHaveAccount;

  /// No description provided for @onbWelcomeAdultsNote.
  ///
  /// In en, this message translates to:
  /// **'For adults aged 18 and over. Mettafy supports your wellbeing and does not replace professional care.'**
  String get onbWelcomeAdultsNote;

  /// Link / title for the professional workspace sign-in.
  ///
  /// In en, this message translates to:
  /// **'Professional sign-in'**
  String get onbProSignInLink;

  /// Link / title for the admin console sign-in.
  ///
  /// In en, this message translates to:
  /// **'Admin sign-in'**
  String get onbAdminSignInLink;

  /// No description provided for @onbWelcomeStoryTitle.
  ///
  /// In en, this message translates to:
  /// **'An intelligent companion for everyday mental wellbeing'**
  String get onbWelcomeStoryTitle;

  /// No description provided for @onbWelcomeStoryBody.
  ///
  /// In en, this message translates to:
  /// **'Screening, daily practice and human care, in one calm place. Use it on your phone, tablet or computer.'**
  String get onbWelcomeStoryBody;

  /// No description provided for @onbStoryTitle.
  ///
  /// In en, this message translates to:
  /// **'A few questions, so this feels like yours'**
  String get onbStoryTitle;

  /// No description provided for @onbStoryBody.
  ///
  /// In en, this message translates to:
  /// **'About five minutes. Skip anything you would rather not answer, and pick it up later on your phone.'**
  String get onbStoryBody;

  /// No description provided for @onbStoryPointPrivate.
  ///
  /// In en, this message translates to:
  /// **'Your answers are private to you'**
  String get onbStoryPointPrivate;

  /// No description provided for @onbStoryPointScreening.
  ///
  /// In en, this message translates to:
  /// **'Screening supports you. It never diagnoses'**
  String get onbStoryPointScreening;

  /// No description provided for @onbStoryPointDevices.
  ///
  /// In en, this message translates to:
  /// **'Start here, finish on any device'**
  String get onbStoryPointDevices;

  /// No description provided for @onbStoryPointTwoStep.
  ///
  /// In en, this message translates to:
  /// **'Two-step verification on every sign-in'**
  String get onbStoryPointTwoStep;

  /// Eyebrow above the step title.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get onbAccountEye;

  /// Heading of the account step.
  ///
  /// In en, this message translates to:
  /// **'Create your account'**
  String get onbAccountTitle;

  /// No description provided for @onbAccountBody.
  ///
  /// In en, this message translates to:
  /// **'Your email is how you sign in and recover your account. Nobody else sees it.'**
  String get onbAccountBody;

  /// Button that creates the account.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get onbAccountCta;

  /// No description provided for @onbAccountErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t create your account'**
  String get onbAccountErrorTitle;

  /// No description provided for @onbFirstNameLabel.
  ///
  /// In en, this message translates to:
  /// **'First name'**
  String get onbFirstNameLabel;

  /// No description provided for @onbFirstNameHint.
  ///
  /// In en, this message translates to:
  /// **'What should we call you?'**
  String get onbFirstNameHint;

  /// No description provided for @onbEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email address'**
  String get onbEmailLabel;

  /// Example email address shown in an empty field.
  ///
  /// In en, this message translates to:
  /// **'you@example.com'**
  String get onbEmailHint;

  /// No description provided for @onbPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get onbPasswordLabel;

  /// No description provided for @onbPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Choose a password'**
  String get onbPasswordHint;

  /// No description provided for @onbPasswordHelper.
  ///
  /// In en, this message translates to:
  /// **'At least 12 characters. A short phrase works well.'**
  String get onbPasswordHelper;

  /// No description provided for @onbNameError.
  ///
  /// In en, this message translates to:
  /// **'Tell us what to call you'**
  String get onbNameError;

  /// No description provided for @onbEmailRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter your email address'**
  String get onbEmailRequired;

  /// No description provided for @onbEmailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Check the email address. It should look like you@example.com'**
  String get onbEmailInvalid;

  /// No description provided for @onbPasswordError.
  ///
  /// In en, this message translates to:
  /// **'Use at least 12 characters. A short phrase works well.'**
  String get onbPasswordError;

  /// Eyebrow above the log-in title.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get onbLoginEye;

  /// No description provided for @onbLoginTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get onbLoginTitle;

  /// No description provided for @onbLoginBody.
  ///
  /// In en, this message translates to:
  /// **'Pick up where you left off.'**
  String get onbLoginBody;

  /// Button that signs in.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get onbLoginCta;

  /// No description provided for @onbLoginForgot.
  ///
  /// In en, this message translates to:
  /// **'Forgot your password?'**
  String get onbLoginForgot;

  /// No description provided for @onbSignInStoryBody.
  ///
  /// In en, this message translates to:
  /// **'Pick up where you left off: your routine, your check-ins and anything you have saved.'**
  String get onbSignInStoryBody;

  /// No description provided for @onbSignInEmailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Check the email address'**
  String get onbSignInEmailInvalid;

  /// No description provided for @onbPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get onbPasswordRequired;

  /// No description provided for @onbRecoveryCodeError.
  ///
  /// In en, this message translates to:
  /// **'Enter the full recovery code'**
  String get onbRecoveryCodeError;

  /// No description provided for @onbCodeError.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6 digits from your authenticator app'**
  String get onbCodeError;

  /// No description provided for @onbForgotToast.
  ///
  /// In en, this message translates to:
  /// **'If that email has an account, a reset link is on its way.'**
  String get onbForgotToast;

  /// No description provided for @onbProStoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Your clients, with only what they chose to share'**
  String get onbProStoryTitle;

  /// No description provided for @onbProStoryBody.
  ///
  /// In en, this message translates to:
  /// **'Sign in to your Mettafy workspace to see appointments, shared screenings and care plans.'**
  String get onbProStoryBody;

  /// No description provided for @onbProStoryPointClients.
  ///
  /// In en, this message translates to:
  /// **'Clients decide what you can see'**
  String get onbProStoryPointClients;

  /// No description provided for @onbProStoryPointRecorded.
  ///
  /// In en, this message translates to:
  /// **'Every access is recorded'**
  String get onbProStoryPointRecorded;

  /// No description provided for @onbAdminStoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Run Mettafy safely'**
  String get onbAdminStoryTitle;

  /// No description provided for @onbAdminStoryBody.
  ///
  /// In en, this message translates to:
  /// **'Content, instruments, people and policies. Admins never see note or conversation text.'**
  String get onbAdminStoryBody;

  /// No description provided for @onbAdminStoryPointRoles.
  ///
  /// In en, this message translates to:
  /// **'Role-based access, enforced on the server'**
  String get onbAdminStoryPointRoles;

  /// No description provided for @onbAdminStoryPointAudit.
  ///
  /// In en, this message translates to:
  /// **'Every action is recorded in the audit log'**
  String get onbAdminStoryPointAudit;

  /// No description provided for @onbProSignInEye.
  ///
  /// In en, this message translates to:
  /// **'Professional workspace'**
  String get onbProSignInEye;

  /// No description provided for @onbProSignInTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to your workspace'**
  String get onbProSignInTitle;

  /// No description provided for @onbProSignInBody.
  ///
  /// In en, this message translates to:
  /// **'Use your verified work account. A second step follows to keep your clients safe.'**
  String get onbProSignInBody;

  /// No description provided for @onbAdminSignInEye.
  ///
  /// In en, this message translates to:
  /// **'Administration'**
  String get onbAdminSignInEye;

  /// No description provided for @onbAdminSignInTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to the admin console'**
  String get onbAdminSignInTitle;

  /// No description provided for @onbAdminSignInBody.
  ///
  /// In en, this message translates to:
  /// **'Use your administrator account. A second step follows on every sign-in.'**
  String get onbAdminSignInBody;

  /// Title of a sign-in error banner.
  ///
  /// In en, this message translates to:
  /// **'That didn\'t work'**
  String get onbSignInErrorTitle;

  /// No description provided for @onbWorkEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'Work email'**
  String get onbWorkEmailLabel;

  /// No description provided for @onbSignInPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Your password'**
  String get onbSignInPasswordHint;

  /// No description provided for @onbNewToMettafy.
  ///
  /// In en, this message translates to:
  /// **'New to Mettafy?'**
  String get onbNewToMettafy;

  /// Link from sign-in to onboarding.
  ///
  /// In en, this message translates to:
  /// **'Create an account'**
  String get onbCreateAnAccount;

  /// No description provided for @onbWorkspaceAccountsNote.
  ///
  /// In en, this message translates to:
  /// **'Workspace accounts are created by Mettafy after verification. If you need access, ask your organisation’s administrator.'**
  String get onbWorkspaceAccountsNote;

  /// No description provided for @onbTwoStepTitle.
  ///
  /// In en, this message translates to:
  /// **'Two-step verification'**
  String get onbTwoStepTitle;

  /// No description provided for @onbVerifyAndSignIn.
  ///
  /// In en, this message translates to:
  /// **'Verify and sign in'**
  String get onbVerifyAndSignIn;

  /// No description provided for @onbUseAuthenticator.
  ///
  /// In en, this message translates to:
  /// **'Use my authenticator app instead'**
  String get onbUseAuthenticator;

  /// No description provided for @onbUseRecoveryCode.
  ///
  /// In en, this message translates to:
  /// **'Use a recovery code instead'**
  String get onbUseRecoveryCode;

  /// No description provided for @onbSecondStepEye.
  ///
  /// In en, this message translates to:
  /// **'Second step'**
  String get onbSecondStepEye;

  /// No description provided for @onbRecoveryTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter a recovery code'**
  String get onbRecoveryTitle;

  /// No description provided for @onbCodeTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter the code from your app'**
  String get onbCodeTitle;

  /// No description provided for @onbRecoveryBody.
  ///
  /// In en, this message translates to:
  /// **'Use one of the recovery codes you saved when you set up verification. Each code works once.'**
  String get onbRecoveryBody;

  /// No description provided for @onbCodeBody.
  ///
  /// In en, this message translates to:
  /// **'Open your authenticator app and type the 6-digit code shown for Mettafy.'**
  String get onbCodeBody;

  /// No description provided for @onbRecoveryCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'Recovery code'**
  String get onbRecoveryCodeLabel;

  /// No description provided for @onbCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'6-digit code'**
  String get onbCodeLabel;

  /// No description provided for @onbAdminTwoStepNote.
  ///
  /// In en, this message translates to:
  /// **'Admin accounts always use two-step verification. Signing in from a new device is recorded in the audit log.'**
  String get onbAdminTwoStepNote;

  /// No description provided for @onbProTwoStepNote.
  ///
  /// In en, this message translates to:
  /// **'Professional accounts always use two-step verification, because they open other people’s shared information.'**
  String get onbProTwoStepNote;

  /// No description provided for @onbAgeEye.
  ///
  /// In en, this message translates to:
  /// **'Eligibility'**
  String get onbAgeEye;

  /// No description provided for @onbAgeTitle.
  ///
  /// In en, this message translates to:
  /// **'Are you 18 or older?'**
  String get onbAgeTitle;

  /// No description provided for @onbAgeBody.
  ///
  /// In en, this message translates to:
  /// **'Mettafy is designed for adults. We ask once and keep only your answer.'**
  String get onbAgeBody;

  /// No description provided for @onbAgeYes.
  ///
  /// In en, this message translates to:
  /// **'Yes, I am 18 or older'**
  String get onbAgeYes;

  /// No description provided for @onbAgeNo.
  ///
  /// In en, this message translates to:
  /// **'No, I am under 18'**
  String get onbAgeNo;

  /// No description provided for @onbUnderageTitle.
  ///
  /// In en, this message translates to:
  /// **'Mettafy is made for adults'**
  String get onbUnderageTitle;

  /// No description provided for @onbUnderageBody.
  ///
  /// In en, this message translates to:
  /// **'Thank you for telling us. Mettafy is designed for people aged 18 and over, so we cannot set up an account for you. We have not kept the details you entered.'**
  String get onbUnderageBody;

  /// No description provided for @onbUnderageSupportTitle.
  ///
  /// In en, this message translates to:
  /// **'Someone to talk to, any time'**
  String get onbUnderageSupportTitle;

  /// No description provided for @onbUnderageSupportBody.
  ///
  /// In en, this message translates to:
  /// **'If things feel heavy, free and confidential support is available now.'**
  String get onbUnderageSupportBody;

  /// Opens crisis support.
  ///
  /// In en, this message translates to:
  /// **'Get help'**
  String get onbGetHelp;

  /// No description provided for @onbUnderageBackToStart.
  ///
  /// In en, this message translates to:
  /// **'Back to the start'**
  String get onbUnderageBackToStart;

  /// No description provided for @onbUnderageWrongAnswer.
  ///
  /// In en, this message translates to:
  /// **'I chose the wrong answer'**
  String get onbUnderageWrongAnswer;

  /// No description provided for @onbLanguageEye.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get onbLanguageEye;

  /// No description provided for @onbLanguageTitle.
  ///
  /// In en, this message translates to:
  /// **'Which language feels most natural?'**
  String get onbLanguageTitle;

  /// No description provided for @onbLanguageBody.
  ///
  /// In en, this message translates to:
  /// **'You can change this at any time in Settings.'**
  String get onbLanguageBody;

  /// No description provided for @onbAccessTitle.
  ///
  /// In en, this message translates to:
  /// **'Comfort and access'**
  String get onbAccessTitle;

  /// No description provided for @onbAccessBody.
  ///
  /// In en, this message translates to:
  /// **'Set these now or any time in Settings.'**
  String get onbAccessBody;

  /// No description provided for @onbAccessLargerText.
  ///
  /// In en, this message translates to:
  /// **'Larger text'**
  String get onbAccessLargerText;

  /// No description provided for @onbAccessLargerTextBody.
  ///
  /// In en, this message translates to:
  /// **'Bigger type across the app'**
  String get onbAccessLargerTextBody;

  /// No description provided for @onbAccessReduceMotion.
  ///
  /// In en, this message translates to:
  /// **'Reduce motion'**
  String get onbAccessReduceMotion;

  /// No description provided for @onbAccessReduceMotionBody.
  ///
  /// In en, this message translates to:
  /// **'Calmer screens with fewer animations'**
  String get onbAccessReduceMotionBody;

  /// No description provided for @onbAccessCaptions.
  ///
  /// In en, this message translates to:
  /// **'Captions and transcripts'**
  String get onbAccessCaptions;

  /// No description provided for @onbAccessCaptionsBody.
  ///
  /// In en, this message translates to:
  /// **'Shown on every audio and video session'**
  String get onbAccessCaptionsBody;

  /// No description provided for @onbIntroEye.
  ///
  /// In en, this message translates to:
  /// **'How it works'**
  String get onbIntroEye;

  /// No description provided for @onbIntroTitle.
  ///
  /// In en, this message translates to:
  /// **'What Mettafy can do with you'**
  String get onbIntroTitle;

  /// No description provided for @onbIntroBody.
  ///
  /// In en, this message translates to:
  /// **'Four kinds of support, used together or one at a time.'**
  String get onbIntroBody;

  /// No description provided for @onbIntroUnderstandTitle.
  ///
  /// In en, this message translates to:
  /// **'Understand where you are'**
  String get onbIntroUnderstandTitle;

  /// No description provided for @onbIntroUnderstandBody.
  ///
  /// In en, this message translates to:
  /// **'Short wellbeing checks that give you a picture, never a diagnosis.'**
  String get onbIntroUnderstandBody;

  /// No description provided for @onbIntroPractiseTitle.
  ///
  /// In en, this message translates to:
  /// **'Practise a little each day'**
  String get onbIntroPractiseTitle;

  /// No description provided for @onbIntroPractiseBody.
  ///
  /// In en, this message translates to:
  /// **'Yoga, breathing, meditation and sleep support sized to your day.'**
  String get onbIntroPractiseBody;

  /// No description provided for @onbIntroThinkTitle.
  ///
  /// In en, this message translates to:
  /// **'Think out loud'**
  String get onbIntroThinkTitle;

  /// No description provided for @onbIntroThinkBody.
  ///
  /// In en, this message translates to:
  /// **'An AI companion to talk things through at any hour.'**
  String get onbIntroThinkBody;

  /// No description provided for @onbIntroPersonTitle.
  ///
  /// In en, this message translates to:
  /// **'Reach a person'**
  String get onbIntroPersonTitle;

  /// No description provided for @onbIntroPersonBody.
  ///
  /// In en, this message translates to:
  /// **'Psychiatrists, psychologists and counsellors when you want human care.'**
  String get onbIntroPersonBody;

  /// No description provided for @onbGoalsEye.
  ///
  /// In en, this message translates to:
  /// **'Your goals'**
  String get onbGoalsEye;

  /// No description provided for @onbGoalsTitle.
  ///
  /// In en, this message translates to:
  /// **'What would you like more of?'**
  String get onbGoalsTitle;

  /// No description provided for @onbGoalsBody.
  ///
  /// In en, this message translates to:
  /// **'Choose as many as fit. This shapes your first routine.'**
  String get onbGoalsBody;

  /// No description provided for @onbGoalSleep.
  ///
  /// In en, this message translates to:
  /// **'Sleep better'**
  String get onbGoalSleep;

  /// No description provided for @onbGoalCalm.
  ///
  /// In en, this message translates to:
  /// **'Feel calmer'**
  String get onbGoalCalm;

  /// No description provided for @onbGoalStress.
  ///
  /// In en, this message translates to:
  /// **'Handle stress'**
  String get onbGoalStress;

  /// No description provided for @onbGoalMood.
  ///
  /// In en, this message translates to:
  /// **'Lift my mood'**
  String get onbGoalMood;

  /// No description provided for @onbGoalFocus.
  ///
  /// In en, this message translates to:
  /// **'Focus better'**
  String get onbGoalFocus;

  /// No description provided for @onbGoalHabit.
  ///
  /// In en, this message translates to:
  /// **'Build a daily habit'**
  String get onbGoalHabit;

  /// No description provided for @onbConcernsEye.
  ///
  /// In en, this message translates to:
  /// **'Right now'**
  String get onbConcernsEye;

  /// No description provided for @onbConcernsTitle.
  ///
  /// In en, this message translates to:
  /// **'Is anything weighing on you lately?'**
  String get onbConcernsTitle;

  /// No description provided for @onbConcernsBody.
  ///
  /// In en, this message translates to:
  /// **'Optional. Choose what applies.'**
  String get onbConcernsBody;

  /// No description provided for @onbConcernsWhy.
  ///
  /// In en, this message translates to:
  /// **'Why we ask: these answers only tailor suggestions. They are not a diagnosis and are never shared unless you choose to.'**
  String get onbConcernsWhy;

  /// No description provided for @onbConcernWindingDown.
  ///
  /// In en, this message translates to:
  /// **'Trouble winding down'**
  String get onbConcernWindingDown;

  /// No description provided for @onbConcernWorry.
  ///
  /// In en, this message translates to:
  /// **'Worry that is hard to switch off'**
  String get onbConcernWorry;

  /// No description provided for @onbConcernLowEnergy.
  ///
  /// In en, this message translates to:
  /// **'Low energy or mood'**
  String get onbConcernLowEnergy;

  /// No description provided for @onbConcernLonely.
  ///
  /// In en, this message translates to:
  /// **'Feeling lonely'**
  String get onbConcernLonely;

  /// No description provided for @onbConcernPressure.
  ///
  /// In en, this message translates to:
  /// **'Work or study pressure'**
  String get onbConcernPressure;

  /// No description provided for @onbDayEye.
  ///
  /// In en, this message translates to:
  /// **'Your day'**
  String get onbDayEye;

  /// No description provided for @onbDayTitle.
  ///
  /// In en, this message translates to:
  /// **'What does a usual day look like?'**
  String get onbDayTitle;

  /// No description provided for @onbDayBody.
  ///
  /// In en, this message translates to:
  /// **'So suggestions arrive at moments that suit you.'**
  String get onbDayBody;

  /// No description provided for @onbDayDesk.
  ///
  /// In en, this message translates to:
  /// **'Mostly at a desk'**
  String get onbDayDesk;

  /// No description provided for @onbDayOnFeet.
  ///
  /// In en, this message translates to:
  /// **'On my feet most of the day'**
  String get onbDayOnFeet;

  /// No description provided for @onbDayShifts.
  ///
  /// In en, this message translates to:
  /// **'Shifts or irregular hours'**
  String get onbDayShifts;

  /// No description provided for @onbDayCaring.
  ///
  /// In en, this message translates to:
  /// **'Caring for others at home'**
  String get onbDayCaring;

  /// No description provided for @onbDayStudying.
  ///
  /// In en, this message translates to:
  /// **'Studying'**
  String get onbDayStudying;

  /// No description provided for @onbSleepEye.
  ///
  /// In en, this message translates to:
  /// **'Sleep'**
  String get onbSleepEye;

  /// No description provided for @onbSleepTitle.
  ///
  /// In en, this message translates to:
  /// **'How has your sleep been this month?'**
  String get onbSleepTitle;

  /// No description provided for @onbSleepBody.
  ///
  /// In en, this message translates to:
  /// **'Choose the one that sounds most like you.'**
  String get onbSleepBody;

  /// No description provided for @onbSleepWhy.
  ///
  /// In en, this message translates to:
  /// **'Sleep answers help us time your wind-down. You can skip this and add it later.'**
  String get onbSleepWhy;

  /// No description provided for @onbSleepEasily.
  ///
  /// In en, this message translates to:
  /// **'I fall asleep easily'**
  String get onbSleepEasily;

  /// No description provided for @onbSleepSlow.
  ///
  /// In en, this message translates to:
  /// **'It takes me a while to fall asleep'**
  String get onbSleepSlow;

  /// No description provided for @onbSleepWakeNight.
  ///
  /// In en, this message translates to:
  /// **'I wake during the night'**
  String get onbSleepWakeNight;

  /// No description provided for @onbSleepWakeEarly.
  ///
  /// In en, this message translates to:
  /// **'I wake too early'**
  String get onbSleepWakeEarly;

  /// No description provided for @onbSleepVaries.
  ///
  /// In en, this message translates to:
  /// **'It changes a lot'**
  String get onbSleepVaries;

  /// No description provided for @onbExperienceEye.
  ///
  /// In en, this message translates to:
  /// **'Experience'**
  String get onbExperienceEye;

  /// No description provided for @onbExperienceTitle.
  ///
  /// In en, this message translates to:
  /// **'Have you tried yoga or meditation?'**
  String get onbExperienceTitle;

  /// No description provided for @onbExperienceBody.
  ///
  /// In en, this message translates to:
  /// **'There is no right level. We will meet you where you are.'**
  String get onbExperienceBody;

  /// No description provided for @onbExperienceNew.
  ///
  /// In en, this message translates to:
  /// **'New to both'**
  String get onbExperienceNew;

  /// No description provided for @onbExperienceYoga.
  ///
  /// In en, this message translates to:
  /// **'Some yoga'**
  String get onbExperienceYoga;

  /// No description provided for @onbExperienceMeditation.
  ///
  /// In en, this message translates to:
  /// **'Some meditation'**
  String get onbExperienceMeditation;

  /// No description provided for @onbExperienceRegular.
  ///
  /// In en, this message translates to:
  /// **'I practise regularly'**
  String get onbExperienceRegular;

  /// No description provided for @onbExperienceChair.
  ///
  /// In en, this message translates to:
  /// **'I prefer seated or chair practice'**
  String get onbExperienceChair;

  /// No description provided for @onbExperienceChairNote.
  ///
  /// In en, this message translates to:
  /// **'We will offer chair options first'**
  String get onbExperienceChairNote;

  /// No description provided for @onbPrefsEye.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get onbPrefsEye;

  /// No description provided for @onbPrefsTitle.
  ///
  /// In en, this message translates to:
  /// **'What would you enjoy doing?'**
  String get onbPrefsTitle;

  /// No description provided for @onbPrefsBody.
  ///
  /// In en, this message translates to:
  /// **'Pick a few to start. Your routine will lean on these.'**
  String get onbPrefsBody;

  /// No description provided for @onbPrefBreathing.
  ///
  /// In en, this message translates to:
  /// **'Breathing exercises'**
  String get onbPrefBreathing;

  /// No description provided for @onbPrefMeditation.
  ///
  /// In en, this message translates to:
  /// **'Guided meditation'**
  String get onbPrefMeditation;

  /// No description provided for @onbPrefYoga.
  ///
  /// In en, this message translates to:
  /// **'Gentle yoga'**
  String get onbPrefYoga;

  /// No description provided for @onbPrefSleepAudio.
  ///
  /// In en, this message translates to:
  /// **'Sleep audio'**
  String get onbPrefSleepAudio;

  /// No description provided for @onbPrefJournalling.
  ///
  /// In en, this message translates to:
  /// **'Journalling prompts'**
  String get onbPrefJournalling;

  /// No description provided for @onbPrefWalks.
  ///
  /// In en, this message translates to:
  /// **'Short walks'**
  String get onbPrefWalks;

  /// Eyebrow on the check introduction and the analysing step.
  ///
  /// In en, this message translates to:
  /// **'Wellbeing check'**
  String get onbCheckEye;

  /// No description provided for @onbAssessTitle.
  ///
  /// In en, this message translates to:
  /// **'A short check to start from'**
  String get onbAssessTitle;

  /// No description provided for @onbAssessBody.
  ///
  /// In en, this message translates to:
  /// **'Sixteen questions, about five minutes. It gives you a first picture and personalises your plan.'**
  String get onbAssessBody;

  /// No description provided for @onbAssessCta.
  ///
  /// In en, this message translates to:
  /// **'Start the check'**
  String get onbAssessCta;

  /// No description provided for @onbAssessLater.
  ///
  /// In en, this message translates to:
  /// **'Do this later'**
  String get onbAssessLater;

  /// No description provided for @onbAssessScreeningTitle.
  ///
  /// In en, this message translates to:
  /// **'A screening, not a diagnosis'**
  String get onbAssessScreeningTitle;

  /// No description provided for @onbAssessScreeningBody.
  ///
  /// In en, this message translates to:
  /// **'Only a qualified professional can diagnose.'**
  String get onbAssessScreeningBody;

  /// No description provided for @onbAssessPauseTitle.
  ///
  /// In en, this message translates to:
  /// **'Pause whenever you need'**
  String get onbAssessPauseTitle;

  /// No description provided for @onbAssessPauseBody.
  ///
  /// In en, this message translates to:
  /// **'Your answers are saved and you can come back.'**
  String get onbAssessPauseBody;

  /// No description provided for @onbAssessPrivateTitle.
  ///
  /// In en, this message translates to:
  /// **'Private to you'**
  String get onbAssessPrivateTitle;

  /// No description provided for @onbAssessPrivateBody.
  ///
  /// In en, this message translates to:
  /// **'Nobody sees your answers unless you share them.'**
  String get onbAssessPrivateBody;

  /// No description provided for @onbConsentEye.
  ///
  /// In en, this message translates to:
  /// **'Consent and privacy'**
  String get onbConsentEye;

  /// No description provided for @onbConsentTitle.
  ///
  /// In en, this message translates to:
  /// **'Your data, your choices'**
  String get onbConsentTitle;

  /// No description provided for @onbConsentBody.
  ///
  /// In en, this message translates to:
  /// **'The first two are needed for the check to work. The rest are up to you.'**
  String get onbConsentBody;

  /// No description provided for @onbConsentCta.
  ///
  /// In en, this message translates to:
  /// **'Agree and continue'**
  String get onbConsentCta;

  /// No description provided for @onbConsentWhy.
  ///
  /// In en, this message translates to:
  /// **'You can change any of these in Settings and delete your data whenever you like.'**
  String get onbConsentWhy;

  /// No description provided for @onbConsentProcess.
  ///
  /// In en, this message translates to:
  /// **'Process my answers to show my results'**
  String get onbConsentProcess;

  /// No description provided for @onbConsentProcessNote.
  ///
  /// In en, this message translates to:
  /// **'Needed for the wellbeing check'**
  String get onbConsentProcessNote;

  /// No description provided for @onbConsentPersonalise.
  ///
  /// In en, this message translates to:
  /// **'Use my answers to personalise suggestions'**
  String get onbConsentPersonalise;

  /// No description provided for @onbConsentPersonaliseNote.
  ///
  /// In en, this message translates to:
  /// **'Needed for personalisation'**
  String get onbConsentPersonaliseNote;

  /// No description provided for @onbConsentCompanion.
  ///
  /// In en, this message translates to:
  /// **'Let the AI companion refer to my results'**
  String get onbConsentCompanion;

  /// No description provided for @onbConsentResearch.
  ///
  /// In en, this message translates to:
  /// **'Help improve Mettafy with anonymised data'**
  String get onbConsentResearch;

  /// No description provided for @onbConsentNeeded.
  ///
  /// In en, this message translates to:
  /// **'The wellbeing check needs the first two. You can still carry on without the check.'**
  String get onbConsentNeeded;

  /// No description provided for @onbContinueWithoutCheck.
  ///
  /// In en, this message translates to:
  /// **'Continue without the check'**
  String get onbContinueWithoutCheck;

  /// No description provided for @onbMediaConsentTitle.
  ///
  /// In en, this message translates to:
  /// **'Voice and video check-ins'**
  String get onbMediaConsentTitle;

  /// No description provided for @onbMediaConsentNote.
  ///
  /// In en, this message translates to:
  /// **'Optional · asked separately'**
  String get onbMediaConsentNote;

  /// No description provided for @onbMediaConsentBody.
  ///
  /// In en, this message translates to:
  /// **'Lets you try short guided recordings later. Nothing is recorded until you start one, a missing recording never holds anything back, and you can withdraw this at any time in Settings.'**
  String get onbMediaConsentBody;

  /// Wellbeing check progress.
  ///
  /// In en, this message translates to:
  /// **'Question {number} of {total}'**
  String onbQuestionOf(int number, int total);

  /// No description provided for @onbNextQuestion.
  ///
  /// In en, this message translates to:
  /// **'Next question'**
  String get onbNextQuestion;

  /// No description provided for @onbPauseCheck.
  ///
  /// In en, this message translates to:
  /// **'Pause and finish later'**
  String get onbPauseCheck;

  /// No description provided for @onbSkipQuestion.
  ///
  /// In en, this message translates to:
  /// **'Skip this question'**
  String get onbSkipQuestion;

  /// No description provided for @onbFinishCheck.
  ///
  /// In en, this message translates to:
  /// **'Finish the check'**
  String get onbFinishCheck;

  /// No description provided for @onbCheckPausedToast.
  ///
  /// In en, this message translates to:
  /// **'Your answers are saved. Pick up the check any time from Assess.'**
  String get onbCheckPausedToast;

  /// No description provided for @onbAnalysingTitle.
  ///
  /// In en, this message translates to:
  /// **'Putting your answers together'**
  String get onbAnalysingTitle;

  /// No description provided for @onbAnalysingBody.
  ///
  /// In en, this message translates to:
  /// **'This takes a few seconds. Nothing leaves your account.'**
  String get onbAnalysingBody;

  /// No description provided for @onbAnalysingCta.
  ///
  /// In en, this message translates to:
  /// **'See my starting picture'**
  String get onbAnalysingCta;

  /// Screen reader announcement.
  ///
  /// In en, this message translates to:
  /// **'Your starting picture is ready'**
  String get onbAnalysingReadyLabel;

  /// Screen reader label while answers are processed.
  ///
  /// In en, this message translates to:
  /// **'Working'**
  String get onbAnalysingWorking;

  /// Shown when the wellbeing profile is ready.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get onbAnalysingReady;

  /// No description provided for @onbProfileEye.
  ///
  /// In en, this message translates to:
  /// **'Your wellbeing profile'**
  String get onbProfileEye;

  /// No description provided for @onbProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Your starting picture'**
  String get onbProfileTitle;

  /// No description provided for @onbProfileBody.
  ///
  /// In en, this message translates to:
  /// **'Based on what you told us today. This is a screening, not a diagnosis.'**
  String get onbProfileBody;

  /// Starting-picture step when the onboarding wellbeing check could not be scored (offline, server error). "Assess" is the app area name.
  ///
  /// In en, this message translates to:
  /// **'We could not score your check just now. You can take it any time from Assess.'**
  String get onbProfileUnavailable;

  /// No description provided for @onbRecsEye.
  ///
  /// In en, this message translates to:
  /// **'Recommended for you'**
  String get onbRecsEye;

  /// No description provided for @onbRecsTitle.
  ///
  /// In en, this message translates to:
  /// **'Where we suggest you begin'**
  String get onbRecsTitle;

  /// No description provided for @onbRecsBody.
  ///
  /// In en, this message translates to:
  /// **'Your daily plan starts from what you told us. Each suggestion in it says why it is there.'**
  String get onbRecsBody;

  /// Under each goal the person picked during onboarding (the "Where we suggest you begin" step).
  ///
  /// In en, this message translates to:
  /// **'You chose this. Your daily plan takes it into account.'**
  String get onbRecsGoalBody;

  /// The "Where we suggest you begin" step when no goal was picked.
  ///
  /// In en, this message translates to:
  /// **'You did not pick a goal, so your plan starts with a gentle mix. Each suggestion still says why it is there.'**
  String get onbRecsNoGoals;

  /// No description provided for @onbRoutineEye.
  ///
  /// In en, this message translates to:
  /// **'Your first routine'**
  String get onbRoutineEye;

  /// Title of the first-routine step.
  ///
  /// In en, this message translates to:
  /// **'{minutes, plural, =1{A day that fits in 1 minute} other{A day that fits in {minutes} minutes}}'**
  String onbRoutineTitle(int minutes);

  /// Routine title when every item is removed.
  ///
  /// In en, this message translates to:
  /// **'A lighter day, for now'**
  String get onbRoutineLighter;

  /// No description provided for @onbRoutineBody.
  ///
  /// In en, this message translates to:
  /// **'Swap or skip anything, any day. A lighter plan is always one tap away.'**
  String get onbRoutineBody;

  /// Minutes a time of day adds to the daily practice time, on the first-routine step.
  ///
  /// In en, this message translates to:
  /// **'About {minutes} min'**
  String onbRoutineSlotBody(int minutes);

  /// No description provided for @onbRoutineCta.
  ///
  /// In en, this message translates to:
  /// **'Looks good'**
  String get onbRoutineCta;

  /// No description provided for @onbRoutineEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit routine'**
  String get onbRoutineEdit;

  /// No description provided for @onbRoutineEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing planned yet. Add one small thing whenever you like from My Wellness.'**
  String get onbRoutineEmpty;

  /// No description provided for @onbEditRoutineTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit your first routine'**
  String get onbEditRoutineTitle;

  /// No description provided for @onbEditRoutineBody.
  ///
  /// In en, this message translates to:
  /// **'Keep what helps. You can swap or skip anything later, any day.'**
  String get onbEditRoutineBody;

  /// No description provided for @onbDoneEye.
  ///
  /// In en, this message translates to:
  /// **'All set'**
  String get onbDoneEye;

  /// No description provided for @onbDoneTitleShort.
  ///
  /// In en, this message translates to:
  /// **'You are ready'**
  String get onbDoneTitleShort;

  /// Completion heading with the person's first name.
  ///
  /// In en, this message translates to:
  /// **'You are ready, {name}'**
  String onbDoneTitle(String name);

  /// No description provided for @onbDoneBody.
  ///
  /// In en, this message translates to:
  /// **'Your routine starts today, and the companion is here whenever you want to talk.'**
  String get onbDoneBody;

  /// No description provided for @onbGoHome.
  ///
  /// In en, this message translates to:
  /// **'Go to Home'**
  String get onbGoHome;

  /// Onboarding progress chapter name (one of four).
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get onbChapterAccount;

  /// Onboarding progress chapter name (one of four).
  ///
  /// In en, this message translates to:
  /// **'About you'**
  String get onbChapterAboutYou;

  /// Onboarding progress chapter name (one of four).
  ///
  /// In en, this message translates to:
  /// **'Check-in'**
  String get onbChapterCheck;

  /// Onboarding progress chapter name (one of four).
  ///
  /// In en, this message translates to:
  /// **'Your plan'**
  String get onbChapterPlan;

  /// Home setup card (setupCardTitle).
  ///
  /// In en, this message translates to:
  /// **'Make Mettafy yours'**
  String get setupCardTitle;

  /// Home setup card (setupCardBody).
  ///
  /// In en, this message translates to:
  /// **'Three short parts so your suggestions fit you. Do them in any order, whenever suits you.'**
  String get setupCardBody;

  /// Home setup card (setupAboutTime).
  ///
  /// In en, this message translates to:
  /// **'About 2 minutes'**
  String get setupAboutTime;

  /// Home setup card (setupCheckTime).
  ///
  /// In en, this message translates to:
  /// **'About 5 minutes'**
  String get setupCheckTime;

  /// Home setup card (setupRoutineTime).
  ///
  /// In en, this message translates to:
  /// **'About 1 minute'**
  String get setupRoutineTime;

  /// Home setup card (setupProgress).
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} done'**
  String setupProgress(int done, int total);

  /// Home setup card (setupNotNow).
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get setupNotNow;

  /// Home setup card (setupDoneTitle).
  ///
  /// In en, this message translates to:
  /// **'You\'re all set'**
  String get setupDoneTitle;

  /// Home setup card (setupDoneBody).
  ///
  /// In en, this message translates to:
  /// **'Mettafy now fits what you told it. You can change any of it in Settings.'**
  String get setupDoneBody;

  /// Home setup card (setupGotIt).
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get setupGotIt;

  /// Home setup card (setupSaved).
  ///
  /// In en, this message translates to:
  /// **'Saved. Your suggestions now use this.'**
  String get setupSaved;

  /// Reminder time slot name
  ///
  /// In en, this message translates to:
  /// **'Morning'**
  String get profSlotMorning;

  /// No description provided for @profSlotMorningDetail.
  ///
  /// In en, this message translates to:
  /// **'Gentle stretch and a check-in'**
  String get profSlotMorningDetail;

  /// Reminder time slot name
  ///
  /// In en, this message translates to:
  /// **'Midday'**
  String get profSlotMidday;

  /// No description provided for @profSlotMiddayDetail.
  ///
  /// In en, this message translates to:
  /// **'A short breathing reset'**
  String get profSlotMiddayDetail;

  /// Reminder time slot name
  ///
  /// In en, this message translates to:
  /// **'Evening'**
  String get profSlotEvening;

  /// No description provided for @profSlotEveningDetail.
  ///
  /// In en, this message translates to:
  /// **'How was today?'**
  String get profSlotEveningDetail;

  /// Reminder time slot name, before sleep
  ///
  /// In en, this message translates to:
  /// **'Wind-down'**
  String get profSlotWindDown;

  /// No description provided for @profSlotWindDownDetail.
  ///
  /// In en, this message translates to:
  /// **'Body scan for sleep'**
  String get profSlotWindDownDetail;

  /// No description provided for @profTopicAppointments.
  ///
  /// In en, this message translates to:
  /// **'Appointment reminders'**
  String get profTopicAppointments;

  /// No description provided for @profTopicAppointmentsDetail.
  ///
  /// In en, this message translates to:
  /// **'The day before and 10 minutes before'**
  String get profTopicAppointmentsDetail;

  /// No description provided for @profTopicResults.
  ///
  /// In en, this message translates to:
  /// **'Results ready'**
  String get profTopicResults;

  /// No description provided for @profTopicResultsDetail.
  ///
  /// In en, this message translates to:
  /// **'When a check or report is ready to read'**
  String get profTopicResultsDetail;

  /// No description provided for @profTopicInsights.
  ///
  /// In en, this message translates to:
  /// **'Weekly review'**
  String get profTopicInsights;

  /// No description provided for @profTopicInsightsDetail.
  ///
  /// In en, this message translates to:
  /// **'Sunday evening, a short look at your week'**
  String get profTopicInsightsDetail;

  /// No description provided for @profTopicCompanion.
  ///
  /// In en, this message translates to:
  /// **'Companion check-ins'**
  String get profTopicCompanion;

  /// No description provided for @profTopicCompanionDetail.
  ///
  /// In en, this message translates to:
  /// **'An occasional nudge to pick up a conversation'**
  String get profTopicCompanionDetail;

  /// No description provided for @profConsentAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Run my account'**
  String get profConsentAccountTitle;

  /// No description provided for @profConsentAccountBody.
  ///
  /// In en, this message translates to:
  /// **'Store my profile, check-ins and results so Mettafy works for me.'**
  String get profConsentAccountBody;

  /// No description provided for @profConsentPersonalisationTitle.
  ///
  /// In en, this message translates to:
  /// **'Personalise suggestions'**
  String get profConsentPersonalisationTitle;

  /// No description provided for @profConsentPersonalisationBody.
  ///
  /// In en, this message translates to:
  /// **'Use my answers and activity to shape routines, suggestions and trends.'**
  String get profConsentPersonalisationBody;

  /// No description provided for @profConsentClinicalTitle.
  ///
  /// In en, this message translates to:
  /// **'Share with my professional'**
  String get profConsentClinicalTitle;

  /// No description provided for @profConsentClinicalBody.
  ///
  /// In en, this message translates to:
  /// **'Let {pro} see the results and summaries I choose, for booked consultations only.'**
  String profConsentClinicalBody(String pro);

  /// No description provided for @profConsentAiTitle.
  ///
  /// In en, this message translates to:
  /// **'AI processing'**
  String get profConsentAiTitle;

  /// No description provided for @profConsentAiBody.
  ///
  /// In en, this message translates to:
  /// **'Let the AI companion read my results and check-ins to answer me. It is not a clinician.'**
  String get profConsentAiBody;

  /// No description provided for @profConsentAudioTitle.
  ///
  /// In en, this message translates to:
  /// **'Voice recording'**
  String get profConsentAudioTitle;

  /// No description provided for @profConsentAudioBody.
  ///
  /// In en, this message translates to:
  /// **'Record my voice for voice check-ins. Not kept unless I choose, then deleted after 7 days.'**
  String get profConsentAudioBody;

  /// No description provided for @profConsentVideoTitle.
  ///
  /// In en, this message translates to:
  /// **'Video recording'**
  String get profConsentVideoTitle;

  /// No description provided for @profConsentVideoBody.
  ///
  /// In en, this message translates to:
  /// **'Record video for a check-in. Used for that session only, never analysed for emotion.'**
  String get profConsentVideoBody;

  /// No description provided for @profConsentRemindersTitle.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get profConsentRemindersTitle;

  /// No description provided for @profConsentRemindersBody.
  ///
  /// In en, this message translates to:
  /// **'Send me gentle reminders for my routine and appointments.'**
  String get profConsentRemindersBody;

  /// No description provided for @profConsentImprovementTitle.
  ///
  /// In en, this message translates to:
  /// **'Help improve Mettafy'**
  String get profConsentImprovementTitle;

  /// No description provided for @profConsentImprovementBody.
  ///
  /// In en, this message translates to:
  /// **'Use de-identified, aggregated data for research and to improve the product. Never used to train models on my clinical or media data.'**
  String get profConsentImprovementBody;

  /// Stands in for a professional's name inside sentences, before any booking
  ///
  /// In en, this message translates to:
  /// **'your professional'**
  String get profYourProfessional;

  /// Where a consent choice was made
  ///
  /// In en, this message translates to:
  /// **'Onboarding'**
  String get profViaOnboarding;

  /// Where a consent choice was made
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get profViaSettings;

  /// Where a consent choice was made
  ///
  /// In en, this message translates to:
  /// **'Voice check-in'**
  String get profViaVoiceCheckIn;

  /// Where a consent choice was made
  ///
  /// In en, this message translates to:
  /// **'Booking'**
  String get profViaBooking;

  /// Where a consent choice was made (the AI companion)
  ///
  /// In en, this message translates to:
  /// **'Companion'**
  String get profViaCompanion;

  /// No description provided for @profRetRecordings.
  ///
  /// In en, this message translates to:
  /// **'Voice and video recordings'**
  String get profRetRecordings;

  /// No description provided for @profRetRecordingsKept.
  ///
  /// In en, this message translates to:
  /// **'Not kept unless you choose'**
  String get profRetRecordingsKept;

  /// No description provided for @profRetRecordingsDetail.
  ///
  /// In en, this message translates to:
  /// **'If you keep a recording, it is deleted after 7 days.'**
  String get profRetRecordingsDetail;

  /// No description provided for @profRetConversations.
  ///
  /// In en, this message translates to:
  /// **'Companion conversations'**
  String get profRetConversations;

  /// No description provided for @profRetConversationsKept.
  ///
  /// In en, this message translates to:
  /// **'Until you delete them'**
  String get profRetConversationsKept;

  /// No description provided for @profRetConversationsDetail.
  ///
  /// In en, this message translates to:
  /// **'Delete one or all at any time.'**
  String get profRetConversationsDetail;

  /// No description provided for @profRetCheckIns.
  ///
  /// In en, this message translates to:
  /// **'Check-ins and mood'**
  String get profRetCheckIns;

  /// No description provided for @profRetWhileOpen.
  ///
  /// In en, this message translates to:
  /// **'While your account is open'**
  String get profRetWhileOpen;

  /// No description provided for @profRetDeletedWithAccount.
  ///
  /// In en, this message translates to:
  /// **'Deleted with your account.'**
  String get profRetDeletedWithAccount;

  /// No description provided for @profRetScreening.
  ///
  /// In en, this message translates to:
  /// **'Screening results'**
  String get profRetScreening;

  /// No description provided for @profRetClinicalNotes.
  ///
  /// In en, this message translates to:
  /// **'Clinical notes'**
  String get profRetClinicalNotes;

  /// No description provided for @profRetClinicalNotesKept.
  ///
  /// In en, this message translates to:
  /// **'As the law requires'**
  String get profRetClinicalNotesKept;

  /// No description provided for @profRetClinicalNotesDetail.
  ///
  /// In en, this message translates to:
  /// **'Written and held by your professional under medical record rules.'**
  String get profRetClinicalNotesDetail;

  /// No description provided for @profSeeYou.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get profSeeYou;

  /// No description provided for @profSeeYouSees.
  ///
  /// In en, this message translates to:
  /// **'Everything in your account.'**
  String get profSeeYouSees;

  /// No description provided for @profSeePro.
  ///
  /// In en, this message translates to:
  /// **'Your professional'**
  String get profSeePro;

  /// No description provided for @profSeeProSees.
  ///
  /// In en, this message translates to:
  /// **'Only what you share for a booked consultation. Access ends when you stop sharing.'**
  String get profSeeProSees;

  /// No description provided for @profSeeProNever.
  ///
  /// In en, this message translates to:
  /// **'Your companion conversations, unless you share a summary.'**
  String get profSeeProNever;

  /// No description provided for @profSeeAi.
  ///
  /// In en, this message translates to:
  /// **'AI companion'**
  String get profSeeAi;

  /// No description provided for @profSeeAiSees.
  ///
  /// In en, this message translates to:
  /// **'Your results and check-ins, while AI processing is on.'**
  String get profSeeAiSees;

  /// No description provided for @profSeeAiNever.
  ///
  /// In en, this message translates to:
  /// **'Clinical notes. It can read a shared care plan but never change it.'**
  String get profSeeAiNever;

  /// No description provided for @profSeeAdmins.
  ///
  /// In en, this message translates to:
  /// **'Mettafy administrators'**
  String get profSeeAdmins;

  /// No description provided for @profSeeAdminsSees.
  ///
  /// In en, this message translates to:
  /// **'Account status and safety events, for governance.'**
  String get profSeeAdminsSees;

  /// No description provided for @profSeeAdminsNever.
  ///
  /// In en, this message translates to:
  /// **'The body of any note, result or conversation.'**
  String get profSeeAdminsNever;

  /// No description provided for @profSeeOthers.
  ///
  /// In en, this message translates to:
  /// **'Employers and others'**
  String get profSeeOthers;

  /// No description provided for @profSeeOthersSees.
  ///
  /// In en, this message translates to:
  /// **'Nothing about you.'**
  String get profSeeOthersSees;

  /// No description provided for @profSeeOthersNever.
  ///
  /// In en, this message translates to:
  /// **'Any individual data, ever.'**
  String get profSeeOthersNever;

  /// No description provided for @profGrantNothing.
  ///
  /// In en, this message translates to:
  /// **'Nothing right now'**
  String get profGrantNothing;

  /// Shared data category, lower case, joined in a list
  ///
  /// In en, this message translates to:
  /// **'screening results'**
  String get profGrantCatScreening;

  /// Shared data category, lower case, joined in a list
  ///
  /// In en, this message translates to:
  /// **'trends'**
  String get profGrantCatTrends;

  /// Shared data category, joined in a list
  ///
  /// In en, this message translates to:
  /// **'AI summaries'**
  String get profGrantCatAiSummaries;

  /// Shared data category, lower case, joined in a list
  ///
  /// In en, this message translates to:
  /// **'check-ins'**
  String get profGrantCatCheckIns;

  /// No description provided for @profGoalSleep.
  ///
  /// In en, this message translates to:
  /// **'Sleep better'**
  String get profGoalSleep;

  /// No description provided for @profGoalCalm.
  ///
  /// In en, this message translates to:
  /// **'Feel calmer'**
  String get profGoalCalm;

  /// No description provided for @profGoalStress.
  ///
  /// In en, this message translates to:
  /// **'Handle stress'**
  String get profGoalStress;

  /// No description provided for @profGoalMood.
  ///
  /// In en, this message translates to:
  /// **'Lift my mood'**
  String get profGoalMood;

  /// No description provided for @profGoalFocus.
  ///
  /// In en, this message translates to:
  /// **'Focus better'**
  String get profGoalFocus;

  /// No description provided for @profGoalHabit.
  ///
  /// In en, this message translates to:
  /// **'Build a daily habit'**
  String get profGoalHabit;

  /// No description provided for @profDeviceBrowser.
  ///
  /// In en, this message translates to:
  /// **'This browser'**
  String get profDeviceBrowser;

  /// No description provided for @profDevicePhone.
  ///
  /// In en, this message translates to:
  /// **'This phone'**
  String get profDevicePhone;

  /// No description provided for @profDeviceIos.
  ///
  /// In en, this message translates to:
  /// **'This iPhone or iPad'**
  String get profDeviceIos;

  /// No description provided for @profDeviceWindows.
  ///
  /// In en, this message translates to:
  /// **'This Windows computer'**
  String get profDeviceWindows;

  /// No description provided for @profDeviceMac.
  ///
  /// In en, this message translates to:
  /// **'This Mac'**
  String get profDeviceMac;

  /// No description provided for @profDeviceOther.
  ///
  /// In en, this message translates to:
  /// **'This device'**
  String get profDeviceOther;

  /// No description provided for @profDeviceActiveNow.
  ///
  /// In en, this message translates to:
  /// **'Active now'**
  String get profDeviceActiveNow;

  /// Resource topic filter: all topics
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get profTopicAll;

  /// Resource topic filter
  ///
  /// In en, this message translates to:
  /// **'Sleep'**
  String get profTopicSleep;

  /// Resource topic filter
  ///
  /// In en, this message translates to:
  /// **'Stress'**
  String get profTopicStress;

  /// Resource topic filter
  ///
  /// In en, this message translates to:
  /// **'Mood'**
  String get profTopicMood;

  /// Resource topic filter
  ///
  /// In en, this message translates to:
  /// **'Getting care'**
  String get profTopicCare;

  /// Resource topic filter
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get profTopicPrivacy;

  /// No description provided for @profGuideSleepTitle.
  ///
  /// In en, this message translates to:
  /// **'Why winding down takes time'**
  String get profGuideSleepTitle;

  /// No description provided for @profGuideSleepSummary.
  ///
  /// In en, this message translates to:
  /// **'What happens in the hour before sleep, and three small ways to help it along.'**
  String get profGuideSleepSummary;

  /// No description provided for @profGuideSleepBody1.
  ///
  /// In en, this message translates to:
  /// **'Your body starts preparing for sleep well before you lie down. Bright screens, work messages and busy thoughts can push that process later.'**
  String get profGuideSleepBody1;

  /// No description provided for @profGuideSleepBody2.
  ///
  /// In en, this message translates to:
  /// **'Try a fixed wind-down time, dim lights after it, and a short body scan once you are in bed.'**
  String get profGuideSleepBody2;

  /// No description provided for @profGuideSleepBody3.
  ///
  /// In en, this message translates to:
  /// **'If sleep problems last for several weeks or affect your days, talk to a professional.'**
  String get profGuideSleepBody3;

  /// No description provided for @profGuideStressTitle.
  ///
  /// In en, this message translates to:
  /// **'Stress: what it is and what helps'**
  String get profGuideStressTitle;

  /// No description provided for @profGuideStressSummary.
  ///
  /// In en, this message translates to:
  /// **'Stress is a normal response. Here is how to notice it early and bring it down.'**
  String get profGuideStressSummary;

  /// No description provided for @profGuideStressBody1.
  ///
  /// In en, this message translates to:
  /// **'Short bursts of stress help us act. When it stays switched on, sleep, mood and focus can suffer.'**
  String get profGuideStressBody1;

  /// No description provided for @profGuideStressBody2.
  ///
  /// In en, this message translates to:
  /// **'Slow breathing with a longer out-breath, a short walk or naming what you feel can lower it in minutes.'**
  String get profGuideStressBody2;

  /// No description provided for @profGuideLowTitle.
  ///
  /// In en, this message translates to:
  /// **'Low days and how to meet them'**
  String get profGuideLowTitle;

  /// No description provided for @profGuideLowSummary.
  ///
  /// In en, this message translates to:
  /// **'Small steps for days when everything feels heavy.'**
  String get profGuideLowSummary;

  /// No description provided for @profGuideLowBody1.
  ///
  /// In en, this message translates to:
  /// **'On a low day, aim small: one glass of water, one message to a friend, five minutes outside.'**
  String get profGuideLowBody1;

  /// No description provided for @profGuideLowBody2.
  ///
  /// In en, this message translates to:
  /// **'If low mood lasts most days for two weeks or more, a professional can help.'**
  String get profGuideLowBody2;

  /// No description provided for @profGuideChooseTitle.
  ///
  /// In en, this message translates to:
  /// **'Choosing a professional'**
  String get profGuideChooseTitle;

  /// No description provided for @profGuideChooseSummary.
  ///
  /// In en, this message translates to:
  /// **'Psychiatrist, psychologist or counsellor? What each does and how to choose.'**
  String get profGuideChooseSummary;

  /// No description provided for @profGuideChooseBody1.
  ///
  /// In en, this message translates to:
  /// **'Psychiatrists are medical doctors who can diagnose and prescribe. Psychologists and counsellors offer talking therapies.'**
  String get profGuideChooseBody1;

  /// No description provided for @profGuideChooseBody2.
  ///
  /// In en, this message translates to:
  /// **'You can filter by language, time of day and mode, and change professionals at any time.'**
  String get profGuideChooseBody2;

  /// No description provided for @profGuideScreeningTitle.
  ///
  /// In en, this message translates to:
  /// **'What a screening result means'**
  String get profGuideScreeningTitle;

  /// No description provided for @profGuideScreeningSummary.
  ///
  /// In en, this message translates to:
  /// **'A screening result is a starting point for a conversation, not a diagnosis.'**
  String get profGuideScreeningSummary;

  /// No description provided for @profGuideScreeningBody1.
  ///
  /// In en, this message translates to:
  /// **'Questionnaires point to areas worth attention. Only a qualified professional can make a diagnosis.'**
  String get profGuideScreeningBody1;

  /// No description provided for @profGuideScreeningBody2.
  ///
  /// In en, this message translates to:
  /// **'Results are shown in neutral bands and you decide who sees them.'**
  String get profGuideScreeningBody2;

  /// No description provided for @profGuideDataTitle.
  ///
  /// In en, this message translates to:
  /// **'Your data, your choice'**
  String get profGuideDataTitle;

  /// No description provided for @profGuideDataSummary.
  ///
  /// In en, this message translates to:
  /// **'What Mettafy keeps, for how long, and how to take it with you.'**
  String get profGuideDataSummary;

  /// No description provided for @profGuideDataBody1.
  ///
  /// In en, this message translates to:
  /// **'Each use of your data has its own consent, and you can turn any optional one off.'**
  String get profGuideDataBody1;

  /// No description provided for @profGuideDataBody2.
  ///
  /// In en, this message translates to:
  /// **'Export a copy or request deletion in Settings, Privacy and data.'**
  String get profGuideDataBody2;

  /// No description provided for @profFaqTherapyQ.
  ///
  /// In en, this message translates to:
  /// **'Is Mettafy a replacement for therapy?'**
  String get profFaqTherapyQ;

  /// No description provided for @profFaqTherapyA.
  ///
  /// In en, this message translates to:
  /// **'No. Mettafy supports your wellbeing day to day and helps you reach qualified professionals. It does not diagnose or treat.'**
  String get profFaqTherapyA;

  /// No description provided for @profFaqClinicianQ.
  ///
  /// In en, this message translates to:
  /// **'Is the AI companion a clinician?'**
  String get profFaqClinicianQ;

  /// No description provided for @profFaqClinicianA.
  ///
  /// In en, this message translates to:
  /// **'No. The companion is an AI. It can help you reflect and find activities, and it will point you to people when that would help.'**
  String get profFaqClinicianA;

  /// No description provided for @profFaqWatchQ.
  ///
  /// In en, this message translates to:
  /// **'Does anyone watch my conversations?'**
  String get profFaqWatchQ;

  /// No description provided for @profFaqWatchA.
  ///
  /// In en, this message translates to:
  /// **'No one monitors your conversations in real time. Mettafy is not an emergency service. If you need urgent help, use Help now.'**
  String get profFaqWatchA;

  /// No description provided for @profFaqResultsQ.
  ///
  /// In en, this message translates to:
  /// **'Who can see my results?'**
  String get profFaqResultsQ;

  /// No description provided for @profFaqResultsA.
  ///
  /// In en, this message translates to:
  /// **'Only you, unless you choose to share them with a professional for a booked consultation. You can stop sharing at any time.'**
  String get profFaqResultsA;

  /// No description provided for @profFaqCrisisQ.
  ///
  /// In en, this message translates to:
  /// **'Is crisis support part of Pro?'**
  String get profFaqCrisisQ;

  /// No description provided for @profFaqCrisisA.
  ///
  /// In en, this message translates to:
  /// **'No. Help now, crisis lines and grounding exercises are free for everyone, always.'**
  String get profFaqCrisisA;

  /// No description provided for @profFaqDeleteQ.
  ///
  /// In en, this message translates to:
  /// **'How do I delete my data?'**
  String get profFaqDeleteQ;

  /// No description provided for @profFaqDeleteA.
  ///
  /// In en, this message translates to:
  /// **'Go to Settings, Privacy and data. Recordings, conversations and results can each be deleted in one step, or you can delete your whole account.'**
  String get profFaqDeleteA;

  /// No description provided for @profProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profProfileTitle;

  /// No description provided for @profSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get profSettingsTitle;

  /// No description provided for @profDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Mettafy supports wellbeing. It does not diagnose.'**
  String get profDisclaimer;

  /// No description provided for @profResourcesTitle.
  ///
  /// In en, this message translates to:
  /// **'Resources'**
  String get profResourcesTitle;

  /// No description provided for @profResourcesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Guides, answers and people to call.'**
  String get profResourcesSubtitle;

  /// No description provided for @profGuidesHeader.
  ///
  /// In en, this message translates to:
  /// **'Guides'**
  String get profGuidesHeader;

  /// No description provided for @profCommonQuestions.
  ///
  /// In en, this message translates to:
  /// **'Common questions'**
  String get profCommonQuestions;

  /// Screen reader label for the account card
  ///
  /// In en, this message translates to:
  /// **'Account, {name}'**
  String profAccountCardLabel(String name);

  /// Settings group heading
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get profGroupAccount;

  /// No description provided for @profPlanProSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Mettafy Pro. Help now is always free'**
  String get profPlanProSubtitle;

  /// No description provided for @profPlanFreeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Free plan. Help now is always free'**
  String get profPlanFreeSubtitle;

  /// Settings group heading
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get profGroupPrivacy;

  /// Settings group heading
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get profGroupPreferences;

  /// Light/dark theme setting
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get profAppearance;

  /// Settings group heading
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get profGroupSupport;

  /// Name of the crisis help feature; keep consistent with the app's Help now
  ///
  /// In en, this message translates to:
  /// **'Help now'**
  String get profHelpNow;

  /// No description provided for @profHelpNowSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Crisis lines and grounding. Always free.'**
  String get profHelpNowSubtitle;

  /// Settings section title
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get profSecAccount;

  /// No description provided for @profSecAccountSub.
  ///
  /// In en, this message translates to:
  /// **'Name, email, sign-in and devices'**
  String get profSecAccountSub;

  /// No description provided for @profSecAccountIntro.
  ///
  /// In en, this message translates to:
  /// **'The details that identify you, and the devices signed in.'**
  String get profSecAccountIntro;

  /// Settings section title
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get profSecNotifications;

  /// No description provided for @profSecNotificationsSub.
  ///
  /// In en, this message translates to:
  /// **'Reminders, quiet hours, pause all'**
  String get profSecNotificationsSub;

  /// No description provided for @profSecNotificationsIntro.
  ///
  /// In en, this message translates to:
  /// **'Choose when Mettafy may nudge you. Notifications never show results, professional names or conversation text on the lock screen.'**
  String get profSecNotificationsIntro;

  /// Settings section title
  ///
  /// In en, this message translates to:
  /// **'Privacy and data'**
  String get profSecPrivacy;

  /// No description provided for @profSecPrivacySub.
  ///
  /// In en, this message translates to:
  /// **'Access, export, delete and retention'**
  String get profSecPrivacySub;

  /// No description provided for @profSecPrivacyIntro.
  ///
  /// In en, this message translates to:
  /// **'You own your data. See what is held, take a copy, or ask us to delete it.'**
  String get profSecPrivacyIntro;

  /// Settings section title
  ///
  /// In en, this message translates to:
  /// **'Consents'**
  String get profSecConsents;

  /// No description provided for @profSecConsentsSub.
  ///
  /// In en, this message translates to:
  /// **'What you agreed to, when, and how to change it'**
  String get profSecConsentsSub;

  /// No description provided for @profSecConsentsIntro.
  ///
  /// In en, this message translates to:
  /// **'Each use of your data has its own consent. Optional ones can be turned off at any time, and every change is recorded.'**
  String get profSecConsentsIntro;

  /// Settings section title
  ///
  /// In en, this message translates to:
  /// **'Accessibility'**
  String get profSecAccessibility;

  /// No description provided for @profSecAccessibilitySub.
  ///
  /// In en, this message translates to:
  /// **'Text size, motion, captions, contrast'**
  String get profSecAccessibilitySub;

  /// No description provided for @profSecAccessibilityIntro.
  ///
  /// In en, this message translates to:
  /// **'Make Mettafy easier to read, hear and use. Your device settings are always respected too.'**
  String get profSecAccessibilityIntro;

  /// Settings section title
  ///
  /// In en, this message translates to:
  /// **'Subscription'**
  String get profSecSubscription;

  /// No description provided for @profSecSubscriptionSub.
  ///
  /// In en, this message translates to:
  /// **'Your plan. Help now is always free'**
  String get profSecSubscriptionSub;

  /// No description provided for @profSecSubscriptionIntro.
  ///
  /// In en, this message translates to:
  /// **'Choose the plan that suits you. Safety support is never part of a plan.'**
  String get profSecSubscriptionIntro;

  /// Settings section title
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get profSecLanguage;

  /// No description provided for @profSecLanguageSub.
  ///
  /// In en, this message translates to:
  /// **'The language Mettafy speaks'**
  String get profSecLanguageSub;

  /// No description provided for @profSecLanguageIntro.
  ///
  /// In en, this message translates to:
  /// **'Content not yet translated is shown in English.'**
  String get profSecLanguageIntro;

  /// Settings section title (light/dark theme)
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get profSecAppearance;

  /// No description provided for @profSecAppearanceSub.
  ///
  /// In en, this message translates to:
  /// **'Light, dark or match your device'**
  String get profSecAppearanceSub;

  /// No description provided for @profSecAppearanceIntro.
  ///
  /// In en, this message translates to:
  /// **'Dark is a full theme, not an inversion.'**
  String get profSecAppearanceIntro;

  /// Settings section title
  ///
  /// In en, this message translates to:
  /// **'Help and legal'**
  String get profSecHelp;

  /// No description provided for @profSecHelpSub.
  ///
  /// In en, this message translates to:
  /// **'Support, terms and privacy notice'**
  String get profSecHelpSub;

  /// No description provided for @profSecHelpIntro.
  ///
  /// In en, this message translates to:
  /// **'Answers, people to talk to, and the documents that govern Mettafy.'**
  String get profSecHelpIntro;

  /// No description provided for @profSaveIdle.
  ///
  /// In en, this message translates to:
  /// **'Saved to your account, on every device.'**
  String get profSaveIdle;

  /// No description provided for @profSaveSaving.
  ///
  /// In en, this message translates to:
  /// **'Saving…'**
  String get profSaveSaving;

  /// No description provided for @profSaveSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved to your account.'**
  String get profSaveSaved;

  /// No description provided for @profSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Not saved to your account yet. It still applies on this device; change it again when you are back online.'**
  String get profSaveFailed;

  /// No description provided for @profSearchGuides.
  ///
  /// In en, this message translates to:
  /// **'Search guides'**
  String get profSearchGuides;

  /// No description provided for @profA11yTextSize.
  ///
  /// In en, this message translates to:
  /// **'Text size'**
  String get profA11yTextSize;

  /// No description provided for @profPercent.
  ///
  /// In en, this message translates to:
  /// **'{percent}%'**
  String profPercent(int percent);

  /// Screen reader value
  ///
  /// In en, this message translates to:
  /// **'{percent} percent'**
  String profPercentSpoken(int percent);

  /// No description provided for @profA11yScaleNote.
  ///
  /// In en, this message translates to:
  /// **'{percent}%. Your device text size is added on top.'**
  String profA11yScaleNote(int percent);

  /// No description provided for @profA11yScaleNoteDefault.
  ///
  /// In en, this message translates to:
  /// **'{percent}% · default. Your device text size is added on top.'**
  String profA11yScaleNoteDefault(int percent);

  /// No description provided for @profA11yMotion.
  ///
  /// In en, this message translates to:
  /// **'Motion'**
  String get profA11yMotion;

  /// No description provided for @profA11yReduceMotion.
  ///
  /// In en, this message translates to:
  /// **'Reduce motion'**
  String get profA11yReduceMotion;

  /// No description provided for @profA11yReduceMotionSystem.
  ///
  /// In en, this message translates to:
  /// **'On in your device settings, so Mettafy already keeps still.'**
  String get profA11yReduceMotionSystem;

  /// No description provided for @profA11yReduceMotionBody.
  ///
  /// In en, this message translates to:
  /// **'Stops looping animations and swaps slides for gentle fades.'**
  String get profA11yReduceMotionBody;

  /// No description provided for @profA11yBreathCount.
  ///
  /// In en, this message translates to:
  /// **'Count breaths on screen'**
  String get profA11yBreathCount;

  /// No description provided for @profA11yBreathCountBody.
  ///
  /// In en, this message translates to:
  /// **'A visual count alongside the breathing circle.'**
  String get profA11yBreathCountBody;

  /// No description provided for @profA11yHearing.
  ///
  /// In en, this message translates to:
  /// **'Hearing'**
  String get profA11yHearing;

  /// No description provided for @profA11yCaptions.
  ///
  /// In en, this message translates to:
  /// **'Captions on by default'**
  String get profA11yCaptions;

  /// No description provided for @profA11yCaptionsBody.
  ///
  /// In en, this message translates to:
  /// **'For every video session and consultation recording.'**
  String get profA11yCaptionsBody;

  /// No description provided for @profA11yTranscripts.
  ///
  /// In en, this message translates to:
  /// **'Show transcripts'**
  String get profA11yTranscripts;

  /// No description provided for @profA11yTranscriptsBody.
  ///
  /// In en, this message translates to:
  /// **'A readable transcript under every audio session.'**
  String get profA11yTranscriptsBody;

  /// No description provided for @profA11ySeeing.
  ///
  /// In en, this message translates to:
  /// **'Seeing and touch'**
  String get profA11ySeeing;

  /// No description provided for @profA11yContrast.
  ///
  /// In en, this message translates to:
  /// **'High contrast'**
  String get profA11yContrast;

  /// No description provided for @profA11yContrastBody.
  ///
  /// In en, this message translates to:
  /// **'Stronger borders and text. Colour never carries meaning on its own.'**
  String get profA11yContrastBody;

  /// No description provided for @profA11yHaptics.
  ///
  /// In en, this message translates to:
  /// **'Haptics'**
  String get profA11yHaptics;

  /// No description provided for @profA11yHapticsBody.
  ///
  /// In en, this message translates to:
  /// **'Gentle vibration for breathing cues and confirmations.'**
  String get profA11yHapticsBody;

  /// No description provided for @profA11yScreenReaders.
  ///
  /// In en, this message translates to:
  /// **'Mettafy works with TalkBack, VoiceOver and keyboard navigation. Every control has a label and a visible focus ring.'**
  String get profA11yScreenReaders;

  /// No description provided for @profA11yPreviewLabel.
  ///
  /// In en, this message translates to:
  /// **'Preview at {percent} percent'**
  String profA11yPreviewLabel(int percent);

  /// Small uppercase label above a sample card
  ///
  /// In en, this message translates to:
  /// **'PREVIEW'**
  String get profA11yPreview;

  /// Sample insight title used to preview text size
  ///
  /// In en, this message translates to:
  /// **'Steadier evenings'**
  String get profA11yPreviewTitle;

  /// No description provided for @profA11yPreviewBody.
  ///
  /// In en, this message translates to:
  /// **'You checked in on 5 of the last 7 days, and winding down is taking you less time.'**
  String get profA11yPreviewBody;

  /// No description provided for @profErrorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Try again.'**
  String get profErrorGeneric;

  /// No description provided for @profYourDetails.
  ///
  /// In en, this message translates to:
  /// **'Your details'**
  String get profYourDetails;

  /// No description provided for @profChangePassword.
  ///
  /// In en, this message translates to:
  /// **'Change password'**
  String get profChangePassword;

  /// No description provided for @profTwoStepSetupTitle.
  ///
  /// In en, this message translates to:
  /// **'Set up two-step verification'**
  String get profTwoStepSetupTitle;

  /// No description provided for @profNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Tell us what to call you'**
  String get profNameRequired;

  /// No description provided for @profDetailsSaved.
  ///
  /// In en, this message translates to:
  /// **'Details saved'**
  String get profDetailsSaved;

  /// No description provided for @profCallYouLabel.
  ///
  /// In en, this message translates to:
  /// **'What should we call you?'**
  String get profCallYouLabel;

  /// No description provided for @profFullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get profFullName;

  /// No description provided for @profFullNameHelper.
  ///
  /// In en, this message translates to:
  /// **'Shown to a professional you book with.'**
  String get profFullNameHelper;

  /// No description provided for @profChangeEmailNote.
  ///
  /// In en, this message translates to:
  /// **'To change your email, contact support.'**
  String get profChangeEmailNote;

  /// No description provided for @profSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get profSave;

  /// No description provided for @profCurrentPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter your current password'**
  String get profCurrentPasswordRequired;

  /// No description provided for @profPasswordRule.
  ///
  /// In en, this message translates to:
  /// **'At least 12 characters. A short phrase works well.'**
  String get profPasswordRule;

  /// No description provided for @profPasswordsDiffer.
  ///
  /// In en, this message translates to:
  /// **'The two new passwords are different'**
  String get profPasswordsDiffer;

  /// No description provided for @profPasswordChanged.
  ///
  /// In en, this message translates to:
  /// **'Password changed'**
  String get profPasswordChanged;

  /// No description provided for @profCurrentPassword.
  ///
  /// In en, this message translates to:
  /// **'Current password'**
  String get profCurrentPassword;

  /// No description provided for @profNewPassword.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get profNewPassword;

  /// No description provided for @profNewPasswordAgain.
  ///
  /// In en, this message translates to:
  /// **'New password again'**
  String get profNewPasswordAgain;

  /// No description provided for @profCodeRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit code'**
  String get profCodeRequired;

  /// No description provided for @profTwoStepOn.
  ///
  /// In en, this message translates to:
  /// **'Two-step verification is on'**
  String get profTwoStepOn;

  /// No description provided for @profTwoStepLoadError.
  ///
  /// In en, this message translates to:
  /// **'We could not start setup'**
  String get profTwoStepLoadError;

  /// No description provided for @profTwoStepStep1.
  ///
  /// In en, this message translates to:
  /// **'1. In an authenticator app (such as Google Authenticator or Microsoft Authenticator), add an account and choose to enter a setup key.'**
  String get profTwoStepStep1;

  /// No description provided for @profSetupKeyCaption.
  ///
  /// In en, this message translates to:
  /// **'Setup key · Mettafy'**
  String get profSetupKeyCaption;

  /// Screen reader label
  ///
  /// In en, this message translates to:
  /// **'Setup key {key}'**
  String profSetupKeyLabel(String key);

  /// No description provided for @profCopySetupKey.
  ///
  /// In en, this message translates to:
  /// **'Copy setup key'**
  String get profCopySetupKey;

  /// No description provided for @profKeyCopied.
  ///
  /// In en, this message translates to:
  /// **'Key copied'**
  String get profKeyCopied;

  /// No description provided for @profTwoStepTimeBased.
  ///
  /// In en, this message translates to:
  /// **'Choose \"time based\" if asked. Keep this key private.'**
  String get profTwoStepTimeBased;

  /// No description provided for @profTwoStepStep2.
  ///
  /// In en, this message translates to:
  /// **'2. Enter the 6-digit code the app shows.'**
  String get profTwoStepStep2;

  /// Verification code field label
  ///
  /// In en, this message translates to:
  /// **'Code'**
  String get profCode;

  /// No description provided for @profChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking…'**
  String get profChecking;

  /// No description provided for @profTurnOn.
  ///
  /// In en, this message translates to:
  /// **'Turn on'**
  String get profTurnOn;

  /// No description provided for @profConsentsLoadError.
  ///
  /// In en, this message translates to:
  /// **'We could not load your consents'**
  String get profConsentsLoadError;

  /// No description provided for @profCheckConnection.
  ///
  /// In en, this message translates to:
  /// **'Check your connection and try again.'**
  String get profCheckConnection;

  /// No description provided for @profConsentsIntro.
  ///
  /// In en, this message translates to:
  /// **'Turning a consent off stops that use from now on. It does not delete what is already stored; you can do that in Privacy and data.'**
  String get profConsentsIntro;

  /// No description provided for @profAuditTrail.
  ///
  /// In en, this message translates to:
  /// **'Audit trail'**
  String get profAuditTrail;

  /// No description provided for @profAuditTrailBody.
  ///
  /// In en, this message translates to:
  /// **'Every choice you have made, newest first.'**
  String get profAuditTrailBody;

  /// No description provided for @profShowFewer.
  ///
  /// In en, this message translates to:
  /// **'Show fewer'**
  String get profShowFewer;

  /// No description provided for @profShowAllChanges.
  ///
  /// In en, this message translates to:
  /// **'Show all {count} changes'**
  String profShowAllChanges(int count);

  /// No description provided for @profConsentOffPersonalisation.
  ///
  /// In en, this message translates to:
  /// **'Suggestions and routines will stop adapting to you, and trends stop updating. Your routine stays as it is.'**
  String get profConsentOffPersonalisation;

  /// No description provided for @profConsentOffClinical.
  ///
  /// In en, this message translates to:
  /// **'{pro} will no longer see anything you shared. Your appointment stays booked.'**
  String profConsentOffClinical(String pro);

  /// No description provided for @profConsentOffAi.
  ///
  /// In en, this message translates to:
  /// **'The companion will stop reading your results and check-ins. It can still talk with you in general terms.'**
  String get profConsentOffAi;

  /// No description provided for @profConsentOffAudio.
  ///
  /// In en, this message translates to:
  /// **'Voice check-ins will be unavailable. You can always type instead.'**
  String get profConsentOffAudio;

  /// No description provided for @profConsentOffVideo.
  ///
  /// In en, this message translates to:
  /// **'Video check-ins will be unavailable. Nothing else changes.'**
  String get profConsentOffVideo;

  /// No description provided for @profConsentOffReminders.
  ///
  /// In en, this message translates to:
  /// **'Mettafy will stop sending you reminders. Booking confirmations still arrive by email.'**
  String get profConsentOffReminders;

  /// No description provided for @profConsentOffImprovement.
  ///
  /// In en, this message translates to:
  /// **'Your de-identified data will no longer be used for research or to improve Mettafy.'**
  String get profConsentOffImprovement;

  /// No description provided for @profConsentTurnOffTitle.
  ///
  /// In en, this message translates to:
  /// **'Turn off {consent}?'**
  String profConsentTurnOffTitle(String consent);

  /// No description provided for @profTurnOff.
  ///
  /// In en, this message translates to:
  /// **'Turn off'**
  String get profTurnOff;

  /// No description provided for @profKeepOn.
  ///
  /// In en, this message translates to:
  /// **'Keep on'**
  String get profKeepOn;

  /// No description provided for @profConsentTurnedOnToast.
  ///
  /// In en, this message translates to:
  /// **'{consent} turned on. Recorded in your audit trail.'**
  String profConsentTurnedOnToast(String consent);

  /// No description provided for @profConsentTurnedOffToast.
  ///
  /// In en, this message translates to:
  /// **'{consent} turned off. Recorded in your audit trail.'**
  String profConsentTurnedOffToast(String consent);

  /// No description provided for @profRequired.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get profRequired;

  /// No description provided for @profStatusOn.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get profStatusOn;

  /// No description provided for @profStatusOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get profStatusOff;

  /// No description provided for @profStatusOnSince.
  ///
  /// In en, this message translates to:
  /// **'On since {stamp} · {via}'**
  String profStatusOnSince(String stamp, String via);

  /// No description provided for @profStatusOffSince.
  ///
  /// In en, this message translates to:
  /// **'Off since {stamp} · {via}'**
  String profStatusOffSince(String stamp, String via);

  /// No description provided for @profHideHistoryOf.
  ///
  /// In en, this message translates to:
  /// **'Hide history of {consent}'**
  String profHideHistoryOf(String consent);

  /// No description provided for @profShowHistoryOf.
  ///
  /// In en, this message translates to:
  /// **'Show history of {consent}'**
  String profShowHistoryOf(String consent);

  /// No description provided for @profHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get profHistory;

  /// No description provided for @profConsentRequiredNote.
  ///
  /// In en, this message translates to:
  /// **'Needed while you have an account. To withdraw it, delete your account in Privacy and data.'**
  String get profConsentRequiredNote;

  /// No description provided for @profTurnedOn.
  ///
  /// In en, this message translates to:
  /// **'Turned on'**
  String get profTurnedOn;

  /// No description provided for @profTurnedOff.
  ///
  /// In en, this message translates to:
  /// **'Turned off'**
  String get profTurnedOff;

  /// No description provided for @profConsentTurnedOn.
  ///
  /// In en, this message translates to:
  /// **'{consent} turned on'**
  String profConsentTurnedOn(String consent);

  /// No description provided for @profConsentTurnedOff.
  ///
  /// In en, this message translates to:
  /// **'{consent} turned off'**
  String profConsentTurnedOff(String consent);

  /// No description provided for @profStampVia.
  ///
  /// In en, this message translates to:
  /// **'{stamp} · {via}'**
  String profStampVia(String stamp, String via);

  /// No description provided for @profPauseAll.
  ///
  /// In en, this message translates to:
  /// **'Pause all reminders'**
  String get profPauseAll;

  /// No description provided for @profPauseAllOn.
  ///
  /// In en, this message translates to:
  /// **'Paused until you turn them back on. Booking confirmations still arrive by email.'**
  String get profPauseAllOn;

  /// No description provided for @profPauseAllOff.
  ///
  /// In en, this message translates to:
  /// **'Take a break from every nudge. Nothing is lost.'**
  String get profPauseAllOff;

  /// No description provided for @profRoutineReminders.
  ///
  /// In en, this message translates to:
  /// **'Routine reminders'**
  String get profRoutineReminders;

  /// No description provided for @profRoutineRemindersBody.
  ///
  /// In en, this message translates to:
  /// **'One gentle nudge per part of your day.'**
  String get profRoutineRemindersBody;

  /// No description provided for @profSlotReminder.
  ///
  /// In en, this message translates to:
  /// **'{slot} reminder'**
  String profSlotReminder(String slot);

  /// No description provided for @profOtherNotifications.
  ///
  /// In en, this message translates to:
  /// **'Other notifications'**
  String get profOtherNotifications;

  /// No description provided for @profQuietHours.
  ///
  /// In en, this message translates to:
  /// **'Quiet hours'**
  String get profQuietHours;

  /// No description provided for @profQuietHoursBody.
  ///
  /// In en, this message translates to:
  /// **'No reminders between these times.'**
  String get profQuietHoursBody;

  /// Start time of quiet hours
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get profQuietFrom;

  /// No description provided for @profQuietStart.
  ///
  /// In en, this message translates to:
  /// **'Quiet hours start'**
  String get profQuietStart;

  /// End time of quiet hours
  ///
  /// In en, this message translates to:
  /// **'Until'**
  String get profQuietUntil;

  /// No description provided for @profQuietEnd.
  ///
  /// In en, this message translates to:
  /// **'Quiet hours end'**
  String get profQuietEnd;

  /// No description provided for @profLockScreenNote.
  ///
  /// In en, this message translates to:
  /// **'Notifications never show results, professional names or conversation text on the lock screen.'**
  String get profLockScreenNote;

  /// Screen reader label for a button that changes the time
  ///
  /// In en, this message translates to:
  /// **'{slot} reminder time, {time}. Change'**
  String profSlotTimeLabel(String slot, String time);

  /// No description provided for @profOwnDataTitle.
  ///
  /// In en, this message translates to:
  /// **'You own your data'**
  String get profOwnDataTitle;

  /// No description provided for @profOwnDataBody.
  ///
  /// In en, this message translates to:
  /// **'A professional sees your results only after you share them for a booked consultation, and loses access when you stop sharing.'**
  String get profOwnDataBody;

  /// No description provided for @profRequestsLoadError.
  ///
  /// In en, this message translates to:
  /// **'We could not load your data requests'**
  String get profRequestsLoadError;

  /// No description provided for @profYourData.
  ///
  /// In en, this message translates to:
  /// **'Your data'**
  String get profYourData;

  /// No description provided for @profSeeWhatWeHold.
  ///
  /// In en, this message translates to:
  /// **'See what we hold'**
  String get profSeeWhatWeHold;

  /// No description provided for @profSeeWhatWeHoldSub.
  ///
  /// In en, this message translates to:
  /// **'Every type of data in your account'**
  String get profSeeWhatWeHoldSub;

  /// No description provided for @profManageConsents.
  ///
  /// In en, this message translates to:
  /// **'Manage consents'**
  String get profManageConsents;

  /// No description provided for @profManageConsentsSub.
  ///
  /// In en, this message translates to:
  /// **'Turn each use of your data on or off'**
  String get profManageConsentsSub;

  /// No description provided for @profDeleteOneStep.
  ///
  /// In en, this message translates to:
  /// **'Delete in one step'**
  String get profDeleteOneStep;

  /// No description provided for @profDeleteOneStepBody.
  ///
  /// In en, this message translates to:
  /// **'Each of these deletes now, from this device and our servers.'**
  String get profDeleteOneStepBody;

  /// No description provided for @profKeptRecordings.
  ///
  /// In en, this message translates to:
  /// **'Kept recordings'**
  String get profKeptRecordings;

  /// No description provided for @profDeleteRecordingsSub.
  ///
  /// In en, this message translates to:
  /// **'{summary}. Check-in summaries stay'**
  String profDeleteRecordingsSub(String summary);

  /// No description provided for @profEverySavedConversation.
  ///
  /// In en, this message translates to:
  /// **'Every saved conversation'**
  String get profEverySavedConversation;

  /// No description provided for @profEveryResult.
  ///
  /// In en, this message translates to:
  /// **'Every result'**
  String get profEveryResult;

  /// No description provided for @profDeleteResultsSub.
  ///
  /// In en, this message translates to:
  /// **'{summary}. Shared copies are withdrawn too'**
  String profDeleteResultsSub(String summary);

  /// No description provided for @profDeletionRequested.
  ///
  /// In en, this message translates to:
  /// **'Deletion requested'**
  String get profDeletionRequested;

  /// No description provided for @profDeleteAccountData.
  ///
  /// In en, this message translates to:
  /// **'Delete my account and data'**
  String get profDeleteAccountData;

  /// No description provided for @profCancelBefore.
  ///
  /// In en, this message translates to:
  /// **'Cancel any time before {date}'**
  String profCancelBefore(String date);

  /// No description provided for @profDeleteAccountDataSub.
  ///
  /// In en, this message translates to:
  /// **'Completes 30 days after you ask, unless you cancel'**
  String get profDeleteAccountDataSub;

  /// No description provided for @profDeleteConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete your account and data?'**
  String get profDeleteConfirmTitle;

  /// No description provided for @profDeleteConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'We will delete your account 30 days from today. Until then you can sign in and cancel. After that your data leaves Mettafy for secure storage: sign in with the same email and password to restore it, or ask us to erase it for good.'**
  String get profDeleteConfirmBody;

  /// No description provided for @profRequestDeletion.
  ///
  /// In en, this message translates to:
  /// **'Request deletion'**
  String get profRequestDeletion;

  /// No description provided for @profKeepMyAccount.
  ///
  /// In en, this message translates to:
  /// **'Keep my account'**
  String get profKeepMyAccount;

  /// No description provided for @profDeletionRequestedToast.
  ///
  /// In en, this message translates to:
  /// **'Deletion requested. Sign in within 30 days to cancel.'**
  String get profDeletionRequestedToast;

  /// No description provided for @profWhatWeHold.
  ///
  /// In en, this message translates to:
  /// **'What we hold'**
  String get profWhatWeHold;

  /// No description provided for @profLoadErrorThis.
  ///
  /// In en, this message translates to:
  /// **'We could not load this'**
  String get profLoadErrorThis;

  /// No description provided for @profWhatWeHoldNote.
  ///
  /// In en, this message translates to:
  /// **'Export a copy to see the contents. Nothing here is used to train AI models.'**
  String get profWhatWeHoldNote;

  /// No description provided for @profYourExport.
  ///
  /// In en, this message translates to:
  /// **'Your export'**
  String get profYourExport;

  /// No description provided for @profExportCopied.
  ///
  /// In en, this message translates to:
  /// **'A copy of your data (JSON, {kb} KB) is on your clipboard. Paste it into a file to keep it.'**
  String profExportCopied(int kb);

  /// No description provided for @profNotIncludedYet.
  ///
  /// In en, this message translates to:
  /// **'Not included yet'**
  String get profNotIncludedYet;

  /// No description provided for @profDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get profDone;

  /// No description provided for @profExportCopy.
  ///
  /// In en, this message translates to:
  /// **'Export a copy'**
  String get profExportCopy;

  /// No description provided for @profExportCopySub.
  ///
  /// In en, this message translates to:
  /// **'A file with everything in your account'**
  String get profExportCopySub;

  /// No description provided for @profExportRequested.
  ///
  /// In en, this message translates to:
  /// **'Export requested'**
  String get profExportRequested;

  /// No description provided for @profExportPreparing.
  ///
  /// In en, this message translates to:
  /// **'Preparing your export'**
  String get profExportPreparing;

  /// No description provided for @profExportPreparingSub.
  ///
  /// In en, this message translates to:
  /// **'Requested {date}. Tap to check if it is ready.'**
  String profExportPreparingSub(String date);

  /// No description provided for @profCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get profCancel;

  /// No description provided for @profCancelExport.
  ///
  /// In en, this message translates to:
  /// **'Cancel export'**
  String get profCancelExport;

  /// No description provided for @profExportCancelled.
  ///
  /// In en, this message translates to:
  /// **'Export cancelled'**
  String get profExportCancelled;

  /// No description provided for @profExportReady.
  ///
  /// In en, this message translates to:
  /// **'Your export is ready'**
  String get profExportReady;

  /// No description provided for @profExportAvailable7.
  ///
  /// In en, this message translates to:
  /// **'Available for 7 days'**
  String get profExportAvailable7;

  /// No description provided for @profExportAvailableUntil.
  ///
  /// In en, this message translates to:
  /// **'Available until {date}'**
  String profExportAvailableUntil(String date);

  /// No description provided for @profRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get profRemove;

  /// No description provided for @profRemoveExport.
  ///
  /// In en, this message translates to:
  /// **'Remove this export'**
  String get profRemoveExport;

  /// No description provided for @profExportRemoved.
  ///
  /// In en, this message translates to:
  /// **'Export removed'**
  String get profExportRemoved;

  /// No description provided for @profDownload.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get profDownload;

  /// No description provided for @profDeleteWhatTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete {what}?'**
  String profDeleteWhatTitle(String what);

  /// No description provided for @profDeleteWhatBody.
  ///
  /// In en, this message translates to:
  /// **'This cannot be undone. Everything else stays as it is.'**
  String get profDeleteWhatBody;

  /// No description provided for @profDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get profDelete;

  /// No description provided for @profDeletedToast.
  ///
  /// In en, this message translates to:
  /// **'{what} deleted'**
  String profDeletedToast(String what);

  /// No description provided for @profDeleting.
  ///
  /// In en, this message translates to:
  /// **'Deleting…'**
  String get profDeleting;

  /// No description provided for @profDeleteWhatLabel.
  ///
  /// In en, this message translates to:
  /// **'Delete {what}'**
  String profDeleteWhatLabel(String what);

  /// No description provided for @profDeletionCancelled.
  ///
  /// In en, this message translates to:
  /// **'Deletion cancelled. Nothing was removed.'**
  String get profDeletionCancelled;

  /// No description provided for @profDeletionPendingTitle.
  ///
  /// In en, this message translates to:
  /// **'Your account will be deleted on {date}'**
  String profDeletionPendingTitle(String date);

  /// No description provided for @profDeletionPendingBody.
  ///
  /// In en, this message translates to:
  /// **'Until then everything works as usual. Cancel if you change your mind.'**
  String get profDeletionPendingBody;

  /// No description provided for @profCancelDeletion.
  ///
  /// In en, this message translates to:
  /// **'Cancel deletion request'**
  String get profCancelDeletion;

  /// No description provided for @profRetentionTitle.
  ///
  /// In en, this message translates to:
  /// **'How long we keep things'**
  String get profRetentionTitle;

  /// No description provided for @profWhoSeesTitle.
  ///
  /// In en, this message translates to:
  /// **'Who can see what'**
  String get profWhoSeesTitle;

  /// No description provided for @profSees.
  ///
  /// In en, this message translates to:
  /// **'Sees: {what}'**
  String profSees(String what);

  /// No description provided for @profNever.
  ///
  /// In en, this message translates to:
  /// **'Never: {what}'**
  String profNever(String what);

  /// No description provided for @profNoGrants.
  ///
  /// In en, this message translates to:
  /// **'Right now no professional can see anything of yours.'**
  String get profNoGrants;

  /// No description provided for @profGrantPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused. Sharing with professionals is off in Consents'**
  String get profGrantPaused;

  /// No description provided for @profGrantSees.
  ///
  /// In en, this message translates to:
  /// **'Sees {categories}'**
  String profGrantSees(String categories);

  /// No description provided for @profGrantSeesUntil.
  ///
  /// In en, this message translates to:
  /// **'Sees {categories} · until {date}'**
  String profGrantSeesUntil(String categories, String date);

  /// No description provided for @profGrantsError.
  ///
  /// In en, this message translates to:
  /// **'Could not check who has access. Retry'**
  String get profGrantsError;

  /// No description provided for @profFreePlan.
  ///
  /// In en, this message translates to:
  /// **'Free plan'**
  String get profFreePlan;

  /// Member since date badge
  ///
  /// In en, this message translates to:
  /// **'Since {date}'**
  String profSince(String date);

  /// No description provided for @profEditProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get profEditProfile;

  /// Button that opens privacy settings
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get profPrivacyButton;

  /// No description provided for @profYourGoals.
  ///
  /// In en, this message translates to:
  /// **'Your goals'**
  String get profYourGoals;

  /// No description provided for @profEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get profEdit;

  /// No description provided for @profGoalsBody.
  ///
  /// In en, this message translates to:
  /// **'These shape your routine and suggestions.'**
  String get profGoalsBody;

  /// No description provided for @profGoalsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No goals chosen. Suggestions stay general until you pick one.'**
  String get profGoalsEmpty;

  /// No description provided for @profGoalsSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'What would you like more of?'**
  String get profGoalsSheetTitle;

  /// No description provided for @profGoalsSheetBody.
  ///
  /// In en, this message translates to:
  /// **'Choose as many as fit. This shapes your routine.'**
  String get profGoalsSheetBody;

  /// No description provided for @profYourCare.
  ///
  /// In en, this message translates to:
  /// **'Your care'**
  String get profYourCare;

  /// No description provided for @profAppointments.
  ///
  /// In en, this message translates to:
  /// **'Appointments'**
  String get profAppointments;

  /// No description provided for @profNothingBooked.
  ///
  /// In en, this message translates to:
  /// **'Nothing booked'**
  String get profNothingBooked;

  /// No description provided for @profNextAppointment.
  ///
  /// In en, this message translates to:
  /// **'{day}, {time} with {name}'**
  String profNextAppointment(String day, String time, String name);

  /// No description provided for @profCarePlan.
  ///
  /// In en, this message translates to:
  /// **'Care plan'**
  String get profCarePlan;

  /// No description provided for @profCarePlanNone.
  ///
  /// In en, this message translates to:
  /// **'Your professional can share one after a consultation'**
  String get profCarePlanNone;

  /// No description provided for @profSharedBy.
  ///
  /// In en, this message translates to:
  /// **'Shared by {name}'**
  String profSharedBy(String name);

  /// No description provided for @profFindProfessional.
  ///
  /// In en, this message translates to:
  /// **'Find a professional'**
  String get profFindProfessional;

  /// No description provided for @profFindProfessionalSub.
  ///
  /// In en, this message translates to:
  /// **'Psychiatrists, psychologists and counsellors'**
  String get profFindProfessionalSub;

  /// Group heading for other links
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get profMore;

  /// No description provided for @profResourcesLinkSub.
  ///
  /// In en, this message translates to:
  /// **'Guides, questions and crisis lines'**
  String get profResourcesLinkSub;

  /// No description provided for @profSettingsLinkSub.
  ///
  /// In en, this message translates to:
  /// **'Account, privacy, notifications, accessibility'**
  String get profSettingsLinkSub;

  /// No description provided for @profSignOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get profSignOut;

  /// No description provided for @profSignOutTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign out of Mettafy?'**
  String get profSignOutTitle;

  /// No description provided for @profSignOutBody.
  ///
  /// In en, this message translates to:
  /// **'Everything stays saved in your account. Help now works without signing in.'**
  String get profSignOutBody;

  /// No description provided for @profNeedHelpNow.
  ///
  /// In en, this message translates to:
  /// **'Need help right now?'**
  String get profNeedHelpNow;

  /// No description provided for @profFreeOnEveryPlan.
  ///
  /// In en, this message translates to:
  /// **'Free on every plan, always.'**
  String get profFreeOnEveryPlan;

  /// No description provided for @profCrisisLine.
  ///
  /// In en, this message translates to:
  /// **'{name} · {number}'**
  String profCrisisLine(String name, String number);

  /// No description provided for @profCallLine.
  ///
  /// In en, this message translates to:
  /// **'Call {name}, {number}'**
  String profCallLine(String name, String number);

  /// No description provided for @profOpenHelpNow.
  ///
  /// In en, this message translates to:
  /// **'Open Help now'**
  String get profOpenHelpNow;

  /// Screen reader label for a guide card
  ///
  /// In en, this message translates to:
  /// **'{title}. {minutes} minute read.'**
  String profGuideLabel(String title, int minutes);

  /// No description provided for @profMinRead.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min read'**
  String profMinRead(int minutes);

  /// No description provided for @profNotMedicalAdvice.
  ///
  /// In en, this message translates to:
  /// **'General information, not medical advice.'**
  String get profNotMedicalAdvice;

  /// No description provided for @profClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get profClose;

  /// No description provided for @profNoGuidesTitle.
  ///
  /// In en, this message translates to:
  /// **'No guides match that'**
  String get profNoGuidesTitle;

  /// No description provided for @profNoGuidesBody.
  ///
  /// In en, this message translates to:
  /// **'Try a different word or topic. Help now is always one tap away.'**
  String get profNoGuidesBody;

  /// No description provided for @profClearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get profClearSearch;

  /// No description provided for @profCancelProTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel Mettafy Pro?'**
  String get profCancelProTitle;

  /// No description provided for @profCancelProNoRenew.
  ///
  /// In en, this message translates to:
  /// **'Your plan will not renew.'**
  String get profCancelProNoRenew;

  /// No description provided for @profCancelProBody.
  ///
  /// In en, this message translates to:
  /// **'Pro stays on until {date}, then your account moves to Free. Nothing is deleted, and crisis help stays free.'**
  String profCancelProBody(String date);

  /// No description provided for @profKeepPro.
  ///
  /// In en, this message translates to:
  /// **'Keep Pro'**
  String get profKeepPro;

  /// No description provided for @profCancelPro.
  ///
  /// In en, this message translates to:
  /// **'Cancel Pro'**
  String get profCancelPro;

  /// No description provided for @profProCancelled.
  ///
  /// In en, this message translates to:
  /// **'Pro cancelled'**
  String get profProCancelled;

  /// No description provided for @profProCancelledUntil.
  ///
  /// In en, this message translates to:
  /// **'Pro cancelled. It stays on until {date}.'**
  String profProCancelledUntil(String date);

  /// No description provided for @profCrisisFreeTitle.
  ///
  /// In en, this message translates to:
  /// **'Crisis help is always free'**
  String get profCrisisFreeTitle;

  /// No description provided for @profCrisisFreeBody.
  ///
  /// In en, this message translates to:
  /// **'Help now, crisis lines and grounding exercises never need a subscription, on any plan, signed in or not. Check-ins, your appointments and exporting or deleting your data are never behind Pro either.'**
  String get profCrisisFreeBody;

  /// No description provided for @profYearlySave.
  ///
  /// In en, this message translates to:
  /// **'Yearly · save {percent}%'**
  String profYearlySave(int percent);

  /// No description provided for @profYearly.
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get profYearly;

  /// No description provided for @profMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get profMonthly;

  /// Name of the free plan
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get profPlanFree;

  /// After the price ₹0, lower case
  ///
  /// In en, this message translates to:
  /// **'always'**
  String get profPerAlways;

  /// After a price, lower case
  ///
  /// In en, this message translates to:
  /// **'a year'**
  String get profPerYear;

  /// After a price, lower case
  ///
  /// In en, this message translates to:
  /// **'a month'**
  String get profPerMonth;

  /// No description provided for @profAboutPerMonth.
  ///
  /// In en, this message translates to:
  /// **'About {amount} a month'**
  String profAboutPerMonth(String amount);

  /// No description provided for @profYouSaveVsMonthly.
  ///
  /// In en, this message translates to:
  /// **'You save {amount} compared with monthly'**
  String profYouSaveVsMonthly(String amount);

  /// No description provided for @profYouSaveVs12.
  ///
  /// In en, this message translates to:
  /// **'You save {amount} compared with 12 × {monthly}'**
  String profYouSaveVs12(String amount, String monthly);

  /// No description provided for @profPrepaidNote.
  ///
  /// In en, this message translates to:
  /// **'Prepaid: it does not renew by itself.'**
  String get profPrepaidNote;

  /// No description provided for @profPaymentsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Payments are not available right now.'**
  String get profPaymentsUnavailable;

  /// No description provided for @profAddMonths.
  ///
  /// In en, this message translates to:
  /// **'Add {months, plural, =1{1 month} other{{months} months}}'**
  String profAddMonths(int months);

  /// No description provided for @profGetProYearly.
  ///
  /// In en, this message translates to:
  /// **'Get Pro yearly'**
  String get profGetProYearly;

  /// No description provided for @profGetProMonthly.
  ///
  /// In en, this message translates to:
  /// **'Get Pro monthly'**
  String get profGetProMonthly;

  /// No description provided for @profConsultSeparate.
  ///
  /// In en, this message translates to:
  /// **'Consultations are separate'**
  String get profConsultSeparate;

  /// No description provided for @profConsultSubPro.
  ///
  /// In en, this message translates to:
  /// **'Paid per booking. Pro takes {percent}% off; the professional still earns their full fee.'**
  String profConsultSubPro(String percent);

  /// No description provided for @profConsultSubFree.
  ///
  /// In en, this message translates to:
  /// **'Paid per booking, on any plan. Pro takes {percent}% off.'**
  String profConsultSubFree(String percent);

  /// No description provided for @profEndsRenewYearly.
  ///
  /// In en, this message translates to:
  /// **'Ends on {date} · Renew yearly'**
  String profEndsRenewYearly(String date);

  /// No description provided for @profEndsRenewMonthly.
  ///
  /// In en, this message translates to:
  /// **'Ends on {date} · Renew monthly'**
  String profEndsRenewMonthly(String date);

  /// No description provided for @profPlanEndsAsChosen.
  ///
  /// In en, this message translates to:
  /// **'Your plan ends on {date}, as you chose.'**
  String profPlanEndsAsChosen(String date);

  /// No description provided for @profRenewingAdds.
  ///
  /// In en, this message translates to:
  /// **'Renewing adds {months, plural, =1{1 month} other{{months} months}} from {date} and keeps {percent}% off consultations. Nothing you\'ve saved is lost either way.'**
  String profRenewingAdds(int months, String date, String percent);

  /// No description provided for @profRenewYearlyPrice.
  ///
  /// In en, this message translates to:
  /// **'Renew yearly · {price}'**
  String profRenewYearlyPrice(String price);

  /// No description provided for @profRenewMonthlyPrice.
  ///
  /// In en, this message translates to:
  /// **'Renew monthly · {price}'**
  String profRenewMonthlyPrice(String price);

  /// No description provided for @profProCancelledStatus.
  ///
  /// In en, this message translates to:
  /// **'Cancelled. Pro stays on until {date}, then your account moves to Free.'**
  String profProCancelledStatus(String date);

  /// No description provided for @profPaidUntilYearly.
  ///
  /// In en, this message translates to:
  /// **'Paid until {date} (yearly plan). It does not renew by itself; add time whenever you like.'**
  String profPaidUntilYearly(String date);

  /// No description provided for @profPaidUntilMonthly.
  ///
  /// In en, this message translates to:
  /// **'Paid until {date} (monthly plan). It does not renew by itself; add time whenever you like.'**
  String profPaidUntilMonthly(String date);

  /// No description provided for @profBillingHistory.
  ///
  /// In en, this message translates to:
  /// **'Billing history'**
  String get profBillingHistory;

  /// No description provided for @profNoPayments.
  ///
  /// In en, this message translates to:
  /// **'No payments yet. Receipts for Pro and consultations appear here.'**
  String get profNoPayments;

  /// No description provided for @profReceipt.
  ///
  /// In en, this message translates to:
  /// **'Receipt {id}'**
  String profReceipt(String id);

  /// No description provided for @profDemoNoMoney.
  ///
  /// In en, this message translates to:
  /// **'demo, no money moved'**
  String get profDemoNoMoney;

  /// No description provided for @profStatusPaid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get profStatusPaid;

  /// No description provided for @profStatusRefunded.
  ///
  /// In en, this message translates to:
  /// **'Refunded'**
  String get profStatusRefunded;

  /// No description provided for @profStatusFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get profStatusFailed;

  /// No description provided for @profStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Being confirmed'**
  String get profStatusPending;

  /// No description provided for @profYourPlan.
  ///
  /// In en, this message translates to:
  /// **'Your plan'**
  String get profYourPlan;

  /// No description provided for @profMoreSupport.
  ///
  /// In en, this message translates to:
  /// **'More support'**
  String get profMoreSupport;

  /// No description provided for @profProfileWebSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your details, your goals and everything around your care.'**
  String get profProfileWebSubtitle;

  /// No description provided for @profResourcesWebSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Guides reviewed by clinicians, answers to common questions, and people to call.'**
  String get profResourcesWebSubtitle;

  /// No description provided for @profHelpNowAlwaysFree.
  ///
  /// In en, this message translates to:
  /// **'Help now, always free'**
  String get profHelpNowAlwaysFree;

  /// No description provided for @profSettingsWebSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your account, your privacy, and how Mettafy works for you.'**
  String get profSettingsWebSubtitle;

  /// No description provided for @profDetailName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get profDetailName;

  /// No description provided for @profDetailEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get profDetailEmail;

  /// No description provided for @profDetailPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get profDetailPhone;

  /// No description provided for @profDetailAge.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get profDetailAge;

  /// No description provided for @profNotAdded.
  ///
  /// In en, this message translates to:
  /// **'Not added'**
  String get profNotAdded;

  /// No description provided for @profAgeConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Adult, 18 or over (confirmed)'**
  String get profAgeConfirmed;

  /// No description provided for @profAgeNotConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Not confirmed'**
  String get profAgeNotConfirmed;

  /// No description provided for @profMemberSince.
  ///
  /// In en, this message translates to:
  /// **'Member since'**
  String get profMemberSince;

  /// No description provided for @profSignInSecurity.
  ///
  /// In en, this message translates to:
  /// **'Sign-in and security'**
  String get profSignInSecurity;

  /// No description provided for @profTwoStep.
  ///
  /// In en, this message translates to:
  /// **'Two-step verification'**
  String get profTwoStep;

  /// No description provided for @profTwoStepOnBody.
  ///
  /// In en, this message translates to:
  /// **'On. We ask for a code from your authenticator app when you sign in.'**
  String get profTwoStepOnBody;

  /// No description provided for @profTwoStepOffBody.
  ///
  /// In en, this message translates to:
  /// **'Ask for a code from an authenticator app when you sign in.'**
  String get profTwoStepOffBody;

  /// No description provided for @profTwoStepOffToast.
  ///
  /// In en, this message translates to:
  /// **'To turn two-step off, contact support. It keeps your account safer.'**
  String get profTwoStepOffToast;

  /// No description provided for @profAppLock.
  ///
  /// In en, this message translates to:
  /// **'Lock after inactivity'**
  String get profAppLock;

  /// No description provided for @profAppLockBody.
  ///
  /// In en, this message translates to:
  /// **'Ask for your fingerprint or PIN after 5 minutes away.'**
  String get profAppLockBody;

  /// No description provided for @profBlurPreview.
  ///
  /// In en, this message translates to:
  /// **'Hide in app switcher'**
  String get profBlurPreview;

  /// No description provided for @profBlurPreviewBody.
  ///
  /// In en, this message translates to:
  /// **'Blur Mettafy when you switch between apps.'**
  String get profBlurPreviewBody;

  /// No description provided for @profSignedInDevices.
  ///
  /// In en, this message translates to:
  /// **'Signed-in devices'**
  String get profSignedInDevices;

  /// No description provided for @profThisDevice.
  ///
  /// In en, this message translates to:
  /// **'This device'**
  String get profThisDevice;

  /// No description provided for @profDeleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get profDeleteAccount;

  /// No description provided for @profDeleteAccountSub.
  ///
  /// In en, this message translates to:
  /// **'Request deletion of your account and data'**
  String get profDeleteAccountSub;

  /// No description provided for @profThemeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get profThemeLight;

  /// No description provided for @profThemeLightBody.
  ///
  /// In en, this message translates to:
  /// **'Bright surfaces, for daytime'**
  String get profThemeLightBody;

  /// No description provided for @profThemeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get profThemeDark;

  /// No description provided for @profThemeDarkBody.
  ///
  /// In en, this message translates to:
  /// **'Stepped dark surfaces, easier at night'**
  String get profThemeDarkBody;

  /// No description provided for @profThemeMatchDevice.
  ///
  /// In en, this message translates to:
  /// **'Match my device'**
  String get profThemeMatchDevice;

  /// No description provided for @profThemeMatchDeviceBody.
  ///
  /// In en, this message translates to:
  /// **'Follows your phone or computer setting'**
  String get profThemeMatchDeviceBody;

  /// Theme follows the device setting; short segment label
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get profThemeSystem;

  /// No description provided for @profOpensHere.
  ///
  /// In en, this message translates to:
  /// **'{what} opens here'**
  String profOpensHere(String what);

  /// No description provided for @profGuidesAndQuestions.
  ///
  /// In en, this message translates to:
  /// **'Guides and questions'**
  String get profGuidesAndQuestions;

  /// No description provided for @profGuidesAndQuestionsSub.
  ///
  /// In en, this message translates to:
  /// **'Articles, answers and crisis resources'**
  String get profGuidesAndQuestionsSub;

  /// No description provided for @profContactSupport.
  ///
  /// In en, this message translates to:
  /// **'Contact support'**
  String get profContactSupport;

  /// No description provided for @profContactSupportSub.
  ///
  /// In en, this message translates to:
  /// **'We usually reply within one working day'**
  String get profContactSupportSub;

  /// No description provided for @profReportProblem.
  ///
  /// In en, this message translates to:
  /// **'Report a problem'**
  String get profReportProblem;

  /// No description provided for @profLegal.
  ///
  /// In en, this message translates to:
  /// **'Legal'**
  String get profLegal;

  /// No description provided for @profTerms.
  ///
  /// In en, this message translates to:
  /// **'Terms of use'**
  String get profTerms;

  /// No description provided for @profPrivacyNotice.
  ///
  /// In en, this message translates to:
  /// **'Privacy notice'**
  String get profPrivacyNotice;

  /// No description provided for @profClinicalSafety.
  ///
  /// In en, this message translates to:
  /// **'Clinical safety statement'**
  String get profClinicalSafety;

  /// No description provided for @profLicences.
  ///
  /// In en, this message translates to:
  /// **'Open-source licences'**
  String get profLicences;

  /// No description provided for @profVersion.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String profVersion(String version);

  /// CRISIS/SAFETY COPY (Help now): name of India's 112 emergency line. Keep the meaning exact; needs native-speaker review with mental-health experience.
  ///
  /// In en, this message translates to:
  /// **'Emergency services'**
  String get safetyEmergencyServicesName;

  /// CRISIS/SAFETY COPY (Help now): when to call 112. Keep the meaning exact; needs native-speaker review with mental-health experience.
  ///
  /// In en, this message translates to:
  /// **'If you are in danger now, or might act on thoughts of harming yourself.'**
  String get safetyEmergencyServicesDetail;

  /// CRISIS/SAFETY COPY (Help now): describes the Tele-MANAS 14416 helpline. Keep the meaning exact; needs native-speaker review with mental-health experience.
  ///
  /// In en, this message translates to:
  /// **'Free, confidential support from trained counsellors, run by the Government of India. Talk in your own language.'**
  String get safetyCrisisLineDetail;

  /// CRISIS/SAFETY COPY (Help now): button that phones a crisis number. Number stays as is. Needs native-speaker review.
  ///
  /// In en, this message translates to:
  /// **'Call {number}'**
  String safetyCallNumber(String number);

  /// CRISIS/SAFETY COPY (Help now): a message the person copies and sends to someone they trust, written in their own voice. Keep it plain and natural; needs native-speaker review with mental-health experience.
  ///
  /// In en, this message translates to:
  /// **'I am not okay right now and I could use some company. Can you call me or come over?'**
  String get safetyTrustedMessage;

  /// CRISIS/SAFETY COPY (Help now): page heading. Keep the meaning exact; needs native-speaker review with mental-health experience.
  ///
  /// In en, this message translates to:
  /// **'You are not alone'**
  String get safetyCrisisTitle;

  /// CRISIS/SAFETY COPY (Help now): opening reassurance. Keep the meaning exact; needs native-speaker review with mental-health experience.
  ///
  /// In en, this message translates to:
  /// **'If things feel like too much right now, reach out to a person. You do not need the right words, and you do not have to explain everything.'**
  String get safetyCrisisIntro;

  /// CRISIS/SAFETY COPY: name of the crisis-support screen, shown in its top bar. Needs native-speaker review.
  ///
  /// In en, this message translates to:
  /// **'Help now'**
  String get safetyCrisisHeader;

  /// CRISIS/SAFETY COPY: screen-reader label of the close button on the crisis screen. Needs native-speaker review.
  ///
  /// In en, this message translates to:
  /// **'Close help now'**
  String get safetyCrisisClose;

  /// CRISIS/SAFETY COPY: screen-reader label for a phone number, read digit by digit (digits are separated by spaces). Needs native-speaker review.
  ///
  /// In en, this message translates to:
  /// **'Number {digits}'**
  String safetyNumberSemantics(String digits);

  /// CRISIS/SAFETY COPY: screen-reader label of the call button, e.g. "Call 112, Emergency services". Needs native-speaker review.
  ///
  /// In en, this message translates to:
  /// **'{action}, {name}'**
  String safetyCallSemantics(String action, String name);

  /// CRISIS/SAFETY COPY (Help now): card heading. Keep the meaning exact; needs native-speaker review with mental-health experience.
  ///
  /// In en, this message translates to:
  /// **'Talk to someone you trust'**
  String get safetyTrustedTitle;

  /// CRISIS/SAFETY COPY (Help now). Keep the meaning exact; needs native-speaker review with mental-health experience.
  ///
  /// In en, this message translates to:
  /// **'A friend, a family member, a neighbour or a colleague. Ask them to call you or to stay with you for a while.'**
  String get safetyTrustedBody;

  /// CRISIS/SAFETY COPY (Help now): small uppercase label above the message to send. Needs native-speaker review.
  ///
  /// In en, this message translates to:
  /// **'YOU COULD SEND'**
  String get safetyTrustedEyebrow;

  /// Wraps a quoted message in the quotation marks your language uses.
  ///
  /// In en, this message translates to:
  /// **'“{text}”'**
  String safetyQuoted(String text);

  /// CRISIS/SAFETY COPY (Help now): button. Needs native-speaker review.
  ///
  /// In en, this message translates to:
  /// **'Copy this message'**
  String get safetyTrustedCopy;

  /// CRISIS/SAFETY COPY (Help now): toast after copying. Needs native-speaker review.
  ///
  /// In en, this message translates to:
  /// **'Message copied. Paste it into any chat.'**
  String get safetyTrustedCopied;

  /// CRISIS/SAFETY COPY (Help now): grounding exercise card title. Keep the meaning exact; needs native-speaker review with mental-health experience.
  ///
  /// In en, this message translates to:
  /// **'Ground yourself for a moment'**
  String get safetyGroundTitle;

  /// CRISIS/SAFETY COPY (Help now): grounding exercise summary. Keep the meaning exact; needs native-speaker review with mental-health experience.
  ///
  /// In en, this message translates to:
  /// **'Five things you can see, four you can hear, three you can touch. 3 min, eyes open.'**
  String get safetyGroundBody;

  /// CRISIS/SAFETY COPY (Help now): screen-reader label of the grounding card. Needs native-speaker review.
  ///
  /// In en, this message translates to:
  /// **'Ground yourself for a moment. Five senses, 3 minutes.'**
  String get safetyGroundSemantics;

  /// CRISIS/SAFETY COPY (Help now). Keep the meaning exact; needs native-speaker review.
  ///
  /// In en, this message translates to:
  /// **'Help now is free for everyone, on every plan. It never needs a subscription.'**
  String get safetyNoteFree;

  /// CRISIS/SAFETY COPY (Help now): important disclaimer. Do not translate "Mettafy". Keep the meaning exact; needs native-speaker review with mental-health experience.
  ///
  /// In en, this message translates to:
  /// **'Mettafy is not an emergency service and does not monitor conversations. Outside India, call your local emergency number.'**
  String get safetyNoteNotEmergency;

  /// Explore filter chip: practices for beginners
  ///
  /// In en, this message translates to:
  /// **'Beginner'**
  String get wellTagBeginner;

  /// Explore filter chip
  ///
  /// In en, this message translates to:
  /// **'Gentle'**
  String get wellTagGentle;

  /// Explore filter chip: can be done sitting on a chair
  ///
  /// In en, this message translates to:
  /// **'Chair'**
  String get wellTagChair;

  /// Explore filter chip
  ///
  /// In en, this message translates to:
  /// **'Restorative'**
  String get wellTagRestorative;

  /// Explore filter chip
  ///
  /// In en, this message translates to:
  /// **'Mobility'**
  String get wellTagMobility;

  /// Explore filter chip: suits the morning
  ///
  /// In en, this message translates to:
  /// **'Morning'**
  String get wellTagMorning;

  /// Explore filter chip: suits the evening
  ///
  /// In en, this message translates to:
  /// **'Evening'**
  String get wellTagEvening;

  /// No description provided for @wellCatYoga.
  ///
  /// In en, this message translates to:
  /// **'Yoga'**
  String get wellCatYoga;

  /// No description provided for @wellCatMeditation.
  ///
  /// In en, this message translates to:
  /// **'Meditation'**
  String get wellCatMeditation;

  /// No description provided for @wellCatBreathing.
  ///
  /// In en, this message translates to:
  /// **'Breathing'**
  String get wellCatBreathing;

  /// Player line for a practice step
  ///
  /// In en, this message translates to:
  /// **'{step}. Go at your own pace.'**
  String wellStageOwnPace(String step);

  /// Breathing rhythm, seconds breathing in and out
  ///
  /// In en, this message translates to:
  /// **'{inhale} s in · {exhale} s out'**
  String wellBreathPattern(int inhale, int exhale);

  /// No description provided for @wellNeedsYoga.
  ///
  /// In en, this message translates to:
  /// **'A mat or a sturdy chair, and enough room to stretch your arms.'**
  String get wellNeedsYoga;

  /// No description provided for @wellNeedsMeditation.
  ///
  /// In en, this message translates to:
  /// **'Somewhere you can sit or lie comfortably. Headphones help.'**
  String get wellNeedsMeditation;

  /// No description provided for @wellNeedsBreathing.
  ///
  /// In en, this message translates to:
  /// **'Nothing. Sit or stand however is comfortable.'**
  String get wellNeedsBreathing;

  /// No description provided for @wellNeedsReflection.
  ///
  /// In en, this message translates to:
  /// **'Something to write on, or just your thoughts.'**
  String get wellNeedsReflection;

  /// No description provided for @wellNeedsOther.
  ///
  /// In en, this message translates to:
  /// **'Nothing special. Adjust it to your space and energy.'**
  String get wellNeedsOther;

  /// No description provided for @wellSafetyYoga.
  ///
  /// In en, this message translates to:
  /// **'Move within a range that feels comfortable. If anything hurts, ease off or skip that pose.'**
  String get wellSafetyYoga;

  /// No description provided for @wellSafetyBreathing.
  ///
  /// In en, this message translates to:
  /// **'Keep the breath gentle and never hold it. If you feel dizzy, light-headed or more anxious, stop and breathe normally.'**
  String get wellSafetyBreathing;

  /// No description provided for @wellSafetyMeditation.
  ///
  /// In en, this message translates to:
  /// **'You can keep your eyes open, move, or stop at any point. If focusing inward feels uncomfortable, try an eyes-open option.'**
  String get wellSafetyMeditation;

  /// No description provided for @wellSafetySleep.
  ///
  /// In en, this message translates to:
  /// **'If sleep difficulty lasts for weeks or affects your days, it is worth talking to a professional.'**
  String get wellSafetySleep;

  /// No description provided for @wellSafetyOther.
  ///
  /// In en, this message translates to:
  /// **'Adjust everything to what your body and energy allow today.'**
  String get wellSafetyOther;

  /// Safety note: category advice, then when to stop (from the server)
  ///
  /// In en, this message translates to:
  /// **'{lead} {stopIf} This practice supports general wellbeing and is not a treatment.'**
  String wellSafetyFull(String lead, String stopIf);

  /// Placeholder title of a practice that has not loaded
  ///
  /// In en, this message translates to:
  /// **'Practice'**
  String get wellPracticeFallback;

  /// No description provided for @wellOfflineNotSaved.
  ///
  /// In en, this message translates to:
  /// **'You are offline. That change was not saved.'**
  String get wellOfflineNotSaved;

  /// No description provided for @wellDurationAny.
  ///
  /// In en, this message translates to:
  /// **'Any length'**
  String get wellDurationAny;

  /// No description provided for @wellDurationShort.
  ///
  /// In en, this message translates to:
  /// **'Under 5 min'**
  String get wellDurationShort;

  /// No description provided for @wellDurationMedium.
  ///
  /// In en, this message translates to:
  /// **'5 to 15 min'**
  String get wellDurationMedium;

  /// No description provided for @wellDurationLong.
  ///
  /// In en, this message translates to:
  /// **'Over 15 min'**
  String get wellDurationLong;

  /// No description provided for @wellFormatAny.
  ///
  /// In en, this message translates to:
  /// **'Any format'**
  String get wellFormatAny;

  /// No description provided for @wellFormatVideo.
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get wellFormatVideo;

  /// No description provided for @wellFormatAudio.
  ///
  /// In en, this message translates to:
  /// **'Audio'**
  String get wellFormatAudio;

  /// No description provided for @wellFormatGuided.
  ///
  /// In en, this message translates to:
  /// **'Guided'**
  String get wellFormatGuided;

  /// No description provided for @wellFormatRead.
  ///
  /// In en, this message translates to:
  /// **'To read'**
  String get wellFormatRead;

  /// No description provided for @wellFeedbackHelpful.
  ///
  /// In en, this message translates to:
  /// **'Helpful'**
  String get wellFeedbackHelpful;

  /// No description provided for @wellFeedbackNotHelpful.
  ///
  /// In en, this message translates to:
  /// **'Not helpful'**
  String get wellFeedbackNotHelpful;

  /// No description provided for @wellFeedbackUncomfortable.
  ///
  /// In en, this message translates to:
  /// **'Uncomfortable'**
  String get wellFeedbackUncomfortable;

  /// No description provided for @wellFeedbackWorse.
  ///
  /// In en, this message translates to:
  /// **'Made me feel worse'**
  String get wellFeedbackWorse;

  /// No description provided for @wellSleepRestless.
  ///
  /// In en, this message translates to:
  /// **'Restless'**
  String get wellSleepRestless;

  /// No description provided for @wellSleepOkay.
  ///
  /// In en, this message translates to:
  /// **'Okay'**
  String get wellSleepOkay;

  /// How last night's sleep felt
  ///
  /// In en, this message translates to:
  /// **'Rested'**
  String get wellSleepRested;

  /// Breathing page title
  ///
  /// In en, this message translates to:
  /// **'Breathing'**
  String get wellBreathingTitle;

  /// No description provided for @wellForSleep.
  ///
  /// In en, this message translates to:
  /// **'For sleep'**
  String get wellForSleep;

  /// No description provided for @wellDayFeelsHeavy.
  ///
  /// In en, this message translates to:
  /// **'When the day feels heavy'**
  String get wellDayFeelsHeavy;

  /// No description provided for @wellDayFeelsHeavySub.
  ///
  /// In en, this message translates to:
  /// **'Short stress tools, most with eyes open.'**
  String get wellDayFeelsHeavySub;

  /// No description provided for @wellSleepStressTitle.
  ///
  /// In en, this message translates to:
  /// **'Sleep and stress'**
  String get wellSleepStressTitle;

  /// No description provided for @wellSleepSettings.
  ///
  /// In en, this message translates to:
  /// **'Sleep settings'**
  String get wellSleepSettings;

  /// Back button label
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get wellBack;

  /// No description provided for @wellOtherWays.
  ///
  /// In en, this message translates to:
  /// **'Other ways to practise'**
  String get wellOtherWays;

  /// No description provided for @wellPreferDifferent.
  ///
  /// In en, this message translates to:
  /// **'Prefer something different?'**
  String get wellPreferDifferent;

  /// Button to swap today's routine practice for another
  ///
  /// In en, this message translates to:
  /// **'Not today?'**
  String get wellNotToday;

  /// No description provided for @wellStartSession.
  ///
  /// In en, this message translates to:
  /// **'Start session'**
  String get wellStartSession;

  /// Explore page title (wellness hub)
  ///
  /// In en, this message translates to:
  /// **'Explore'**
  String get wellExploreTitle;

  /// No description provided for @wellSavedSessions.
  ///
  /// In en, this message translates to:
  /// **'Saved sessions'**
  String get wellSavedSessions;

  /// No description provided for @wellSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search yoga, breathing, sleep'**
  String get wellSearchHint;

  /// No description provided for @wellSearching.
  ///
  /// In en, this message translates to:
  /// **'Searching…'**
  String get wellSearching;

  /// No description provided for @wellNoSessionsFound.
  ///
  /// In en, this message translates to:
  /// **'No sessions found'**
  String get wellNoSessionsFound;

  /// No description provided for @wellSessionCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 session} other{{count} sessions}}'**
  String wellSessionCount(int count);

  /// No description provided for @wellNothingMatches.
  ///
  /// In en, this message translates to:
  /// **'Nothing matches “{query}”'**
  String wellNothingMatches(String query);

  /// No description provided for @wellNothingMatchesBody.
  ///
  /// In en, this message translates to:
  /// **'Try a shorter word, or browse the library by category.'**
  String get wellNothingMatchesBody;

  /// No description provided for @wellOpenLibrary.
  ///
  /// In en, this message translates to:
  /// **'Open the library'**
  String get wellOpenLibrary;

  /// No description provided for @wellLoadPracticesFailed.
  ///
  /// In en, this message translates to:
  /// **'We could not load the practices'**
  String get wellLoadPracticesFailed;

  /// No description provided for @wellNothingTagged.
  ///
  /// In en, this message translates to:
  /// **'Nothing tagged “{tag}” right now'**
  String wellNothingTagged(String tag);

  /// No description provided for @wellNothingTaggedBody.
  ///
  /// In en, this message translates to:
  /// **'Try another tag, or browse the full library.'**
  String get wellNothingTaggedBody;

  /// No description provided for @wellBrowseLibrary.
  ///
  /// In en, this message translates to:
  /// **'Browse the full library'**
  String get wellBrowseLibrary;

  /// No description provided for @wellRoutineLinkSemantic.
  ///
  /// In en, this message translates to:
  /// **'Today’s routine, {done} of {total} done'**
  String wellRoutineLinkSemantic(int done, int total);

  /// No description provided for @wellTodaysRoutine.
  ///
  /// In en, this message translates to:
  /// **'Today’s routine'**
  String get wellTodaysRoutine;

  /// No description provided for @wellDoneOf.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} done'**
  String wellDoneOf(int done, int total);

  /// No description provided for @wellDoneOfMinLeft.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} done · about {minutes} min left'**
  String wellDoneOfMinLeft(int done, int total, int minutes);

  /// Library page title when no category is chosen
  ///
  /// In en, this message translates to:
  /// **'Yoga and meditation'**
  String get wellLibraryTitle;

  /// No description provided for @wellSearchLibrary.
  ///
  /// In en, this message translates to:
  /// **'Search the library'**
  String get wellSearchLibrary;

  /// No description provided for @wellFilters.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get wellFilters;

  /// Filters button with number of active filters
  ///
  /// In en, this message translates to:
  /// **'Filters · {count}'**
  String wellFiltersCount(int count);

  /// No description provided for @wellChairFriendly.
  ///
  /// In en, this message translates to:
  /// **'Chair-friendly'**
  String get wellChairFriendly;

  /// Filter/badge: practice can be done with eyes open
  ///
  /// In en, this message translates to:
  /// **'Eyes-open'**
  String get wellEyesOpen;

  /// No description provided for @wellLoadLibraryFailed.
  ///
  /// In en, this message translates to:
  /// **'We could not load the library'**
  String get wellLoadLibraryFailed;

  /// No description provided for @wellEditRoutine.
  ///
  /// In en, this message translates to:
  /// **'Edit routine'**
  String get wellEditRoutine;

  /// Button: finish editing
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get wellDone;

  /// No description provided for @wellEditRoutineIntro.
  ///
  /// In en, this message translates to:
  /// **'Choose what fits each part of the day. Leaving a slot free is fine.'**
  String get wellEditRoutineIntro;

  /// No description provided for @wellSaveRoutine.
  ///
  /// In en, this message translates to:
  /// **'Save routine'**
  String get wellSaveRoutine;

  /// No description provided for @wellNothingPlanned.
  ///
  /// In en, this message translates to:
  /// **'Nothing planned today'**
  String get wellNothingPlanned;

  /// No description provided for @wellNothingPlannedBody.
  ///
  /// In en, this message translates to:
  /// **'A free day is fine. Add something small if you would like to.'**
  String get wellNothingPlannedBody;

  /// No description provided for @wellPlanSomething.
  ///
  /// In en, this message translates to:
  /// **'Plan something'**
  String get wellPlanSomething;

  /// No description provided for @wellNotTodaySwapSkip.
  ///
  /// In en, this message translates to:
  /// **'Not today? Swap or skip'**
  String get wellNotTodaySwapSkip;

  /// Name of the wellness hub (breadcrumb)
  ///
  /// In en, this message translates to:
  /// **'My Wellness'**
  String get wellMyWellness;

  /// No description provided for @wellBreathingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Short, gentle pacing you can change at any time. Nothing to hold, nothing to get right.'**
  String get wellBreathingSubtitle;

  /// No description provided for @wellExercises.
  ///
  /// In en, this message translates to:
  /// **'Exercises'**
  String get wellExercises;

  /// No description provided for @wellSleepStressSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A steady wind-down, a look at your week, and short tools for heavier moments.'**
  String get wellSleepStressSubtitle;

  /// No description provided for @wellWindDownTime.
  ///
  /// In en, this message translates to:
  /// **'Wind-down time'**
  String get wellWindDownTime;

  /// No description provided for @wellExploreWebSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your plan for today, and practices to explore when you want them.'**
  String get wellExploreWebSubtitle;

  /// Button opening saved (bookmarked) sessions
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get wellSaved;

  /// No description provided for @wellExploreByNeed.
  ///
  /// In en, this message translates to:
  /// **'Explore by what you need'**
  String get wellExploreByNeed;

  /// No description provided for @wellSessions.
  ///
  /// In en, this message translates to:
  /// **'Sessions'**
  String get wellSessions;

  /// No description provided for @wellSeeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get wellSeeAll;

  /// No description provided for @wellTodaysPlan.
  ///
  /// In en, this message translates to:
  /// **'Today’s plan'**
  String get wellTodaysPlan;

  /// No description provided for @wellOpenRoutine.
  ///
  /// In en, this message translates to:
  /// **'Open routine'**
  String get wellOpenRoutine;

  /// No description provided for @wellNothingPlannedShort.
  ///
  /// In en, this message translates to:
  /// **'Nothing planned today. A free day is fine.'**
  String get wellNothingPlannedShort;

  /// Eyebrow label, shown in capitals
  ///
  /// In en, this message translates to:
  /// **'For this evening'**
  String get wellForThisEvening;

  /// No description provided for @wellGentleClose.
  ///
  /// In en, this message translates to:
  /// **'A gentle way to close the day.'**
  String get wellGentleClose;

  /// No description provided for @wellStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get wellStart;

  /// Screen reader label
  ///
  /// In en, this message translates to:
  /// **'Start {title}'**
  String wellStartNamed(String title);

  /// No description provided for @wellDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get wellDetails;

  /// Screen reader label
  ///
  /// In en, this message translates to:
  /// **'Details for {title}'**
  String wellDetailsFor(String title);

  /// Clear all filters
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get wellClear;

  /// No description provided for @wellLibrary.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get wellLibrary;

  /// No description provided for @wellLibrarySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Beginner-friendly by default, with chair-based and eyes-open versions throughout.'**
  String get wellLibrarySubtitle;

  /// No description provided for @wellEditEachPart.
  ///
  /// In en, this message translates to:
  /// **'Edit each part of the day'**
  String get wellEditEachPart;

  /// No description provided for @wellYourDay.
  ///
  /// In en, this message translates to:
  /// **'Your day'**
  String get wellYourDay;

  /// No description provided for @wellDailyRoutine.
  ///
  /// In en, this message translates to:
  /// **'Daily routine'**
  String get wellDailyRoutine;

  /// No description provided for @wellDailyRoutineSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A short plan for today, built around your time and energy. Swap or skip anything.'**
  String get wellDailyRoutineSubtitle;

  /// Eyebrow over a practice title, e.g. 'Yoga · Evening' or 'Yoga · 15 min'
  ///
  /// In en, this message translates to:
  /// **'{category} · {detail}'**
  String wellEyebrow(String category, String detail);

  /// No description provided for @wellMinutesShort.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String wellMinutesShort(int minutes);

  /// No description provided for @wellYouWillNeed.
  ///
  /// In en, this message translates to:
  /// **'You will need'**
  String get wellYouWillNeed;

  /// No description provided for @wellThePoses.
  ///
  /// In en, this message translates to:
  /// **'The poses'**
  String get wellThePoses;

  /// No description provided for @wellWhatHappens.
  ///
  /// In en, this message translates to:
  /// **'What happens'**
  String get wellWhatHappens;

  /// No description provided for @wellComfortSafety.
  ///
  /// In en, this message translates to:
  /// **'Comfort and safety'**
  String get wellComfortSafety;

  /// No description provided for @wellRemoveFromSaved.
  ///
  /// In en, this message translates to:
  /// **'Remove from saved'**
  String get wellRemoveFromSaved;

  /// No description provided for @wellSaveForLater.
  ///
  /// In en, this message translates to:
  /// **'Save for later'**
  String get wellSaveForLater;

  /// No description provided for @wellSavedForLater.
  ///
  /// In en, this message translates to:
  /// **'Saved for later'**
  String get wellSavedForLater;

  /// No description provided for @wellRemovedFromSaved.
  ///
  /// In en, this message translates to:
  /// **'Removed from saved'**
  String get wellRemovedFromSaved;

  /// No description provided for @wellLoadPracticeFailed.
  ///
  /// In en, this message translates to:
  /// **'We could not load this practice'**
  String get wellLoadPracticeFailed;

  /// No description provided for @wellPracticeUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This practice is not available'**
  String get wellPracticeUnavailable;

  /// No description provided for @wellPracticeUnavailableBody.
  ///
  /// In en, this message translates to:
  /// **'It may have been updated or withdrawn after review. The library has similar sessions.'**
  String get wellPracticeUnavailableBody;

  /// Eyebrow label, shown in capitals
  ///
  /// In en, this message translates to:
  /// **'One minute'**
  String get wellOneMinute;

  /// No description provided for @wellPauseAnywhere.
  ///
  /// In en, this message translates to:
  /// **'A pause you can take anywhere'**
  String get wellPauseAnywhere;

  /// No description provided for @wellSixBreaths.
  ///
  /// In en, this message translates to:
  /// **'Six slow breaths. Eyes open or closed, sitting or standing.'**
  String get wellSixBreaths;

  /// No description provided for @wellStartOneMinuteReset.
  ///
  /// In en, this message translates to:
  /// **'Start one-minute reset'**
  String get wellStartOneMinuteReset;

  /// Screen reader label for a breathing exercise
  ///
  /// In en, this message translates to:
  /// **'{title}, {pattern}, {minutes, plural, =1{1 minute} other{{minutes} minutes}}'**
  String wellBreathCardSemantic(String title, String pattern, int minutes);

  /// No description provided for @wellPatternMinutes.
  ///
  /// In en, this message translates to:
  /// **'{pattern} · {minutes} min'**
  String wellPatternMinutes(String pattern, int minutes);

  /// No description provided for @wellGentleByDesign.
  ///
  /// In en, this message translates to:
  /// **'Gentle by design'**
  String get wellGentleByDesign;

  /// No description provided for @wellGentleByDesignBody.
  ///
  /// In en, this message translates to:
  /// **'No breath holding and nothing forceful. If you feel dizzy, light-headed or more anxious, stop and breathe normally.'**
  String get wellGentleByDesignBody;

  /// No description provided for @wellPreferNotBreath.
  ///
  /// In en, this message translates to:
  /// **'Prefer not to focus on the breath?'**
  String get wellPreferNotBreath;

  /// No description provided for @wellPreferNotBreathBody.
  ///
  /// In en, this message translates to:
  /// **'That is common. Grounding through your senses keeps attention outside the body.'**
  String get wellPreferNotBreathBody;

  /// Category chip: all categories
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get wellAll;

  /// Filter group: session length
  ///
  /// In en, this message translates to:
  /// **'Length'**
  String get wellLength;

  /// No description provided for @wellFormat.
  ///
  /// In en, this message translates to:
  /// **'Format'**
  String get wellFormat;

  /// No description provided for @wellComfort.
  ///
  /// In en, this message translates to:
  /// **'Comfort'**
  String get wellComfort;

  /// No description provided for @wellChairFriendlyDesc.
  ///
  /// In en, this message translates to:
  /// **'Every movement has a seated version.'**
  String get wellChairFriendlyDesc;

  /// No description provided for @wellEyesOpenDesc.
  ///
  /// In en, this message translates to:
  /// **'Nothing asks you to close your eyes or turn inward.'**
  String get wellEyesOpenDesc;

  /// No description provided for @wellShowSessions.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Show 1 session} other{Show {count} sessions}}'**
  String wellShowSessions(int count);

  /// No description provided for @wellNoFilterMatches.
  ///
  /// In en, this message translates to:
  /// **'Nothing matches those filters'**
  String get wellNoFilterMatches;

  /// No description provided for @wellNoFilterMatchesBody.
  ///
  /// In en, this message translates to:
  /// **'Try fewer filters or a different word. Chair-based and eyes-open versions exist for most sessions.'**
  String get wellNoFilterMatchesBody;

  /// No description provided for @wellClearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get wellClearFilters;

  /// No description provided for @wellLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get wellLoading;

  /// No description provided for @wellOffline.
  ///
  /// In en, this message translates to:
  /// **'You are offline'**
  String get wellOffline;

  /// No description provided for @wellLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'We could not load this'**
  String get wellLoadFailed;

  /// No description provided for @wellCheckConnection.
  ///
  /// In en, this message translates to:
  /// **'Check your connection and try again.'**
  String get wellCheckConnection;

  /// No description provided for @wellLoadRoutineFailed.
  ///
  /// In en, this message translates to:
  /// **'We could not load today’s routine'**
  String get wellLoadRoutineFailed;

  /// Lower-case item in a 'Yoga · 15 min · ...' meta line
  ///
  /// In en, this message translates to:
  /// **'audio with transcript'**
  String get wellMetaAudioTranscript;

  /// Lower-case item in a meta line
  ///
  /// In en, this message translates to:
  /// **'chair option'**
  String get wellMetaChairOption;

  /// Lower-case item in a meta line
  ///
  /// In en, this message translates to:
  /// **'eyes open'**
  String get wellMetaEyesOpen;

  /// Format of a practice: text to read
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get wellFormatReadShort;

  /// No description provided for @wellBadgeChairOption.
  ///
  /// In en, this message translates to:
  /// **'Chair option'**
  String get wellBadgeChairOption;

  /// No description provided for @wellBadgeEyesOpen.
  ///
  /// In en, this message translates to:
  /// **'Eyes open'**
  String get wellBadgeEyesOpen;

  /// No description provided for @wellBadgeEyesOpenOption.
  ///
  /// In en, this message translates to:
  /// **'Eyes-open option'**
  String get wellBadgeEyesOpenOption;

  /// No description provided for @wellBadgeCaptions.
  ///
  /// In en, this message translates to:
  /// **'Captions'**
  String get wellBadgeCaptions;

  /// No description provided for @wellBadgeTranscript.
  ///
  /// In en, this message translates to:
  /// **'Transcript'**
  String get wellBadgeTranscript;

  /// Screen reader label for a category tile
  ///
  /// In en, this message translates to:
  /// **'{label}. {caption}'**
  String wellTileSemantic(String label, String caption);

  /// No description provided for @wellTileYogaCaption.
  ///
  /// In en, this message translates to:
  /// **'Gentle movement, chair options'**
  String get wellTileYogaCaption;

  /// No description provided for @wellTileMeditationCaption.
  ///
  /// In en, this message translates to:
  /// **'Eyes-open options throughout'**
  String get wellTileMeditationCaption;

  /// No description provided for @wellTileBreathingCaption.
  ///
  /// In en, this message translates to:
  /// **'Gentle pacing, no holding'**
  String get wellTileBreathingCaption;

  /// No description provided for @wellTileSleepCaption.
  ///
  /// In en, this message translates to:
  /// **'Wind-down and grounding'**
  String get wellTileSleepCaption;

  /// No description provided for @wellSuggestedBecause.
  ///
  /// In en, this message translates to:
  /// **'Suggested because: {reason}'**
  String wellSuggestedBecause(String reason);

  /// No description provided for @wellFootnote.
  ///
  /// In en, this message translates to:
  /// **'Wellness practices support general wellbeing. They do not treat any condition or replace professional care.'**
  String get wellFootnote;

  /// No description provided for @wellNothingSaved.
  ///
  /// In en, this message translates to:
  /// **'Nothing saved yet'**
  String get wellNothingSaved;

  /// No description provided for @wellNothingSavedBody.
  ///
  /// In en, this message translates to:
  /// **'Tap the bookmark on any session to keep it here.'**
  String get wellNothingSavedBody;

  /// No description provided for @wellPause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get wellPause;

  /// No description provided for @wellPlay.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get wellPlay;

  /// Progress, e.g. '2:10 of 10:00'
  ///
  /// In en, this message translates to:
  /// **'{position} of {total}'**
  String wellTimeOf(String position, String total);

  /// No description provided for @wellStopWhenever.
  ///
  /// In en, this message translates to:
  /// **'Stop whenever you need to'**
  String get wellStopWhenever;

  /// No description provided for @wellUnsafeHelp.
  ///
  /// In en, this message translates to:
  /// **'If you feel unsafe or overwhelmed, you can get help right now. It is always free.'**
  String get wellUnsafeHelp;

  /// No description provided for @wellStopSession.
  ///
  /// In en, this message translates to:
  /// **'Stop the session'**
  String get wellStopSession;

  /// No description provided for @wellGetHelpNow.
  ///
  /// In en, this message translates to:
  /// **'Get help now'**
  String get wellGetHelpNow;

  /// No description provided for @wellClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get wellClose;

  /// No description provided for @wellOpenPracticeFailed.
  ///
  /// In en, this message translates to:
  /// **'We could not open this practice'**
  String get wellOpenPracticeFailed;

  /// No description provided for @wellLoadingPractice.
  ///
  /// In en, this message translates to:
  /// **'Loading the practice'**
  String get wellLoadingPractice;

  /// No description provided for @wellAllDoneToday.
  ///
  /// In en, this message translates to:
  /// **'All done for today'**
  String get wellAllDoneToday;

  /// No description provided for @wellMinLeftToday.
  ///
  /// In en, this message translates to:
  /// **'About {minutes} min left today'**
  String wellMinLeftToday(int minutes);

  /// No description provided for @wellNothingElsePlanned.
  ///
  /// In en, this message translates to:
  /// **'Nothing else planned today'**
  String get wellNothingElsePlanned;

  /// No description provided for @wellMinimumDay.
  ///
  /// In en, this message translates to:
  /// **'Minimum-effort day'**
  String get wellMinimumDay;

  /// No description provided for @wellMinimumDayDesc.
  ///
  /// In en, this message translates to:
  /// **'Keeps one short activity. Your week stays intact.'**
  String get wellMinimumDayDesc;

  /// No description provided for @wellMinimumDayOn.
  ///
  /// In en, this message translates to:
  /// **'Today is down to one short activity'**
  String get wellMinimumDayOn;

  /// No description provided for @wellMinimumDayOff.
  ///
  /// In en, this message translates to:
  /// **'Your full plan is back'**
  String get wellMinimumDayOff;

  /// Lower-case item in a meta line: audio-only practice
  ///
  /// In en, this message translates to:
  /// **'audio'**
  String get wellMetaAudio;

  /// No description provided for @wellMarkDone.
  ///
  /// In en, this message translates to:
  /// **'Mark done: {title}'**
  String wellMarkDone(String title);

  /// No description provided for @wellMarkNotDone.
  ///
  /// In en, this message translates to:
  /// **'Mark not done: {title}'**
  String wellMarkNotDone(String title);

  /// Screen reader label: practice title and its details
  ///
  /// In en, this message translates to:
  /// **'{title}, {meta}'**
  String wellItemSemantic(String title, String meta);

  /// No description provided for @wellItemSemanticSkipped.
  ///
  /// In en, this message translates to:
  /// **'{title}, {meta}, skipped for today'**
  String wellItemSemanticSkipped(String title, String meta);

  /// No description provided for @wellSkippedTomorrowFresh.
  ///
  /// In en, this message translates to:
  /// **'Skipped for today · tomorrow starts fresh'**
  String get wellSkippedTomorrowFresh;

  /// No description provided for @wellUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get wellUndo;

  /// No description provided for @wellUndoSkip.
  ///
  /// In en, this message translates to:
  /// **'Undo skip: {title}'**
  String wellUndoSkip(String title);

  /// No description provided for @wellReplaceOrSkip.
  ///
  /// In en, this message translates to:
  /// **'Replace or skip'**
  String get wellReplaceOrSkip;

  /// No description provided for @wellSwapAudioOnly.
  ///
  /// In en, this message translates to:
  /// **'audio only'**
  String get wellSwapAudioOnly;

  /// No description provided for @wellSwapSimilar.
  ///
  /// In en, this message translates to:
  /// **'similar calming effect'**
  String get wellSwapSimilar;

  /// No description provided for @wellSwapSheetIntro.
  ///
  /// In en, this message translates to:
  /// **'{slot} · {minutes} min. Not feeling it today?'**
  String wellSwapSheetIntro(String slot, int minutes);

  /// No description provided for @wellSwapFor.
  ///
  /// In en, this message translates to:
  /// **'Swap for {title}'**
  String wellSwapFor(String title);

  /// No description provided for @wellSwappedFor.
  ///
  /// In en, this message translates to:
  /// **'Swapped for {title}'**
  String wellSwappedFor(String title);

  /// No description provided for @wellSkipForToday.
  ///
  /// In en, this message translates to:
  /// **'Skip for today'**
  String get wellSkipForToday;

  /// No description provided for @wellSkipForTodayDesc.
  ///
  /// In en, this message translates to:
  /// **'No streak to break. Tomorrow starts fresh.'**
  String get wellSkipForTodayDesc;

  /// No description provided for @wellSkippedToast.
  ///
  /// In en, this message translates to:
  /// **'Skipped for today. Nothing is lost.'**
  String get wellSkippedToast;

  /// No description provided for @wellEditWholeRoutine.
  ///
  /// In en, this message translates to:
  /// **'Edit the whole routine'**
  String get wellEditWholeRoutine;

  /// Sheet title; slot is a lower-case time of day, e.g. 'morning'
  ///
  /// In en, this message translates to:
  /// **'Choose for {slot}'**
  String wellChooseFor(String slot);

  /// No description provided for @wellLoadOptionsFailed.
  ///
  /// In en, this message translates to:
  /// **'We could not load the options'**
  String get wellLoadOptionsFailed;

  /// No description provided for @wellNothingSuitsSlot.
  ///
  /// In en, this message translates to:
  /// **'Nothing suits this slot right now'**
  String get wellNothingSuitsSlot;

  /// No description provided for @wellLeavingFreeFine.
  ///
  /// In en, this message translates to:
  /// **'Leaving it free is fine.'**
  String get wellLeavingFreeFine;

  /// No description provided for @wellLeaveSlotFree.
  ///
  /// In en, this message translates to:
  /// **'Leave {slot} free'**
  String wellLeaveSlotFree(String slot);

  /// No description provided for @wellSlotIntentMorning.
  ///
  /// In en, this message translates to:
  /// **'Morning · 3 to 10 min. An achievable start with some movement.'**
  String get wellSlotIntentMorning;

  /// No description provided for @wellSlotIntentMidday.
  ///
  /// In en, this message translates to:
  /// **'Midday · 2 to 5 min. A pause that fits around work.'**
  String get wellSlotIntentMidday;

  /// No description provided for @wellSlotIntentAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Afternoon · 5 to 15 min. Something active or meaningful.'**
  String get wellSlotIntentAfternoon;

  /// No description provided for @wellSlotIntentEvening.
  ///
  /// In en, this message translates to:
  /// **'Evening · 5 to 15 min. A gentle transition out of the day.'**
  String get wellSlotIntentEvening;

  /// No description provided for @wellSlotIntentBeforeSleep.
  ///
  /// In en, this message translates to:
  /// **'Before sleep · 3 to 10 min. Supports a steady bedtime.'**
  String get wellSlotIntentBeforeSleep;

  /// No description provided for @wellAddSomethingFor.
  ///
  /// In en, this message translates to:
  /// **'Add something for {slot}'**
  String wellAddSomethingFor(String slot);

  /// No description provided for @wellFreeSlotFine.
  ///
  /// In en, this message translates to:
  /// **'Optional. A free slot is fine.'**
  String get wellFreeSlotFine;

  /// No description provided for @wellChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get wellChange;

  /// No description provided for @wellChangeSlotActivity.
  ///
  /// In en, this message translates to:
  /// **'Change {slot} activity'**
  String wellChangeSlotActivity(String slot);

  /// No description provided for @wellRemoveFromSlot.
  ///
  /// In en, this message translates to:
  /// **'Remove from {slot}'**
  String wellRemoveFromSlot(String slot);

  /// No description provided for @wellSlotNowFree.
  ///
  /// In en, this message translates to:
  /// **'{slot} is now free'**
  String wellSlotNowFree(String slot);

  /// No description provided for @wellLighterDay.
  ///
  /// In en, this message translates to:
  /// **'A lighter day'**
  String get wellLighterDay;

  /// No description provided for @wellLighterDayBody.
  ///
  /// In en, this message translates to:
  /// **'The rest of today’s plan is resting, not lost. Switch it off whenever you like.'**
  String get wellLighterDayBody;

  /// No description provided for @wellTodayDone.
  ///
  /// In en, this message translates to:
  /// **'That is today, done'**
  String get wellTodayDone;

  /// No description provided for @wellRestIsPlan.
  ///
  /// In en, this message translates to:
  /// **'Rest is part of the plan too.'**
  String get wellRestIsPlan;

  /// No description provided for @wellHowPlanned.
  ///
  /// In en, this message translates to:
  /// **'How today was planned'**
  String get wellHowPlanned;

  /// No description provided for @wellHowPlannedGoals.
  ///
  /// In en, this message translates to:
  /// **'From your goals: steadier evenings and less daily stress.'**
  String get wellHowPlannedGoals;

  /// No description provided for @wellHowPlannedTime.
  ///
  /// In en, this message translates to:
  /// **'Sized to the time you said you have on weekdays.'**
  String get wellHowPlannedTime;

  /// No description provided for @wellHowPlannedRatings.
  ///
  /// In en, this message translates to:
  /// **'Shaped by what you rated helpful, and less of what was not.'**
  String get wellHowPlannedRatings;

  /// No description provided for @wellHowPlannedNoStreak.
  ///
  /// In en, this message translates to:
  /// **'Skipping never counts against you. There is no streak to break.'**
  String get wellHowPlannedNoStreak;

  /// Eyebrow label, shown in capitals
  ///
  /// In en, this message translates to:
  /// **'Tonight'**
  String get wellTonight;

  /// Eyebrow label, shown in capitals
  ///
  /// In en, this message translates to:
  /// **'Tonight · wind-down on'**
  String get wellTonightWindDownOn;

  /// No description provided for @wellTakeItSlowly.
  ///
  /// In en, this message translates to:
  /// **'Take it slowly'**
  String get wellTakeItSlowly;

  /// No description provided for @wellWindDownStartsAt.
  ///
  /// In en, this message translates to:
  /// **'Wind-down starts at {time}'**
  String wellWindDownStartsAt(String time);

  /// No description provided for @wellWindDownOnBody.
  ///
  /// In en, this message translates to:
  /// **'Lights low, phone quiet. Start the body scan whenever you are ready, or simply rest.'**
  String get wellWindDownOnBody;

  /// No description provided for @wellWindDownPlanBody.
  ///
  /// In en, this message translates to:
  /// **'About {minutes} minutes, ending with lights out at {time}.'**
  String wellWindDownPlanBody(int minutes, String time);

  /// No description provided for @wellBeginBodyScan.
  ///
  /// In en, this message translates to:
  /// **'Begin body scan'**
  String get wellBeginBodyScan;

  /// No description provided for @wellEndWindDown.
  ///
  /// In en, this message translates to:
  /// **'End wind-down'**
  String get wellEndWindDown;

  /// No description provided for @wellStartWindDownNow.
  ///
  /// In en, this message translates to:
  /// **'Start wind-down now'**
  String get wellStartWindDownNow;

  /// No description provided for @wellWindDownChecklist.
  ///
  /// In en, this message translates to:
  /// **'Wind-down checklist'**
  String get wellWindDownChecklist;

  /// No description provided for @wellHowDidYouSleep.
  ///
  /// In en, this message translates to:
  /// **'How did you sleep?'**
  String get wellHowDidYouSleep;

  /// No description provided for @wellLastNight.
  ///
  /// In en, this message translates to:
  /// **'Last night'**
  String get wellLastNight;

  /// Sleep duration; minutes is two digits
  ///
  /// In en, this message translates to:
  /// **'{hours} h {minutes} m'**
  String wellHoursMinutes(int hours, String minutes);

  /// No description provided for @wellLoadSleepWeekFailed.
  ///
  /// In en, this message translates to:
  /// **'We could not load your sleep week'**
  String get wellLoadSleepWeekFailed;

  /// No description provided for @wellRateFewNights.
  ///
  /// In en, this message translates to:
  /// **'Rate a few nights and your week appears here.'**
  String get wellRateFewNights;

  /// No description provided for @wellSleepWeekSemantic.
  ///
  /// In en, this message translates to:
  /// **'Sleep this week, between {low} and {high} a night'**
  String wellSleepWeekSemantic(String low, String high);

  /// No description provided for @wellSleepAverage.
  ///
  /// In en, this message translates to:
  /// **'Average this week {average}, from your own check-ins.'**
  String wellSleepAverage(String average);

  /// No description provided for @wellSteadyBedtimeFallback.
  ///
  /// In en, this message translates to:
  /// **'Why a steady bedtime helps'**
  String get wellSteadyBedtimeFallback;

  /// No description provided for @wellMinRead.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min read'**
  String wellMinRead(int minutes);

  /// No description provided for @wellPoorSleepTitle.
  ///
  /// In en, this message translates to:
  /// **'If poor sleep keeps going'**
  String get wellPoorSleepTitle;

  /// No description provided for @wellPoorSleepBody.
  ///
  /// In en, this message translates to:
  /// **'When sleep difficulty lasts for weeks or affects your days, a professional can help look at why. These practices support a routine; they do not treat insomnia.'**
  String get wellPoorSleepBody;

  /// No description provided for @wellFindHelp.
  ///
  /// In en, this message translates to:
  /// **'Find help'**
  String get wellFindHelp;

  /// No description provided for @wellWindDownReminder.
  ///
  /// In en, this message translates to:
  /// **'A gentle reminder 20 minutes before lights out. It stays quiet and never repeats.'**
  String get wellWindDownReminder;

  /// No description provided for @wellStartAt.
  ///
  /// In en, this message translates to:
  /// **'Start at {time}'**
  String wellStartAt(String time);

  /// No description provided for @wellLightsOutAt.
  ///
  /// In en, this message translates to:
  /// **'Lights out at {time}'**
  String wellLightsOutAt(String time);

  /// Breathing cue shown in the circle
  ///
  /// In en, this message translates to:
  /// **'Breathe in'**
  String get wellBreatheIn;

  /// Breathing cue shown in the circle
  ///
  /// In en, this message translates to:
  /// **'Breathe out'**
  String get wellBreatheOut;

  /// Breathing cue: short natural pause between breaths (not holding)
  ///
  /// In en, this message translates to:
  /// **'Rest'**
  String get wellBreatheRest;

  /// No description provided for @wellPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get wellPaused;

  /// No description provided for @wellSlower.
  ///
  /// In en, this message translates to:
  /// **'Slower'**
  String get wellSlower;

  /// No description provided for @wellFaster.
  ///
  /// In en, this message translates to:
  /// **'Faster'**
  String get wellFaster;

  /// No description provided for @wellPaceSemantic.
  ///
  /// In en, this message translates to:
  /// **'Your pace: {inhale} seconds in, {exhale} seconds out'**
  String wellPaceSemantic(int inhale, int exhale);

  /// No description provided for @wellYourPace.
  ///
  /// In en, this message translates to:
  /// **'Your pace'**
  String get wellYourPace;

  /// No description provided for @wellResume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get wellResume;

  /// No description provided for @wellFinish.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get wellFinish;

  /// No description provided for @wellLightHeaded.
  ///
  /// In en, this message translates to:
  /// **'Feeling light-headed? Stop and breathe normally.'**
  String get wellLightHeaded;

  /// No description provided for @wellTryGrounding.
  ///
  /// In en, this message translates to:
  /// **'Try grounding instead'**
  String get wellTryGrounding;

  /// No description provided for @wellStopAndClose.
  ///
  /// In en, this message translates to:
  /// **'Stop and close'**
  String get wellStopAndClose;

  /// No description provided for @wellSafetyInfo.
  ///
  /// In en, this message translates to:
  /// **'Safety information'**
  String get wellSafetyInfo;

  /// No description provided for @wellBreathStopInfo.
  ///
  /// In en, this message translates to:
  /// **'Keep the breath gentle and never hold it. If you feel dizzy, light-headed, short of breath, panicky or more distressed, stop and breathe normally.'**
  String get wellBreathStopInfo;

  /// Instruction when animations are off; the cues are the 'Breathe in'/'Breathe out' labels
  ///
  /// In en, this message translates to:
  /// **'Breathe in while the count runs on “{inCue}”, and out on “{outCue}”. Through your nose if that is comfortable.'**
  String wellBreathHowReduced(String inCue, String outCue);

  /// No description provided for @wellBreathHow.
  ///
  /// In en, this message translates to:
  /// **'In as it grows, out as it shrinks. Breathe through your nose if that is comfortable.'**
  String get wellBreathHow;

  /// Written text of an audio session
  ///
  /// In en, this message translates to:
  /// **'Transcript'**
  String get wellTranscript;

  /// No description provided for @wellSleepTimer.
  ///
  /// In en, this message translates to:
  /// **'Sleep timer'**
  String get wellSleepTimer;

  /// No description provided for @wellSleepTimerOff.
  ///
  /// In en, this message translates to:
  /// **'Off · play to the end'**
  String get wellSleepTimerOff;

  /// No description provided for @wellPauseAfter.
  ///
  /// In en, this message translates to:
  /// **'Pause after {minutes} min'**
  String wellPauseAfter(int minutes);

  /// No description provided for @wellCloseSession.
  ///
  /// In en, this message translates to:
  /// **'Close session'**
  String get wellCloseSession;

  /// No description provided for @wellCaptionsOn.
  ///
  /// In en, this message translates to:
  /// **'Captions on'**
  String get wellCaptionsOn;

  /// No description provided for @wellCaptionsOff.
  ///
  /// In en, this message translates to:
  /// **'Captions off'**
  String get wellCaptionsOff;

  /// No description provided for @wellClosePlayer.
  ///
  /// In en, this message translates to:
  /// **'Close player'**
  String get wellClosePlayer;

  /// No description provided for @wellSleepTimerSet.
  ///
  /// In en, this message translates to:
  /// **'{minutes, plural, =1{Sleep timer, 1 minute} other{Sleep timer, {minutes} minutes}}'**
  String wellSleepTimerSet(int minutes);

  /// Yoga player progress; shown in capitals
  ///
  /// In en, this message translates to:
  /// **'Pose {current} of {total}'**
  String wellPoseOf(int current, int total);

  /// Audio player progress; shown in capitals
  ///
  /// In en, this message translates to:
  /// **'Stage {current} of {total}'**
  String wellStageOf(int current, int total);

  /// Instruction for the chair version of a pose
  ///
  /// In en, this message translates to:
  /// **'Seated: {line}'**
  String wellSeated(String line);

  /// No description provided for @wellBack10.
  ///
  /// In en, this message translates to:
  /// **'Back 10 seconds'**
  String get wellBack10;

  /// No description provided for @wellForward10.
  ///
  /// In en, this message translates to:
  /// **'Forward 10 seconds'**
  String get wellForward10;

  /// No description provided for @wellStandingVersion.
  ///
  /// In en, this message translates to:
  /// **'Standing version'**
  String get wellStandingVersion;

  /// No description provided for @wellChairVersion.
  ///
  /// In en, this message translates to:
  /// **'Chair version'**
  String get wellChairVersion;

  /// No description provided for @wellNextPose.
  ///
  /// In en, this message translates to:
  /// **'Next pose'**
  String get wellNextPose;

  /// No description provided for @wellBackgroundSound.
  ///
  /// In en, this message translates to:
  /// **'Background sound'**
  String get wellBackgroundSound;

  /// No description provided for @wellBackgroundSoundOn.
  ///
  /// In en, this message translates to:
  /// **'Background sound on'**
  String get wellBackgroundSoundOn;

  /// No description provided for @wellBackgroundSoundOff.
  ///
  /// In en, this message translates to:
  /// **'Background sound off'**
  String get wellBackgroundSoundOff;

  /// No description provided for @wellPlaybackSpeed.
  ///
  /// In en, this message translates to:
  /// **'Playback speed {speed}'**
  String wellPlaybackSpeed(String speed);

  /// No description provided for @wellSafetyWhenStop.
  ///
  /// In en, this message translates to:
  /// **'Safety: when to stop'**
  String get wellSafetyWhenStop;

  /// No description provided for @wellPainDizziness.
  ///
  /// In en, this message translates to:
  /// **'Pain, dizziness or distress?'**
  String get wellPainDizziness;

  /// No description provided for @wellStopAnyTime.
  ///
  /// In en, this message translates to:
  /// **'Stop at any time'**
  String get wellStopAnyTime;

  /// No description provided for @wellHideTranscript.
  ///
  /// In en, this message translates to:
  /// **'Hide transcript'**
  String get wellHideTranscript;

  /// No description provided for @wellVideoSemantic.
  ///
  /// In en, this message translates to:
  /// **'{title} video'**
  String wellVideoSemantic(String title);

  /// No description provided for @wellVideoChairSemantic.
  ///
  /// In en, this message translates to:
  /// **'{title} video, chair version'**
  String wellVideoChairSemantic(String title);

  /// No description provided for @wellTranscriptLineSemantic.
  ///
  /// In en, this message translates to:
  /// **'{time}, {title}. {line}'**
  String wellTranscriptLineSemantic(String time, String title, String line);

  /// No description provided for @wellRestWell.
  ///
  /// In en, this message translates to:
  /// **'Rest well'**
  String get wellRestWell;

  /// No description provided for @wellNicelyDone.
  ///
  /// In en, this message translates to:
  /// **'Nicely done'**
  String get wellNicelyDone;

  /// No description provided for @wellAnyPracticeCounts.
  ///
  /// In en, this message translates to:
  /// **'Any practice counts.'**
  String get wellAnyPracticeCounts;

  /// No description provided for @wellEverythingToday.
  ///
  /// In en, this message translates to:
  /// **'That is everything for today.'**
  String get wellEverythingToday;

  /// done/total are number words from wellNumberWord
  ///
  /// In en, this message translates to:
  /// **'That is {done} of {total} for today.'**
  String wellProgressToday(String done, String total);

  /// A small number (given as digits) written as a word inside a sentence; keep other{{n}} for larger numbers
  ///
  /// In en, this message translates to:
  /// **'{n, select, 0{none} 1{one} 2{two} 3{three} 4{four} 5{five} 6{six} 7{seven} 8{eight} other{{n}}}'**
  String wellNumberWord(String n);

  /// No description provided for @wellDoneBody.
  ///
  /// In en, this message translates to:
  /// **'{title} · {minutes} min. {progress}'**
  String wellDoneBody(String title, int minutes, String progress);

  /// No description provided for @wellDoneBodyQuiet.
  ///
  /// In en, this message translates to:
  /// **'{title} · {minutes} min. {progress} Nothing else to do tonight.'**
  String wellDoneBodyQuiet(String title, int minutes, String progress);

  /// No description provided for @wellStoppingFine.
  ///
  /// In en, this message translates to:
  /// **'Stopping is always fine'**
  String get wellStoppingFine;

  /// No description provided for @wellPractisedFor.
  ///
  /// In en, this message translates to:
  /// **'You practised for {minutes} min. That still counts, if you want it to.'**
  String wellPractisedFor(int minutes);

  /// No description provided for @wellListeningIsPractice.
  ///
  /// In en, this message translates to:
  /// **'Listening to what you need is part of the practice.'**
  String get wellListeningIsPractice;

  /// No description provided for @wellCountItToday.
  ///
  /// In en, this message translates to:
  /// **'Count it for today'**
  String get wellCountItToday;

  /// No description provided for @wellBackToToday.
  ///
  /// In en, this message translates to:
  /// **'Back to today'**
  String get wellBackToToday;

  /// No description provided for @wellTalkWithCompanion.
  ///
  /// In en, this message translates to:
  /// **'Talk about it with the companion'**
  String get wellTalkWithCompanion;

  /// No description provided for @wellFeedbackPrompt.
  ///
  /// In en, this message translates to:
  /// **'Your answer shapes what we suggest next.'**
  String get wellFeedbackPrompt;

  /// No description provided for @wellFeedbackHelpfulReply.
  ///
  /// In en, this message translates to:
  /// **'Thank you. We will suggest more like this.'**
  String get wellFeedbackHelpfulReply;

  /// No description provided for @wellFeedbackNotHelpfulReply.
  ///
  /// In en, this message translates to:
  /// **'Thanks for saying. We will suggest it less often and try something different.'**
  String get wellFeedbackNotHelpfulReply;

  /// No description provided for @wellFeedbackUncomfortableReply.
  ///
  /// In en, this message translates to:
  /// **'Thank you for telling us. We will stop suggesting this one. You never need to push through discomfort.'**
  String get wellFeedbackUncomfortableReply;

  /// No description provided for @wellGentlerOption.
  ///
  /// In en, this message translates to:
  /// **'A gentler option'**
  String get wellGentlerOption;

  /// No description provided for @wellHowDidThatFeel.
  ///
  /// In en, this message translates to:
  /// **'How did that feel?'**
  String get wellHowDidThatFeel;

  /// No description provided for @wellFeedbackNotSaved.
  ///
  /// In en, this message translates to:
  /// **'Your answer did not save. Try again in a moment.'**
  String get wellFeedbackNotSaved;

  /// No description provided for @wellWorseReply.
  ///
  /// In en, this message translates to:
  /// **'We are sorry it made things harder. We will not suggest it again. If the feeling stays with you, talking to someone can help.'**
  String get wellWorseReply;

  /// No description provided for @wellTalkItThrough.
  ///
  /// In en, this message translates to:
  /// **'Talk it through'**
  String get wellTalkItThrough;

  /// No description provided for @wellTalkItThroughSub.
  ///
  /// In en, this message translates to:
  /// **'AI companion · not a clinician'**
  String get wellTalkItThroughSub;

  /// No description provided for @wellFindProfessional.
  ///
  /// In en, this message translates to:
  /// **'Find a professional'**
  String get wellFindProfessional;

  /// No description provided for @wellFindProfessionalSub.
  ///
  /// In en, this message translates to:
  /// **'Counsellors and psychologists with time this week'**
  String get wellFindProfessionalSub;

  /// No description provided for @wellNeedHelpNow.
  ///
  /// In en, this message translates to:
  /// **'Need help right now?'**
  String get wellNeedHelpNow;

  /// No description provided for @wellNeedHelpNowSub.
  ///
  /// In en, this message translates to:
  /// **'Free, immediate support, any time'**
  String get wellNeedHelpNowSub;

  /// Keep the name Mettafy untranslated
  ///
  /// In en, this message translates to:
  /// **'Mettafy supports wellbeing. It does not diagnose or treat.'**
  String get wellMettafyDisclaimer;

  /// No description provided for @wellFeelNow.
  ///
  /// In en, this message translates to:
  /// **'How do you feel now?'**
  String get wellFeelNow;

  /// No description provided for @wellFeelBefore.
  ///
  /// In en, this message translates to:
  /// **'Before, you said {mood}.'**
  String wellFeelBefore(String mood);

  /// Mood before and after a practice.
  ///
  /// In en, this message translates to:
  /// **'From {before} to {after}.'**
  String wellFeelUp(String before, String after);

  /// No description provided for @wellFeelUpBody.
  ///
  /// In en, this message translates to:
  /// **'A few minutes made a difference today. That\'s yours to keep.'**
  String get wellFeelUpBody;

  /// No description provided for @wellFeelSame.
  ///
  /// In en, this message translates to:
  /// **'You stayed steady. Taking the time counts, whatever the feeling.'**
  String get wellFeelSame;

  /// No description provided for @wellFeelLow.
  ///
  /// In en, this message translates to:
  /// **'Thank you for being honest. Some days are heavy, and you don\'t have to carry it alone.'**
  String get wellFeelLow;

  /// No description provided for @wellFeelThanks.
  ///
  /// In en, this message translates to:
  /// **'Thanks. That helps Mettafy learn what works for you.'**
  String get wellFeelThanks;

  /// No description provided for @wellNewStar.
  ///
  /// In en, this message translates to:
  /// **'A new star in your sky'**
  String get wellNewStar;
}

class _L10nDelegate extends LocalizationsDelegate<L10n> {
  const _L10nDelegate();

  @override
  Future<L10n> load(Locale locale) {
    return SynchronousFuture<L10n>(lookupL10n(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'bn',
    'en',
    'es',
    'fr',
    'gu',
    'hi',
    'kn',
    'ml',
    'mr',
    'or',
    'pt',
    'ru',
    'sw',
    'ta',
    'te',
    'ur',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_L10nDelegate old) => false;
}

L10n lookupL10n(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return L10nAr();
    case 'bn':
      return L10nBn();
    case 'en':
      return L10nEn();
    case 'es':
      return L10nEs();
    case 'fr':
      return L10nFr();
    case 'gu':
      return L10nGu();
    case 'hi':
      return L10nHi();
    case 'kn':
      return L10nKn();
    case 'ml':
      return L10nMl();
    case 'mr':
      return L10nMr();
    case 'or':
      return L10nOr();
    case 'pt':
      return L10nPt();
    case 'ru':
      return L10nRu();
    case 'sw':
      return L10nSw();
    case 'ta':
      return L10nTa();
    case 'te':
      return L10nTe();
    case 'ur':
      return L10nUr();
    case 'zh':
      return L10nZh();
  }

  throw FlutterError(
    'L10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
