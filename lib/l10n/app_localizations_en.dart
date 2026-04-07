// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Phase Zero Wizard';

  @override
  String get welcomeSubtitle =>
      'Bridge the gap between human ideas and AI syntax.';

  @override
  String get startButton => 'Start Configuration';

  @override
  String get nextButton => 'Next';

  @override
  String get backButton => 'Back';

  @override
  String get copyButton => 'Copy to Clipboard';

  @override
  String get copiedMessage => 'Copied to clipboard!';

  @override
  String get resultTitle => 'Configuration Complete!';

  @override
  String get resultSubtitle =>
      'Copy the generated rules below and paste them into your project\'s rules.txt or .cursorrules file.';

  @override
  String get q1Text => 'How big is the ultimate vision for this app?';

  @override
  String get q1cA =>
      'Just a quick prototype or an MVP to test an idea fast. It might be thrown away later.';

  @override
  String get q1cB =>
      'A solid, standard business app. It will have multiple features and be maintained by a team.';

  @override
  String get q1cC =>
      'A massive, complex enterprise application (Banking, Healthcare).';

  @override
  String get q2Text =>
      'If the user walks into a subway tunnel with zero internet, what should the app do?';

  @override
  String get q2cA => 'The app becomes useless. Show a \"No Internet\" screen.';

  @override
  String get q2cB =>
      'They can view old data they already loaded (like reading old emails), but can\'t create anything new.';

  @override
  String get q2cC =>
      'They can use the app normally! They can edit things, and it magically syncs to the cloud later when the internet comes back.';

  @override
  String get q3Text =>
      'Do things on the screen need to update instantly when someone else does something? (Like a live chat, Uber tracker, or stock ticker?)';

  @override
  String get q3cA =>
      'No, data just loads when the user opens the page or pulls-to-refresh.';

  @override
  String get q3cB =>
      'Yes, it must be instantly live without the user touching anything.';

  @override
  String get q4Text =>
      'Will you ever send a link to a user that opens directly to a specific page deep inside the app? (Or are we building a Web version?)';

  @override
  String get q4cA =>
      'No, people just open the app and start at the home screen.';

  @override
  String get q4cB => 'Yes, link sharing (deep linking) is required.';

  @override
  String get q5Text => 'Where is the user data being saved in the cloud?';

  @override
  String get q5cA =>
      'I need an easy all-in-one backend. I don\'t want to write custom server code.';

  @override
  String get q5cB =>
      'Another team built an API server for me. I just have web links (URLs).';

  @override
  String get q5cC => 'Everything stays on the user\'s phone. No cloud.';

  @override
  String get q6Text => 'How unique does the app need to look?';

  @override
  String get q6cA =>
      'Clean, standard, and familiar. Just use default Google/Apple looking components to save time.';

  @override
  String get q6cB =>
      'Highly custom. We have our own unique brand colors, custom shapes, and a Figma file.';

  @override
  String get q7Text => 'Who is using this app?';

  @override
  String get q7cA => 'People speaking just one language (for now).';

  @override
  String get q7cB =>
      'People across the world. It needs to support multiple languages instantly.';

  @override
  String get q8Text =>
      'Does the app need to talk to the phone\'s physical hardware?';

  @override
  String get q8cA =>
      'No, it just reads and writes text and images on the screen.';

  @override
  String get q8cB =>
      'Yes, it uses the Camera, GPS Location, Bluetooth, or Microphone.';

  @override
  String get q9Text => 'How strict do we need to be about bugs right now?';

  @override
  String get q9cA =>
      'Move fast and break things. Just get it built so we can see it.';

  @override
  String get q9cB =>
      'The core math and logic must work perfectly, but visual UI bugs are okay.';

  @override
  String get q9cC => 'Bank-level stability. It cannot crash.';

  @override
  String progressText(int current, int total) {
    return 'Question $current of $total';
  }
}
