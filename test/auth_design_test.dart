import 'dart:io';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:happyn/core/theme/app_theme.dart';
import 'package:happyn/features/auth/welcome_screen.dart';
import 'package:happyn/features/auth/onboarding_screen.dart';
import 'package:happyn/features/auth/auth_choice_screen.dart';
import 'package:happyn/l10n/app_localizations.dart';

void main() {
  GoogleFonts.config.allowRuntimeFetching = false;
  for (final lang in ['en', 'fr']) {
    for (final scale in [1.0, 1.6]) {
      for (final size in [
        const Size(390, 844),
        const Size(320, 568),
        const Size(1032, 1376),
      ]) {
        testWidgets('Parcours $lang ${size.width} texte $scale', (
          tester,
        ) async {
          tester.platformDispatcher.textScaleFactorTestValue = scale;
          addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
          tester.view.physicalSize = size;
          tester.view.devicePixelRatio = 1;
          addTearDown(tester.view.resetPhysicalSize);
          addTearDown(tester.view.resetDevicePixelRatio);
          final boundary = GlobalKey();
          await tester.pumpWidget(
            ProviderScope(
              child: RepaintBoundary(
                key: boundary,
                child: MaterialApp(
                  debugShowCheckedModeBanner: false,
                  theme: AppTheme.darkTheme,
                  locale: Locale(lang),
                  localizationsDelegates: const [
                    AppLocalizations.delegate,
                    GlobalMaterialLocalizations.delegate,
                    GlobalWidgetsLocalizations.delegate,
                    GlobalCupertinoLocalizations.delegate,
                  ],
                  supportedLocales: AppLocalizations.supportedLocales,
                  home: const WelcomeScreen(),
                  routes: {
                    '/onboarding': (_) => const OnboardingScreen(),
                    '/signup': (_) => const AuthChoiceScreen(signUp: true),
                  },
                ),
              ),
            ),
          );
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);
          final context = tester.element(find.byType(WelcomeScreen));
          final l = AppLocalizations.of(context);
          Future<void> capture(String name) async {
            if (size.width != 390 ||
                scale != 1.0 ||
                !const bool.fromEnvironment('HAPPYN_CAPTURE')) {
              return;
            }
            await tester.runAsync(() async {
              await GoogleFonts.pendingFonts();
            });
            await tester.pumpAndSettle();
            await tester.runAsync(() async {
              final image =
                  await (boundary.currentContext!.findRenderObject()
                          as RenderRepaintBoundary)
                      .toImage();
              final data = await image.toByteData(
                format: ui.ImageByteFormat.png,
              );
              File(
                '/tmp/happyn-$lang-$name.png',
              ).writeAsBytesSync(data!.buffer.asUint8List());
              image.dispose();
            });
          }

          await tester.runAsync(() async {
            await GoogleFonts.pendingFonts();
            final icons = FontLoader('MaterialIcons')
              ..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'));
            await icons.load();
            for (final name in ['basketball', 'music', 'meetup']) {
              await precacheImage(
                AssetImage('assets/images/onboarding_$name.png'),
                context,
              );
            }
            await precacheImage(
              const AssetImage('assets/images/logo_h.png'),
              context,
            );
          });
          await tester.pumpAndSettle();
          await capture('welcome');
          await tester.ensureVisible(find.text(l.getStarted));
          await tester.tap(find.text(l.getStarted));
          await tester.pumpAndSettle();
          expect(find.text(l.onbTitle1), findsOneWidget);
          expect(tester.takeException(), isNull);
          await capture('discover');
          for (var i = 0; i < 2; i++) {
            await tester.tap(find.text(l.onbContinue));
            await tester.pumpAndSettle();
            expect(tester.takeException(), isNull);
          }
          expect(find.text(l.onbTitle3), findsOneWidget);
          await capture('ticket');
          await tester.tap(find.text(l.getStarted));
          await tester.pumpAndSettle();
          await tester.ensureVisible(find.text(l.continueWithEmail));
          await tester.tap(find.text(l.continueWithEmail));
          await tester.pumpAndSettle();
          expect(find.byType(TextField), findsNWidgets(3));
          expect(tester.takeException(), isNull);
          await capture('signup');
          // Le clavier ne doit pas bloquer le défilement vers le bouton.
          tester.view.viewInsets = const FakeViewPadding(bottom: 280);
          await tester.tap(find.byType(TextField).first);
          await tester.pumpAndSettle();
          await tester.ensureVisible(find.text(l.createAccount).first);
          expect(tester.takeException(), isNull);
          tester.view.resetViewInsets();
        });
      }
    }
  }
}
