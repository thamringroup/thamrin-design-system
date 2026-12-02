import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:thamrin_theme/components.dart';

void main() {
  testWidgets('components.dart entrypoint exports Phase 2 widgets directly', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: ThamrinCard(
            title: 'Direct Entrypoint',
            child: ThamrinBadge(
              label: 'Verified',
              variant: ThamrinBadgeVariant.success,
            ),
          ),
        ),
      ),
    );

    expect(find.text('Direct Entrypoint'), findsOneWidget);
    expect(find.text('Verified'), findsOneWidget);
  });
}
