import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:prompt_expert/providers/locale_provider.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:prompt_expert/l10n/generated/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('Multi-language System Tests', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
    });

    testWidgets('Should switch language and update UI', (WidgetTester tester) async {
      final localeProvider = LocaleProvider();

      await tester.pumpWidget(
        ChangeNotifierProvider.value(
          value: localeProvider,
          child: Consumer<LocaleProvider>(
            builder: (context, provider, _) {
              return MaterialApp(
                locale: provider.currentLocale,
                supportedLocales: LocaleProvider.supportedLocales,
                localizationsDelegates: const [
                  AppLocalizations.delegate,
                  GlobalMaterialLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                ],
                home: Scaffold(
                  body: Builder(builder: (context) {
                    // AppLocalizations.of() is guaranteed non-null when delegate is present
                    return Text(AppLocalizations.of(context).welcome);
                  }),
                ),
              );
            },
          ),
        ),
      );

      // 1. Vérifier l'anglais par défaut
      await tester.pumpAndSettle();
      expect(find.text('Welcome to Prompt Expert'), findsOneWidget);

      // 2. Changer en Français
      await localeProvider.setLocale(const Locale('fr'));
      await tester.pumpAndSettle();
      expect(find.text('Bienvenue sur Prompt Expert'), findsOneWidget);

      // 3. Changer en Arabe (RTL)
      await localeProvider.setLocale(const Locale('ar'));
      await tester.pumpAndSettle();
      expect(find.text('مرحبا بك to Prompt Expert'), findsOneWidget);
    });
  });
}