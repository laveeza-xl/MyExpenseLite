import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/transaction_provider.dart';

class SummaryScreen extends StatelessWidget {
  const SummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TransactionProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Summary')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Financial Summary',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),

            Card(
              color: Colors.greenAccent,
              child: ListTile(
                title: const Text(
                  'Total Income',
                  style: TextStyle(color: Colors.white),
                ),
                trailing: Text(
                  'Rs ${provider.totalIncome.toStringAsFixed(2)}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),

            Card(
              color: Colors.redAccent,
              child: ListTile(
                title: const Text(
                  'Total Expense',
                  style: TextStyle(color: Colors.white),
                ),
                trailing: Text(
                  'Rs ${provider.totalExpense.toStringAsFixed(2)}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),

            Card(
              color: Colors.blueAccent,
              child: ListTile(
                title: const Text(
                  'Balance',
                  style: TextStyle(color: Colors.white),
                ),
                trailing: Text(
                  'Rs ${provider.totalBalance.toStringAsFixed(2)}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
