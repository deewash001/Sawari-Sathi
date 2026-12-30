import 'package:material_ui/material_ui.dart';
import 'package:sawari_saathi/pages/add_vehicle_page.dart';
import 'package:sawari_saathi/theme/app_theme.dart';
import 'package:sawari_saathi/widgets/spending_chart.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  // ---------- Dummy data (same as the Figma design) ----------
  static const List<_Vehicle> _vehicles = <_Vehicle>[
    _Vehicle(
      name: 'Toyota Hilux',
      plate: 'Ba 3 Kha 4567',
      status: 'Service due in 7 days',
      odometer: '55,555 km',
      isBike: false,
      needsService: true,
    ),
    _Vehicle(
      name: 'Yamaha FZ V2',
      plate: 'Ba 3 Pa 911',
      status: 'Up to date',
      odometer: '13,624 km',
      isBike: true,
      needsService: false,
    ),
  ];

  static const List<String> _months = <String>[
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
  ];
  static const List<int> _values = <int>[
    9500,
    7500,
    5000,
    3500,
    6500,
    10500,
    6150,
  ];
  static const List<Color> _barColors = <Color>[
    Color(0xFFC9C23A),
    Color(0xFF7DBA7A),
    Color(0xFF7A4747),
    Color(0xFFEBB1B1),
    Color(0xFFC96464),
    ink,
    Color(0xFF2E8B45),
  ];

  String _greeting() {
    final int hour = DateTime.now().hour;
    if (hour < 12) {
      return 'GOOD MORNING';
    } else if (hour < 17) {
      return 'GOOD AFTERNOON';
    }
    return 'GOOD EVENING';
  }

  Widget _buildVehicleCard(_Vehicle vehicle) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: vehicle.needsService ? pink : Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: vehicle.needsService ? pinkBorder : Colors.black,
          width: 1.2,
        ),
      ),
      child: Stack(
        children: <Widget>[
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  Icon(
                    vehicle.isBike ? Icons.two_wheeler : Icons.directions_car,
                    size: 22,
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      vehicle.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(vehicle.plate, style: const TextStyle(fontSize: 11)),
              const SizedBox(height: 4),
              Text(
                vehicle.status,
                style: const TextStyle(
                  fontSize: 11,
                  color: darkGreen,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text(vehicle.odometer, style: const TextStyle(fontSize: 10)),
            ],
          ),
          const Positioned(
            right: 0,
            bottom: 0,
            child: Text(
              'View Vehicle',
              style: TextStyle(
                fontSize: 10,
                color: green,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatBox(String label, String value, IconData icon) {
    return Container(
      height: 72,
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: Colors.black, width: 1.2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(label, maxLines: 2, style: const TextStyle(fontSize: 9.5)),
          const Spacer(),
          Row(
            children: <Widget>[
              Expanded(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    value,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              Icon(icon, size: 16),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final double chartHeight = MediaQuery.sizeOf(context).height * 0.2;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            '${_greeting()}, DIWASH',
            style: const TextStyle(
              fontFamily: 'Lora',
              color: green,
              fontSize: 13,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'A clear view of every vehicle, expense and next step.',
            style: TextStyle(fontSize: 16),
          ),
          const SizedBox(height: 22),
          Text('Your Vehicles', style: headingStyle.copyWith(fontSize: 16)),
          const SizedBox(height: 10),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.3,
            ),
            itemCount: _vehicles.length,
            itemBuilder: (BuildContext context, int index) {
              return _buildVehicleCard(_vehicles[index]);
            },
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: green,
                side: const BorderSide(color: green),
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (BuildContext context) => const AddVehiclePage(),
                  ),
                );
              },
              icon: const Icon(Icons.add),
              label: const Text('Add a new vehicle'),
            ),
          ),
          const SizedBox(height: 22),
          Text('At a glance', style: headingStyle.copyWith(fontSize: 16)),
          const SizedBox(height: 10),
          Row(
            children: <Widget>[
              Expanded(
                child: _buildStatBox('My Vehicles', '02', Icons.directions_car),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildStatBox(
                  'Total Expenses',
                  'NPR 48,650',
                  Icons.account_balance_wallet,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildStatBox('Maintenance records', '12', Icons.build),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildStatBox('Needs attention', '12', Icons.event_busy),
              ),
            ],
          ),
          const SizedBox(height: 22),
          Text('Your spending', style: headingStyle.copyWith(fontSize: 16)),
          const SizedBox(height: 10),
          SpendingChart(
            months: _months,
            values: _values,
            colors: _barColors,
            height: chartHeight,
          ),
        ],
      ),
    );
  }
}

class _Vehicle {
  const _Vehicle({
    required this.name,
    required this.plate,
    required this.status,
    required this.odometer,
    required this.isBike,
    required this.needsService,
  });

  final String name;
  final String plate;
  final String status;
  final String odometer;
  final bool isBike;
  final bool needsService;
}
