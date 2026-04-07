import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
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
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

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
    Locale('en'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Phase Zero Wizard'**
  String get appTitle;

  /// No description provided for @welcomeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Bridge the gap between human ideas and AI syntax.'**
  String get welcomeSubtitle;

  /// No description provided for @startButton.
  ///
  /// In en, this message translates to:
  /// **'Start Configuration'**
  String get startButton;

  /// No description provided for @nextButton.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get nextButton;

  /// No description provided for @backButton.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get backButton;

  /// No description provided for @copyButton.
  ///
  /// In en, this message translates to:
  /// **'Copy to Clipboard'**
  String get copyButton;

  /// No description provided for @copiedMessage.
  ///
  /// In en, this message translates to:
  /// **'Copied to clipboard!'**
  String get copiedMessage;

  /// No description provided for @resultTitle.
  ///
  /// In en, this message translates to:
  /// **'Configuration Complete!'**
  String get resultTitle;

  /// No description provided for @resultSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Copy the generated rules below and paste them into your project\'s rules.txt or .cursorrules file.'**
  String get resultSubtitle;

  /// No description provided for @q1Text.
  ///
  /// In en, this message translates to:
  /// **'How big is the ultimate vision for this app?'**
  String get q1Text;

  /// No description provided for @q1cA.
  ///
  /// In en, this message translates to:
  /// **'Just a quick prototype or an MVP to test an idea fast. It might be thrown away later.'**
  String get q1cA;

  /// No description provided for @q1cB.
  ///
  /// In en, this message translates to:
  /// **'A solid, standard business app. It will have multiple features and be maintained by a team.'**
  String get q1cB;

  /// No description provided for @q1cC.
  ///
  /// In en, this message translates to:
  /// **'A massive, complex enterprise application (Banking, Healthcare).'**
  String get q1cC;

  /// No description provided for @q2Text.
  ///
  /// In en, this message translates to:
  /// **'If the user walks into a subway tunnel with zero internet, what should the app do?'**
  String get q2Text;

  /// No description provided for @q2cA.
  ///
  /// In en, this message translates to:
  /// **'The app becomes useless. Show a \"No Internet\" screen.'**
  String get q2cA;

  /// No description provided for @q2cB.
  ///
  /// In en, this message translates to:
  /// **'They can view old data they already loaded (like reading old emails), but can\'t create anything new.'**
  String get q2cB;

  /// No description provided for @q2cC.
  ///
  /// In en, this message translates to:
  /// **'They can use the app normally! They can edit things, and it magically syncs to the cloud later when the internet comes back.'**
  String get q2cC;

  /// No description provided for @q3Text.
  ///
  /// In en, this message translates to:
  /// **'Do things on the screen need to update instantly when someone else does something? (Like a live chat, Uber tracker, or stock ticker?)'**
  String get q3Text;

  /// No description provided for @q3cA.
  ///
  /// In en, this message translates to:
  /// **'No, data just loads when the user opens the page or pulls-to-refresh.'**
  String get q3cA;

  /// No description provided for @q3cB.
  ///
  /// In en, this message translates to:
  /// **'Yes, it must be instantly live without the user touching anything.'**
  String get q3cB;

  /// No description provided for @q4Text.
  ///
  /// In en, this message translates to:
  /// **'Will you ever send a link to a user that opens directly to a specific page deep inside the app? (Or are we building a Web version?)'**
  String get q4Text;

  /// No description provided for @q4cA.
  ///
  /// In en, this message translates to:
  /// **'No, people just open the app and start at the home screen.'**
  String get q4cA;

  /// No description provided for @q4cB.
  ///
  /// In en, this message translates to:
  /// **'Yes, link sharing (deep linking) is required.'**
  String get q4cB;

  /// No description provided for @q5Text.
  ///
  /// In en, this message translates to:
  /// **'Where is the user data being saved in the cloud?'**
  String get q5Text;

  /// No description provided for @q5cA.
  ///
  /// In en, this message translates to:
  /// **'I need an easy all-in-one backend. I don\'t want to write custom server code.'**
  String get q5cA;

  /// No description provided for @q5cB.
  ///
  /// In en, this message translates to:
  /// **'Another team built an API server for me. I just have web links (URLs).'**
  String get q5cB;

  /// No description provided for @q5cC.
  ///
  /// In en, this message translates to:
  /// **'Everything stays on the user\'s phone. No cloud.'**
  String get q5cC;

  /// No description provided for @q6Text.
  ///
  /// In en, this message translates to:
  /// **'How unique does the app need to look?'**
  String get q6Text;

  /// No description provided for @q6cA.
  ///
  /// In en, this message translates to:
  /// **'Clean, standard, and familiar. Just use default Google/Apple looking components to save time.'**
  String get q6cA;

  /// No description provided for @q6cB.
  ///
  /// In en, this message translates to:
  /// **'Highly custom. We have our own unique brand colors, custom shapes, and a Figma file.'**
  String get q6cB;

  /// No description provided for @q7Text.
  ///
  /// In en, this message translates to:
  /// **'Who is using this app?'**
  String get q7Text;

  /// No description provided for @q7cA.
  ///
  /// In en, this message translates to:
  /// **'People speaking just one language (for now).'**
  String get q7cA;

  /// No description provided for @q7cB.
  ///
  /// In en, this message translates to:
  /// **'People across the world. It needs to support multiple languages instantly.'**
  String get q7cB;

  /// No description provided for @q8Text.
  ///
  /// In en, this message translates to:
  /// **'Does the app need to talk to the phone\'s physical hardware?'**
  String get q8Text;

  /// No description provided for @q8cA.
  ///
  /// In en, this message translates to:
  /// **'No, it just reads and writes text and images on the screen.'**
  String get q8cA;

  /// No description provided for @q8cB.
  ///
  /// In en, this message translates to:
  /// **'Yes, it uses the Camera, GPS Location, Bluetooth, or Microphone.'**
  String get q8cB;

  /// No description provided for @q9Text.
  ///
  /// In en, this message translates to:
  /// **'How strict do we need to be about bugs right now?'**
  String get q9Text;

  /// No description provided for @q9cA.
  ///
  /// In en, this message translates to:
  /// **'Move fast and break things. Just get it built so we can see it.'**
  String get q9cA;

  /// No description provided for @q9cB.
  ///
  /// In en, this message translates to:
  /// **'The core math and logic must work perfectly, but visual UI bugs are okay.'**
  String get q9cB;

  /// No description provided for @q9cC.
  ///
  /// In en, this message translates to:
  /// **'Bank-level stability. It cannot crash.'**
  String get q9cC;

  /// No description provided for @progressText.
  ///
  /// In en, this message translates to:
  /// **'Question {current} of {total}'**
  String progressText(int current, int total);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
