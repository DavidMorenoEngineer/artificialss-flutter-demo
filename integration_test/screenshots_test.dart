import 'package:artificialss_flutter_demo/app.dart';
import 'package:artificialss_flutter_demo/core/di/injection.dart';
import 'package:artificialss_flutter_demo/features/shell/presentation/widgets/bottom_nav.dart';
import 'package:artificialss_flutter_demo/features/shell/presentation/widgets/top_nav.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

/// Walks every screen and its interactive states, holding each one still and
/// printing `SHOT <name> <epoch-ms>` so a host script can take a native
/// screenshot at exactly that moment (see tool/capture_screenshots.sh).
Future<void> _wait(WidgetTester t, double seconds) async {
  for (var i = 0; i < (seconds * 10).round(); i++) {
    await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 100)));
    await t.pump();
  }
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('screenshot walkthrough', (tester) async {
    configureDependencies();
    await tester.pumpWidget(const ArtificialssDemoApp());
    // ignore: avoid_print
    print('SHOT start ${DateTime.now().millisecondsSinceEpoch}');

    /// Holds the current state still, then logs the moment to capture.
    Future<void> shot(String name, {double settle = 2.5}) async {
      await _wait(tester, settle);
      // ignore: avoid_print
      print('SHOT $name ${DateTime.now().millisecondsSinceEpoch}');
      await _wait(tester, 1.6); // time for the host to screenshot
    }

    Future<void> tap(Finder f, {double after = 0}) async {
      await tester.tap(f);
      await tester.pump();
      if (after > 0) await _wait(tester, after);
    }

    Future<void> goTo(String label) {
      final nav = find.byType(AxBottomNav).evaluate().isNotEmpty ? find.byType(AxBottomNav) : find.byType(AxTopNav);
      return tap(find.descendant(of: nav, matching: find.text(label)));
    }

    Future<void> scroll(String visibleText, double dy) async {
      await tester.drag(find.text(visibleText).first, Offset(0, -dy));
      await tester.pump();
    }

    await shot('home', settle: 3);
    await scroll('Artificialss', 900);
    await shot('home-labs');
    await tap(find.byTooltip('Toggle theme'));
    await shot('home-light', settle: 1.5);
    await tap(find.byTooltip('Toggle theme'));

    await goTo('Portfolio');
    await scroll('The applications we build, and the reasons we build them.', 700);
    await shot('portfolio');
    await tap(find.widgetWithText(ChoiceChip, 'Alpha'));
    await shot('portfolio-alpha', settle: 1.5);
    await tap(find.text('CryptoAlly.dev'));
    await shot('portfolio-detail', settle: 2);
    await tap(find.byType(BackButton));
    await tap(find.widgetWithText(ChoiceChip, 'All'));

    await goTo('Software');
    await shot('software');

    await goTo('Legal');
    await shot('legal');

    await goTo('Academy');
    await shot('academy');

    await goTo('Contact');
    await shot('contact');
    await tester.ensureVisible(find.text('Submit Proposal Request'));
    await tap(find.text('Submit Proposal Request'));
    await shot('contact-errors', settle: 1.5);

    // ---- Ask the Lab
    await tap(find.byType(FloatingActionButton));
    await shot('lab-welcome', settle: 2.5);
    await tester.enterText(find.byType(TextField), 'I have an idea for a product');
    await tester.pump();
    await shot('lab-typing', settle: 1);
    await tester.testTextInput.receiveAction(TextInputAction.send);
    await tester.pump();
    await shot('lab-question', settle: 7);
    await tap(find.text('A software build'));
    await shot('lab-roadmap', settle: 11);
    await tap(find.text('Write the problem and the first user in one paragraph'));
    await _wait(tester, 0.5);
    await tap(find.text('Pick the platform: web, native iOS/Android or Compose Multiplatform'));
    await shot('lab-steps-ticked', settle: 1.5);
    await tap(find.text('Suggest a matching product'));
    await shot('lab-product', settle: 6);
    // ignore: avoid_print
    print('SHOT end ${DateTime.now().millisecondsSinceEpoch}');
  });
}
