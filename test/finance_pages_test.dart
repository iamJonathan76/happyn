import 'dart:io';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:happyn/core/providers/organizer_dashboard_provider.dart';
import 'package:happyn/core/providers/payout_provider.dart';
import 'package:happyn/core/theme/app_theme.dart';
import 'package:happyn/features/settings/organizer_dashboard_screen.dart';
import 'package:happyn/features/settings/payouts_screen.dart';
import 'package:happyn/l10n/app_localizations.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'support/finance_fixtures.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  GoogleFonts.config.allowRuntimeFetching = false;
  setUpAll(() async {
    await initializeDateFormatting();
  });
  test('Un tarif payant sans argent ne constitue pas un versement', () {
    expect(financeEvent().hasPayout, isFalse);
    expect(financeEvent(isPaid: true, tickets: 0).hasPayout, isFalse);
    expect(
      financeEvent(isPaid: true, net: 0, status: 'manual').hasPayout,
      isFalse,
    );
    expect(financeEvent(isPaid: true, net: 1800).hasUpcomingPayout, isTrue);
    expect(
      financeEvent(isPaid: true, net: 1800, status: 'paid').hasUpcomingPayout,
      isFalse,
    );
    // Changer les tarifs après une vente ne doit pas masquer son argent.
    expect(financeEvent(isPaid: false, net: 1800).hasPayout, isTrue);
  });

  Future<AppLocalizations> mount(
    WidgetTester tester, {
    String lang = 'en',
    Widget page = const OrganizerDashboardScreen(),
    List<OrganizerEventStat>? events,
    List<PayoutLine> payouts = const [],
    PayoutAccount account = readyFinanceAccount,
    Size size = const Size(390, 844),
    double scale = 1,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = scale;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          organizerDashboardProvider.overrideWith(
            (ref, range) async => events ?? freeFinanceEvents,
          ),
          payoutAccountProvider.overrideWith((ref) async => account),
          myPayoutsProvider.overrideWith((ref) async => payouts),
        ],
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
          home: RepaintBoundary(key: const ValueKey('capture'), child: page),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.runAsync(() async {
      await GoogleFonts.pendingFonts();
      final icons = FontLoader('MaterialIcons')
        ..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'));
      await icons.load();
    });
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    return AppLocalizations.of(tester.element(find.byType(page.runtimeType)));
  }

  Future<void> capture(WidgetTester tester, String name) async {
    if (!const bool.fromEnvironment('HAPPYN_CAPTURE')) return;
    await tester.runAsync(() async {
      final boundary = tester.renderObject<RenderRepaintBoundary>(
        find.byKey(const ValueKey('capture')),
      );
      final im = await boundary.toImage(pixelRatio: 2);
      final data = await im.toByteData(format: ui.ImageByteFormat.png);
      File(
        '/tmp/happyn-finance-$name.png',
      ).writeAsBytesSync(data!.buffer.asUint8List());
      im.dispose();
    });
  }

  for (final lang in ['en', 'fr']) {
    for (final config in [
      (const Size(390, 844), 1.0),
      (const Size(320, 568), 1.6),
      (const Size(1032, 1376), 1.6),
    ]) {
      testWidgets('Événements gratuits $lang $config', (tester) async {
        final l = await mount(
          tester,
          lang: lang,
          size: config.$1,
          scale: config.$2,
        );
        expect(find.text(l.dashNextPayout), findsNothing);
        expect(find.text(l.payoutStateHeld), findsNothing);
        expect(find.text(l.financeReserved), findsOneWidget);
        if (config.$1.width == 390) await capture(tester, '$lang-revenue');
        await tester.scrollUntilVisible(find.text('RobotLab'), 150);
        expect(find.text(l.dashFree), findsWidgets);
        expect(tester.takeException(), isNull);
      });
      testWidgets('Compte et historique $lang $config', (tester) async {
        final l = await mount(
          tester,
          lang: lang,
          page: const PayoutsScreen(),
          size: config.$1,
          scale: config.$2,
        );
        expect(find.text(l.financeVerified), findsOneWidget);
        if (config.$1.width == 390) await capture(tester, '$lang-payouts');
        await tester.ensureVisible(find.text(l.financeHistory));
        await tester.tap(find.text(l.financeHistory));
        await tester.pumpAndSettle();
        expect(find.text(l.financeNoHistory), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    }
    testWidgets('Vraie retenue et versement effectué $lang', (tester) async {
      final l = await mount(
        tester,
        lang: lang,
        events: [
          financeEvent(isPaid: true, net: 1800),
          financeEvent(
            title: 'Already paid',
            isPaid: true,
            net: 2500,
            status: 'paid',
          ),
          financeEvent(title: 'No sale', isPaid: true, tickets: 0),
        ],
      );
      await tester.scrollUntilVisible(
        find.text(l.dashNextPayout.toUpperCase()),
        100,
      );
      expect(find.text(l.dashHoldNoScans), findsOneWidget);
      await tester.scrollUntilVisible(find.text('No sale'), 150);
      expect(find.textContaining(l.financeNoPayout), findsOneWidget);
      expect(
        find.text(l.payoutStatusPaid),
        findsNothing,
      ); // Le statut versé est dans la ligne combinée.
      expect(tester.takeException(), isNull);
    });
    testWidgets('Historique financier conservé $lang', (tester) async {
      final l = await mount(
        tester,
        lang: lang,
        page: const PayoutsScreen(),
        payouts: [
          financePayout(status: 'paid'),
          financePayout(status: 'cancelled', net: 0),
        ],
      );
      await tester.tap(find.text(l.financeHistory));
      await tester.pumpAndSettle();
      expect(find.text(l.payoutStatusPaid), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text(l.payoutStatusCancelled),
        150,
        scrollable: find.byType(Scrollable).last,
      );
      expect(tester.takeException(), isNull);
    });
  }
}
