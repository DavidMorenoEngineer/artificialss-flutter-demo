import 'package:artificialss_flutter_demo/app.dart';
import 'package:artificialss_flutter_demo/core/di/injection.dart';
import 'package:artificialss_flutter_demo/core/theme/ax_theme.dart';
import 'package:artificialss_flutter_demo/features/portfolio/presentation/pages/product_detail_page.dart';
import 'package:artificialss_flutter_demo/features/shell/presentation/app_destination.dart';
import 'package:artificialss_flutter_demo/features/shell/presentation/widgets/bottom_nav.dart';
import 'package:artificialss_flutter_demo/features/shell/presentation/widgets/top_nav.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> pumpApp(WidgetTester tester, Size size) async {
  tester.view.physicalSize = size * 2;
  tester.view.devicePixelRatio = 2;
  addTearDown(tester.view.reset);
  await getIt.reset();
  configureDependencies();
  await tester.pumpWidget(const ArtificialssDemoApp());
  await tester.pump(const Duration(milliseconds: 100));
}

/// Pumps in 100 ms frames so animations and streamed tokens actually advance.
Future<void> settle(WidgetTester tester, Duration total) async {
  for (var t = Duration.zero; t < total; t += const Duration(milliseconds: 100)) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Finder navItem(String text) {
  final bottom = find.byType(AxBottomNav);
  final nav = bottom.evaluate().isNotEmpty ? bottom : find.byType(AxTopNav);
  return find.descendant(of: nav, matching: find.text(text));
}

void main() {
  setUpAll(() => AxFonts.enabled = false);
  tearDown(() => getIt.reset());

  testWidgets('phone: bottom bar carries the same six items as the website nav', (tester) async {
    await pumpApp(tester, const Size(390, 844));
    expect(find.byType(AxBottomNav), findsOneWidget);
    expect(find.byType(AxTopNav), findsNothing);
    for (final d in AppDestination.values) {
      expect(navItem(d.shortLabel), findsOneWidget);
    }
    expect(find.text('Ask the Lab'), findsWidgets);
  });

  testWidgets('desktop: the same destinations move to a website-style top nav', (tester) async {
    await pumpApp(tester, const Size(1280, 800));
    expect(find.byType(AxTopNav), findsOneWidget);
    expect(find.byType(AxBottomNav), findsNothing);
    for (final d in AppDestination.values) {
      expect(navItem(d.label), findsOneWidget);
    }
  });

  for (final dark in [true, false]) {
    for (final size in const [Size(360, 740), Size(768, 1024), Size(1440, 900)]) {
      testWidgets(
        'every screen lays out without overflow at ${size.width.toInt()}x${size.height.toInt()} (${dark ? 'dark' : 'light'})',
        (tester) async {
          await pumpApp(tester, size);
          if (!dark) {
            await tester.tap(find.byTooltip('Toggle theme'));
            await settle(tester, const Duration(milliseconds: 400)); // AnimatedTheme needs several frames
            expect(Theme.of(tester.element(find.byType(Scaffold).first)).brightness, Brightness.light);
          }
          for (final d in AppDestination.values) {
            await tester.tap(navItem(size.width >= 900 ? d.label : d.shortLabel));
            await tester.pump(const Duration(milliseconds: 300));
            expect(tester.takeException(), isNull, reason: '${d.label} overflowed at $size');
          }
        },
      );
    }
  }

  testWidgets('portfolio: status filter narrows the grid and a card opens its detail view', (tester) async {
    await pumpApp(tester, const Size(1280, 900));
    await tester.tap(navItem('Portfolio'));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('SHOWING 9 OF 9 PRODUCTS'), findsOneWidget);

    await tester.tap(find.widgetWithText(ChoiceChip, 'Alpha'));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('SHOWING 2 OF 9 PRODUCTS'), findsOneWidget);

    await tester.ensureVisible(find.text('CryptoAlly.dev'));
    await tester.pump();
    await tester.tap(find.text('CryptoAlly.dev'));
    await settle(tester, const Duration(milliseconds: 600));
    expect(find.byType(ProductDetailPage), findsOneWidget);
    expect(find.text('Live, free portfolio tracking for cryptocurrency and equities.'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('contact: invalid submit shows errors, a valid one shows the mock success', (tester) async {
    await pumpApp(tester, const Size(1280, 1400));
    await tester.tap(navItem('Contact'));
    await tester.pump(const Duration(milliseconds: 300));

    await tester.tap(find.text('Submit Proposal Request'));
    await tester.pump();
    expect(find.text('An email is required.'), findsOneWidget);

    await tester.enterText(find.byKey(const ValueKey('contact-name')).last, 'Ana Mora');
    await tester.enterText(find.byKey(const ValueKey('contact-email')).last, 'ana@example.com');
    await tester.enterText(
      find.byKey(const ValueKey('contact-description')).last,
      'A bilingual booking app for a small hotel in Turrialba.',
    );
    await tester.tap(find.text('MVP Development & Prototyping'));
    await tester.pump();
    await tester.ensureVisible(find.text('Submit Proposal Request'));
    await tester.tap(find.text('Submit Proposal Request'));
    await settle(tester, const Duration(seconds: 1));
    expect(find.text('Proposal request received'), findsOneWidget);
    expect(find.textContaining('REFERENCE AX-'), findsOneWidget);
  });

  testWidgets('Ask the Lab: describe a project, answer its question, and a roadmap appears', (tester) async {
    await pumpApp(tester, const Size(390, 844));
    await tester.tap(find.text('Ask the Lab').first);
    await settle(tester, const Duration(milliseconds: 600));
    expect(find.textContaining('lab assistant'), findsOneWidget);

    await tester.tap(find.text('I have an idea for a product'));
    await settle(tester, const Duration(seconds: 6));
    expect(find.textContaining('which kind of help fits best'), findsOneWidget);

    await tester.tap(find.text('A software build'));
    await settle(tester, const Duration(seconds: 12));
    expect(find.text('YOUR PROJECT ROADMAP'), findsOneWidget);
    expect(find.text('Discovery'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
