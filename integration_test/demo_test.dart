import 'package:artificialss_flutter_demo/app.dart';
import 'package:artificialss_flutter_demo/core/di/injection.dart';
import 'package:artificialss_flutter_demo/features/shell/presentation/widgets/bottom_nav.dart';
import 'package:artificialss_flutter_demo/features/shell/presentation/widgets/top_nav.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

/// Scripted walkthrough used to record the demo video — no human input:
/// every tab, a product detail, then a full conversation with the lab.
/// Runs on the real clock so animations and streamed tokens play at true speed.
Future<void> _wait(WidgetTester t, double seconds) async {
  for (var i = 0; i < (seconds * 10).round(); i++) {
    await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 100)));
    await t.pump();
  }
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('demo walkthrough', (tester) async {
    configureDependencies();
    await tester.pumpWidget(const ArtificialssDemoApp());
    await _wait(tester, 4); // Home

    Future<void> tap(Finder f, {double after = 0}) async {
      await tester.tap(f);
      await tester.pump();
      if (after > 0) await _wait(tester, after);
    }

    Future<void> goTo(String label, {double hold = 3}) {
      final nav = find.byType(AxBottomNav).evaluate().isNotEmpty ? find.byType(AxBottomNav) : find.byType(AxTopNav);
      return tap(
        find.descendant(of: nav, matching: find.text(label)),
        after: hold,
      );
    }

    await goTo('Portfolio', hold: 2);
    await tap(find.widgetWithText(ChoiceChip, 'Alpha'), after: 2);
    await tap(find.text('CryptoAlly.dev'), after: 3);
    await tap(find.byType(BackButton), after: 1.5);
    await tap(find.widgetWithText(ChoiceChip, 'All'), after: 1);
    await goTo('Software', hold: 2.5);
    await goTo('Legal', hold: 2.5);
    await goTo('Academy', hold: 2.5);
    await goTo('Contact', hold: 1.5);
    await tap(find.text('Submit Proposal Request'), after: 2.5); // validation errors
    await tap(find.byTooltip('Toggle theme'), after: 2); // light theme
    await tap(find.byTooltip('Toggle theme'), after: 1);
    await goTo('Home', hold: 1.5);

    // ---- Ask the Lab, the centrepiece
    await tap(find.byType(FloatingActionButton), after: 2.5);
    await tester.enterText(find.byType(TextField), 'I have an idea for a bilingual booking app');
    await tester.pump();
    await _wait(tester, 1.5);
    await tester.testTextInput.receiveAction(TextInputAction.send);
    await tester.pump();
    await _wait(tester, 9); // the app idea is clear -> roadmap straight away
    await tap(find.text('Write the problem and the first user in one paragraph'), after: 1.5);
    await tap(find.text('Pick the platform: web, native iOS/Android or Compose Multiplatform'), after: 2.5);
    await tap(find.text('Suggest a matching product'), after: 6);
  });
}
