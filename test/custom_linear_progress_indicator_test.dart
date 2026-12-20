import 'package:custom_linear_progress_indicator/custom_linear_progress_indicator.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Widget host(CustomLinearProgressIndicator indicator) => MaterialApp(
  home: Scaffold(body: Center(child: indicator)),
);

void main() {
  testWidgets('normalizes percentages and clamps out-of-range values', (
    tester,
  ) async {
    for (final (value, label) in [
      (1.5, '50.0%'),
      (-1.0, '0.0%'),
      (4.0, '100.0%'),
    ]) {
      await tester.pumpWidget(
        host(
          CustomLinearProgressIndicator(
            value: value,
            maxValue: 3,
            showPercent: true,
            animationDuration: 0,
          ),
        ),
      );
      expect(find.text(label), findsOneWidget);
    }
  });

  testWidgets('formats percentage with requested precision', (tester) async {
    await tester.pumpWidget(
      host(
        const CustomLinearProgressIndicator(
          value: 1,
          maxValue: 3,
          showPercent: true,
          percentDecimalPlaces: 2,
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('33.33%'), findsOneWidget);
  });

  testWidgets('custom label receives animated units and maximum', (
    tester,
  ) async {
    await tester.pumpWidget(
      host(
        CustomLinearProgressIndicator(
          value: 60,
          maxValue: 80,
          showPercent: true,
          animationDuration: 1000,
          progressAnimationCurve: Curves.linear,
          progressLabelBuilder: (value, max) =>
              '${value.round()} / ${max.round()} MB',
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('30 / 80 MB'), findsOneWidget);
    await tester.pumpAndSettle();
    expect(find.text('60 / 80 MB'), findsOneWidget);
  });

  testWidgets('hidden labels skip the custom builder', (tester) async {
    await tester.pumpWidget(
      host(
        CustomLinearProgressIndicator(
          value: 0.5,
          progressLabelBuilder: (_, _) => throw StateError('Hidden label'),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.byType(Text), findsNothing);
  });

  testWidgets(
    'retargeting continues from visible progress without stale callbacks',
    (tester) async {
      final updates = <double>[];
      Widget bar(double value) => host(
        CustomLinearProgressIndicator(
          value: value,
          maxValue: 100,
          showPercent: true,
          animationDuration: 1000,
          progressAnimationCurve: Curves.linear,
          onProgressChanged: updates.add,
        ),
      );
      await tester.pumpWidget(bar(100));
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.text('40.0%'), findsOneWidget);
      await tester.pumpWidget(bar(20));
      expect(find.text('40.0%'), findsOneWidget);
      updates.clear();
      await tester.pump(const Duration(milliseconds: 500));
      expect(updates, [closeTo(30, 0.001)]);
      await tester.pumpAndSettle();
      expect(find.text('20.0%'), findsOneWidget);
      expect(updates.last, 20);
    },
  );

  testWidgets('double tap replay can be disabled', (tester) async {
    for (final enabled in [true, false]) {
      await tester.pumpWidget(
        host(
          CustomLinearProgressIndicator(
            value: 0.8,
            showPercent: true,
            enableDoubleTapReset: enabled,
            animationDuration: 1000,
            progressAnimationCurve: Curves.linear,
          ),
        ),
      );
      await tester.pumpAndSettle();
      final bar = find.byType(CustomLinearProgressIndicator);
      await tester.tap(bar);
      await tester.pump(const Duration(milliseconds: 100));
      await tester.tap(bar);
      await tester.pump();
      expect(find.text(enabled ? '0.0%' : '80.0%'), findsOneWidget);
      await tester.pumpAndSettle();
      expect(find.text('80.0%'), findsOneWidget);
    }
  });
}
