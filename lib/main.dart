import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:phase_zero_wizard/l10n/app_localizations.dart';
import 'theme/app_theme.dart';
import 'providers/wizard_provider.dart';
import 'screens/wizard_screen.dart';

void main() {
  runApp(const ProviderScope(child: PhaseZeroApp()));
}

class PhaseZeroApp extends ConsumerWidget {
  const PhaseZeroApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(localeProvider);
    return MaterialApp(
      title: 'Phase Zero Wizard',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      home: const WizardScreen(),
    );
  }
}
