import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sawari_saathi/theme/app_theme.dart';
import 'package:sawari_saathi/view_model/expenses_bloc.dart';
import 'package:sawari_saathi/view_model/expenses_event.dart';
import 'package:sawari_saathi/view_model/expenses_state.dart';
import 'package:sawari_saathi/widgets/app_inputs.dart';
import 'package:sawari_saathi/widgets/spending_chart.dart';

const List<String> _vehicleFilters = <String>[
  'All vehicles',
  'Toyota Hilux',
  'Yamaha FZ V2',
];
const List<String> _categoryFilters = <String>[
  'All categories',
  'Fuel',
  'Servicing',
  'Repairs',
];

// chart data (Jun - Nov)
const List<String> _months = <String>['Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov'];
const List<int> _values = <int>[4000, 5500, 7000, 9000, 16000, 12450];
const List<Color> _barColors = <Color>[
  lightGreen,
  lightGreen,
  lightGreen,
  lightGreen,
  lightGreen,
  green,
];

class ExpensesTab extends StatelessWidget {
  const ExpensesTab({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ExpensesBloc>(
      create: (_) => ExpensesBloc(),
      child: const _ExpensesView(),
    );
  }
}

class _ExpensesView extends StatelessWidget {
  const _ExpensesView();

  Widget _buildTotalBox(
    String title,
    String value,
    String note,
    Color valueColor,
  ) {
    return Container(
      height: 84,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: Colors.black, width: 1.2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(title, style: const TextStyle(fontSize: 12)),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 15,
              color: valueColor,
            ),
          ),
          const SizedBox(height: 2),
          Text(note, style: const TextStyle(fontSize: 10)),
        ],
      ),
    );
  }

  Widget _buildExpenseItem(Expense expense) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.black26)),
      ),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  expense.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '${expense.vehicle}  •  ${expense.date}',
                  style: const TextStyle(fontSize: 11, color: Colors.black54),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: <Widget>[
              Text(
                expense.amount,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 2),
              Text(expense.category, style: const TextStyle(fontSize: 11)),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final double chartHeight = MediaQuery.sizeOf(context).height * 0.17;

    return BlocBuilder<ExpensesBloc, ExpensesState>(
      builder: (BuildContext context, ExpensesState state) {
        final List<Expense> expenses = state.visibleExpenses;

        return SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const PageHeader(
                smallText: 'EVERY RUPEE ACCOUNTED FOR',
                title: 'Vehicle expenses',
                subtitle:
                    'Understand what it costs to keep your journeys going.',
              ),
              const SizedBox(height: 20),
              Row(
                children: <Widget>[
                  Expanded(
                    child: _buildTotalBox(
                      'Total expenses',
                      'NPR 48,650',
                      'All time both vehicles',
                      Colors.black,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildTotalBox(
                      'This month',
                      'NPR 12,450',
                      '01-16 Nov 2026',
                      green,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Text(
                'Spending over time',
                style: headingStyle.copyWith(fontSize: 15),
              ),
              const SizedBox(height: 2),
              const Text('NPR. Jun-Nov 2026', style: TextStyle(fontSize: 12)),
              const SizedBox(height: 8),
              SpendingChart(
                months: _months,
                values: _values,
                colors: _barColors,
                height: chartHeight,
                topLabel: 'NPR 12,450',
              ),
              const SizedBox(height: 20),
              Text(
                'Expense history',
                style: headingStyle.copyWith(fontSize: 15),
              ),
              const SizedBox(height: 10),
              Row(
                children: <Widget>[
                  Expanded(
                    child: AppDropdown(
                      value: state.vehicle,
                      items: _vehicleFilters,
                      onChanged: (String vehicle) {
                        context.read<ExpensesBloc>().add(
                          ExpensesVehicleChanged(vehicle),
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: AppDropdown(
                      value: state.category,
                      items: _categoryFilters,
                      onChanged: (String category) {
                        context.read<ExpensesBloc>().add(
                          ExpensesCategoryChanged(category),
                        );
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              if (expenses.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(16),
                  child: Center(child: Text('No expenses found')),
                )
              else
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: expenses.length,
                  itemBuilder: (BuildContext context, int index) {
                    return _buildExpenseItem(expenses[index]);
                  },
                ),
            ],
          ),
        );
      },
    );
  }
}
