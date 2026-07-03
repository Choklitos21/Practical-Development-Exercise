import 'package:go_router/go_router.dart';

import '../../features/expenses/screens/expenses_page.dart';
import '../../features/expenses/screens/add_expense_page.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const ExpensesPage(),
    ),
    GoRoute(
      path: '/add',
      builder: (context, state) => const AddExpensePage(),
    ),
  ],
);