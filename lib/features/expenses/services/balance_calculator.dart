import '../../../../core/constants/people.dart';
import '../models/expense.dart';

class BalanceCalculator {
  static Map<String, double> calculate(List<Expense> expenses) {
    final balances = {
      for (final person in people) person: 0.0,
    };

    for (final expense in expenses) {
      balances[expense.paidBy] =
          (balances[expense.paidBy] ?? 0) + expense.amount;
    }

    final total = expenses.fold<double>(
      0,
          (sum, expense) => sum + expense.amount,
    );

    final average = total / people.length;

    return balances.map(
          (person, amountPaid) => MapEntry(
        person,
        amountPaid - average,
      ),
    );
  }
}