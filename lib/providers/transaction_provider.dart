import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/transaction_model.dart';

class TransactionProvider extends ChangeNotifier {
  List<TransactionModel> _transactions = [];
  List<TransactionModel> _filteredTransactions = [];

  List<TransactionModel> get transactions =>
      _filteredTransactions.isEmpty ? _transactions : _filteredTransactions;

  final Box<TransactionModel> _box = Hive.box<TransactionModel>('transactions');

  TransactionProvider() {
    _transactions = _box.values.toList();
    _filteredTransactions = [];
  }

  void addTransaction(TransactionModel t) {
    _box.add(t);
    _transactions = _box.values.toList();
    notifyListeners();
  }

  void updateTransaction(int index, TransactionModel t) {
    _box.putAt(index, t);
    _transactions = _box.values.toList();
    notifyListeners();
  }

  void deleteTransaction(int index) {
    _box.deleteAt(index);
    _transactions = _box.values.toList();
    notifyListeners();
  }

  // ------------------ Search + Filter ------------------
  void filterTransactions({String? query, String? type, String? category}) {
    _filteredTransactions = _transactions.where((t) {
      final matchesQuery =
          query == null ||
          query.isEmpty ||
          t.title.toLowerCase().contains(query.toLowerCase());
      final matchesType =
          type == null ||
          type.isEmpty ||
          (type == 'Income' ? t.isIncome : !t.isIncome);
      final matchesCategory =
          category == null || category.isEmpty || t.category == category;
      return matchesQuery && matchesType && matchesCategory;
    }).toList();
    notifyListeners();
  }

  void clearFilter() {
    _filteredTransactions = [];
    notifyListeners();
  }

  // ------------------ Summary Getters ------------------
  double get totalIncome => _transactions
      .where((t) => t.isIncome)
      .fold(0.0, (sum, item) => sum + item.amount);

  double get totalExpense => _transactions
      .where((t) => !t.isIncome)
      .fold(0.0, (sum, item) => sum + item.amount);

  double get totalBalance => totalIncome - totalExpense;
}
