import 'package:exatech_portal/core/theme/app_theme.dart';
import 'package:exatech_portal/features/fees/domain/entities/fee_models.dart';
import 'package:exatech_portal/features/fees/presentation/widgets/fee_card_view.dart';
import 'package:exatech_portal/features/shell/presentation/widgets/portal_bottom_nav.dart';
import 'package:exatech_portal/features/shell/presentation/widgets/portal_destinations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Widget _host(Widget child, {double textScale = 1}) => MaterialApp(
      theme: AppTheme.light(),
      home: MediaQuery(
        data: MediaQueryData(size: const Size(320, 640), textScaler: TextScaler.linear(textScale)),
        child: Scaffold(body: child),
      ),
    );

void main() {
  testWidgets('overdue fee card offers Pay now', (tester) async {
    var paid = 0;
    await tester.pumpWidget(_host(FeeCardView(
      fee: const FeeCard(state: FeeState.overdue, headline: '₹15,000 overdue', sub: 'Instalment 2 was due 17 Dec', amount: 1500000),
      onPay: () => paid++,
    )));
    expect(find.text('₹15,000 overdue'), findsOneWidget);
    await tester.tap(find.text('Pay now'));
    expect(paid, 1);
  });

  testWidgets('cleared fee card shows a Cleared tag and no pay button', (tester) async {
    await tester.pumpWidget(_host(FeeCardView(
      fee: const FeeCard(state: FeeState.cleared, headline: 'All fees cleared', sub: 'Thank you', amount: 0),
      onPay: () {},
    )));
    expect(find.text('Cleared'), findsOneWidget);
    expect(find.text('Pay now'), findsNothing);
  });

  testWidgets('a loading fee card is a skeleton', (tester) async {
    await tester.pumpWidget(_host(const FeeCardView(fee: null)));
    expect(find.byKey(const Key('fee-card')), findsNothing);
  });

  for (final scale in [1.0, 1.3, 2.0]) {
    testWidgets('seven student tabs fit a 320 dp phone at text scale $scale', (tester) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      var selected = -1;
      await tester.pumpWidget(_host(
        Align(
          alignment: Alignment.bottomCenter,
          child: PortalBottomNav(destinations: studentDestinations, currentIndex: 0, onSelect: (i) => selected = i),
        ),
        textScale: scale,
      ));
      expect(tester.takeException(), isNull, reason: 'no overflow');
      expect(tester.getSize(find.byType(PortalBottomNav)).height, lessThan(120), reason: 'the bar hugs its content');
      for (final d in studentDestinations) {
        final size = tester.getSize(find.ancestor(of: find.text(d.label), matching: find.byType(InkWell)).first);
        expect(size.height, greaterThanOrEqualTo(48));
      }
      await tester.tap(find.text('Tests'));
      expect(selected, 4);
    });
  }
}
