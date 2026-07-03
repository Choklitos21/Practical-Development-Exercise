import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_janner/app.dart';

void main() {
  testWidgets('Expenses page loads with empty state', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: SplitExpensesApp(),
      ),
    );

    expect(find.text('Split Expenses'), findsOneWidget);
  });
}
