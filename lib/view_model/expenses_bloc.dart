import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sawari_saathi/view_model/expenses_event.dart';
import 'package:sawari_saathi/view_model/expenses_state.dart';

const List<Expense> _initialExpenses = <Expense>[
  Expense(
    title: 'Fuel refill',
    vehicle: 'Yamaha FZ V2',
    date: '12 Nov 2026',
    category: 'Fuel',
    amount: 'NPR 2,750',
  ),
  Expense(
    title: 'Engine oil & filter',
    vehicle: 'Toyota Hilux',
    date: '02 Nov 2026',
    category: 'Servicing',
    amount: 'NPR 6,500',
  ),
  Expense(
    title: 'Tyre replacement',
    vehicle: 'Toyota Hilux',
    date: '14 Oct 2026',
    category: 'Repairs',
    amount: 'NPR 12,500',
  ),
  Expense(
    title: 'Fuel refill',
    vehicle: 'Toyota Hilux',
    date: '28 Oct 2026',
    category: 'Fuel',
    amount: 'NPR 5,200',
  ),
  Expense(
    title: 'Brake pad change',
    vehicle: 'Yamaha FZ V2',
    date: '05 Oct 2026',
    category: 'Repairs',
    amount: 'NPR 3,200',
  ),
];

class ExpensesBloc extends Bloc<ExpensesEvent, ExpensesState> {
  ExpensesBloc() : super(const ExpensesState(expenses: _initialExpenses)) {
    on<ExpensesVehicleChanged>(_onVehicleChanged);
    on<ExpensesCategoryChanged>(_onCategoryChanged);
  }

  void _onVehicleChanged(
    ExpensesVehicleChanged event,
    Emitter<ExpensesState> emit,
  ) {
    emit(state.copyWith(vehicle: event.vehicle));
  }

  void _onCategoryChanged(
    ExpensesCategoryChanged event,
    Emitter<ExpensesState> emit,
  ) {
    emit(state.copyWith(category: event.category));
  }
}
