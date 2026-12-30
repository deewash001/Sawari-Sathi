class Expense {
  const Expense({
    required this.title,
    required this.vehicle,
    required this.date,
    required this.category,
    required this.amount,
  });

  final String title;
  final String vehicle;
  final String date;
  final String category;
  final String amount;
}

class ExpensesState {
  const ExpensesState({
    required this.expenses,
    this.vehicle = 'All vehicles',
    this.category = 'All categories',
  });

  final List<Expense> expenses;
  final String vehicle;
  final String category;

  List<Expense> get visibleExpenses {
    return expenses.where((Expense expense) {
      final bool vehicleOk =
          vehicle == 'All vehicles' || expense.vehicle == vehicle;
      final bool categoryOk =
          category == 'All categories' || expense.category == category;
      return vehicleOk && categoryOk;
    }).toList();
  }

  ExpensesState copyWith({String? vehicle, String? category}) {
    return ExpensesState(
      expenses: expenses,
      vehicle: vehicle ?? this.vehicle,
      category: category ?? this.category,
    );
  }
}
