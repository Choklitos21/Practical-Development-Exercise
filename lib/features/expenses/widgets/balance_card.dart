import 'package:flutter/material.dart';

class BalanceCard extends StatelessWidget {
  final String person;
  final double balance;

  const BalanceCard({
    super.key,
    required this.person,
    required this.balance,
  });

  @override
  Widget build(BuildContext context) {
    final isPositive = balance >= 0;

    return Card(
      child: ListTile(
        leading: CircleAvatar(
          child: Text(person[0]),
        ),
        title: Text(person),
        subtitle: Text(
          isPositive
              ? 'Debe recibir'
              : 'Debe pagar',
        ),
        trailing: Text(
          balance.toStringAsFixed(2),
          style: TextStyle(
            color: isPositive
                ? Colors.green
                : Colors.red,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}