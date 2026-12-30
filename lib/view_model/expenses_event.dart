abstract class ExpensesEvent {
  const ExpensesEvent();
}

class ExpensesVehicleChanged extends ExpensesEvent {
  const ExpensesVehicleChanged(this.vehicle);

  final String vehicle;
}

class ExpensesCategoryChanged extends ExpensesEvent {
  const ExpensesCategoryChanged(this.category);

  final String category;
}
