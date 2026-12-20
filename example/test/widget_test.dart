import 'package:custom_linear_progress_indicator/custom_linear_progress_indicator.dart';
import 'package:example/main.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('buttons update percentage and download labels', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    expect(find.text('50.00%'), findsOneWidget);
    expect(find.text('60 / 120 MB'), findsOneWidget);

    for (final (button, percentage, amount) in [
      ('One third', '33.33%', '40 / 120 MB'),
      ('Complete', '100.00%', '120 / 120 MB'),
      ('Reset', '0.00%', '0 / 120 MB'),
    ]) {
      await tester.tap(find.text(button));
      await tester.pumpAndSettle();
      expect(find.text(percentage), findsOneWidget);
      expect(find.text(amount), findsOneWidget);
    }
  });

  testWidgets('slider and switches control both indicators', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    await tester.drag(find.byType(Slider), const Offset(500, 0));
    await tester.pumpAndSettle();
    expect(find.text('120 / 120 MB'), findsOneWidget);

    for (final title in [
      'Right to left',
      'Two decimal places',
      'Double tap to replay',
    ]) {
      await tester.ensureVisible(find.text(title));
      await tester.tap(find.text(title));
      await tester.pumpAndSettle();
    }
    expect(find.text('100%'), findsOneWidget);
    final bars = tester.widgetList<CustomLinearProgressIndicator>(
      find.byType(CustomLinearProgressIndicator),
    );
    expect(bars, hasLength(2));
    for (final bar in bars) {
      expect(bar.reverse, isTrue);
      expect(bar.enableDoubleTapReset, isFalse);
    }
  });
}
