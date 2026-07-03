import 'package:flutter/material.dart';

import 'core/router/app_router.dart';

class SplitExpensesApp extends StatelessWidget {
  const SplitExpensesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Split Expenses',
      debugShowCheckedModeBanner: false,
      routerConfig: appRouter,
    );
  }
}