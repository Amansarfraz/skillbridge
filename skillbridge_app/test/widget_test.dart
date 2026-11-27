import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:skillbridge/core/constants/app_colors.dart';
import 'package:skillbridge/widgets/widgets.dart';

Widget _wrap(Widget child) => MaterialApp(home: Scaffold(body: child));

void main() {
  // Tests run offline: don't let google_fonts try to download fonts.
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  test('performance bands match backend rules', () {
    expect(performanceLabel(95), 'Strong');
    expect(performanceLabel(80), 'Strong');
    expect(performanceLabel(79), 'Good');
    expect(performanceLabel(60), 'Good');
    expect(performanceLabel(55), 'Average');
    expect(performanceLabel(49.9), 'Needs Improvement');
    expect(AppColors.forPercentage(85), AppColors.success);
    expect(AppColors.forPercentage(10), AppColors.error);
  });

  testWidgets('StatCard shows a dash when there is no data', (tester) async {
    await tester.pumpWidget(_wrap(
      const StatCard(label: 'Interviews', value: null, icon: Icons.mic),
    ));
    expect(find.text('—'), findsOneWidget);
  });

  testWidgets('AppButton ignores taps while loading', (tester) async {
    var taps = 0;
    await tester.pumpWidget(_wrap(
      AppButton(label: 'Submit', isLoading: true, onPressed: () => taps++),
    ));
    await tester.tap(find.byType(FilledButton));
    expect(taps, 0);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('Password field toggles visibility', (tester) async {
    await tester.pumpWidget(_wrap(const AppTextField(label: 'Password', isPassword: true)));
    expect(find.byIcon(Icons.visibility_outlined), findsOneWidget);
    await tester.tap(find.byIcon(Icons.visibility_outlined));
    await tester.pump();
    expect(find.byIcon(Icons.visibility_off_outlined), findsOneWidget);
  });

  testWidgets('ScoreRing animates to its value', (tester) async {
    await tester.pumpWidget(_wrap(const ScoreRing(percentage: 75)));
    await tester.pumpAndSettle();
    expect(find.text('75%'), findsOneWidget);
  });
}
