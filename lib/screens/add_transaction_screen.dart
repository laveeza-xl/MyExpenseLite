import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/transaction_provider.dart';
import '../models/transaction_model.dart';

class AddTransactionScreen extends StatefulWidget {
  final TransactionModel? transaction; // null = Add, not null = Edit

  const AddTransactionScreen({super.key, this.transaction});

  @override
  State<AddTransactionScreen> createState() => _AddTransactionScreenState();
}

class _AddTransactionScreenState extends State<AddTransactionScreen> {
  final _formKey = GlobalKey<FormState>();
  late String _title;
  late double _amount;
  late bool _isIncome;
  String? _category;
  DateTime? _selectedDate;
  String? _notes;

  final List<String> _categories = [
    'Food',
    'Travel',
    'Bills',
    'Shopping',
    'Other',
  ];

  @override
  void initState() {
    super.initState();
    if (widget.transaction != null) {
      _title = widget.transaction!.title;
      _amount = widget.transaction!.amount;
      _isIncome = widget.transaction!.isIncome;
      _category = widget.transaction!.category;
      _selectedDate = widget.transaction!.date;
      _notes = widget.transaction!.notes;
    } else {
      _title = '';
      _amount = 0;
      _isIncome = true;
      _category = _categories.first;
      _selectedDate = DateTime.now();
      _notes = '';
    }
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? now,
      firstDate: DateTime(2000),
      lastDate: now,
    );
    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.transaction != null;
    final provider = Provider.of<TransactionProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Edit Transaction' : 'Add Transaction'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                initialValue: _title,
                decoration: const InputDecoration(labelText: 'Title'),
                validator: (v) => v!.isEmpty ? 'Enter title' : null,
                onSaved: (v) => _title = v!,
              ),
              TextFormField(
                initialValue: _amount == 0 ? '' : _amount.toString(),
                decoration: const InputDecoration(labelText: 'Amount'),
                keyboardType: TextInputType.number,
                validator: (v) {
                  if (v == null || v.isEmpty) return 'Enter amount';
                  if (double.tryParse(v) == null || double.parse(v) <= 0) {
                    return 'Enter a valid amount > 0';
                  }
                  return null;
                },
                onSaved: (v) => _amount = double.parse(v!),
              ),
              SwitchListTile(
                title: const Text('Is Income?'),
                value: _isIncome,
                onChanged: (val) => setState(() => _isIncome = val),
              ),
              DropdownButtonFormField<String>(
                value: _category,
                items: _categories
                    .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                    .toList(),
                decoration: const InputDecoration(labelText: 'Category'),
                onChanged: (val) => setState(() => _category = val),
                validator: (v) =>
                    v == null || v.isEmpty ? 'Select category' : null,
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Date'),
                subtitle: Text(
                  _selectedDate != null
                      ? '${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}'
                      : 'Select date',
                ),
                trailing: const Icon(Icons.calendar_today),
                onTap: _pickDate,
              ),
              TextFormField(
                initialValue: _notes,
                decoration: const InputDecoration(
                  labelText: 'Notes (optional)',
                ),
                onSaved: (v) => _notes = v,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate() &&
                      _selectedDate != null) {
                    _formKey.currentState!.save();

                    if (isEdit) {
                      final index = provider.transactions.indexOf(
                        widget.transaction!,
                      );
                      provider.updateTransaction(
                        index,
                        TransactionModel(
                          title: _title,
                          amount: _amount,
                          isIncome: _isIncome,
                          category: _category!,
                          date: _selectedDate!,
                          notes: _notes,
                        ),
                      );
                    } else {
                      provider.addTransaction(
                        TransactionModel(
                          title: _title,
                          amount: _amount,
                          isIncome: _isIncome,
                          category: _category!,
                          date: _selectedDate!,
                          notes: _notes,
                        ),
                      );
                    }

                    Navigator.pop(context);
                  }
                },
                child: Text(isEdit ? 'Update Transaction' : 'Add Transaction'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
