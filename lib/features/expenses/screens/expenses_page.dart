import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/expense_provider.dart';
import '../services/balance_calculator.dart';
import '../widgets/balance_card.dart';
import '../widgets/empty_state.dart';
import '../widgets/expense_tile.dart';

class ExpensesPage extends ConsumerWidget {
  const ExpensesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final expenses = ref.watch(expenseProvider);

    final balances = BalanceCalculator.calculate(expenses);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Split Expenses'),
      ),
      body: Column(
        children: [
          Expanded(
            flex: 2,
            child: ListView(
              children: balances.entries.map((entry) {
                return BalanceCard(
                  person: entry.key,
                  balance: entry.value,
                );
              }).toList(),
            ),
          ),
          Expanded(
            flex: 3,
            child: expenses.isEmpty
                ? const EmptyState()
                : ListView.builder(
              itemCount: expenses.length,
              itemBuilder: (context, index) {
                return ExpenseTile(
                  expense: expenses[index],
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.push('/add');
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}