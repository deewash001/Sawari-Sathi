import 'package:material_ui/material_ui.dart';
import 'package:sawari_saathi/theme/app_theme.dart';
import 'package:sawari_saathi/widgets/app_inputs.dart';

class AddVehiclePage extends StatefulWidget {
  const AddVehiclePage({super.key});

  @override
  State<AddVehiclePage> createState() => _AddVehiclePageState();
}

class _AddVehiclePageState extends State<AddVehiclePage> {
  static const List<String> _vehicleTypes = <String>[
    'Car',
    'Motorcycle',
    'Scooter',
  ];
  static const List<String> _brands = <String>[
    'Toyota',
    'Honda',
    'Yamaha',
    'Suzuki',
    'Bajaj',
    'TVS',
    'Hyundai',
  ];
  static const List<String> _years = <String>[
    '2026',
    '2025',
    '2024',
    '2023',
    '2022',
    '2021',
    '2020',
    '2019',
    '2018',
    '2017',
    '2016',
    '2015',
  ];
  static const List<String> _fuelTypes = <String>[
    'Petrol',
    'Diesel',
    'Electric',
  ];

  final TextEditingController _regController = TextEditingController();
  final TextEditingController _modelController = TextEditingController();
  final TextEditingController _odometerController = TextEditingController();

  String? _vehicleType;
  String? _brand;
  String? _fuelType;
  String _modelYear = '2026';

  @override
  void dispose() {
    _regController.dispose();
    _modelController.dispose();
    _odometerController.dispose();
    super.dispose();
  }

  void _showMessage(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  void _save() {
    final String odometer = _odometerController.text.trim();

    if (_regController.text.trim().isEmpty) {
      _showMessage('Please enter the registration number');
    } else if (_vehicleType == null) {
      _showMessage('Please select the vehicle type');
    } else if (_brand == null) {
      _showMessage('Please select the brand');
    } else if (_modelController.text.trim().isEmpty) {
      _showMessage('Please enter the model');
    } else if (odometer.isNotEmpty && !RegExp(r'^[0-9]+$').hasMatch(odometer)) {
      _showMessage('Odometer must be a number');
    } else {
      // Sprint 2: nothing is saved yet (backend comes later)
      _showMessage('Vehicle saved!');
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              TextButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back),
                label: const Text('Back'),
              ),
              const SizedBox(height: 8),
              Text(
                'Add a new vehicle',
                style: headingStyle.copyWith(fontSize: 26),
              ),
              const SizedBox(height: 6),
              const Text(
                'Your next journey starts here.',
                style: TextStyle(fontSize: 14),
              ),
              const AppLabel('Registration number*'),
              AppTextField(
                controller: _regController,
                hint: 'Enter e.g. BA 55 KA 1234',
              ),
              const AppLabel('Vehicle type*'),
              AppDropdown(
                value: _vehicleType,
                hint: 'Select vehicle type',
                items: _vehicleTypes,
                onChanged: (String value) {
                  setState(() => _vehicleType = value);
                },
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        const AppLabel('Brand*'),
                        AppDropdown(
                          value: _brand,
                          hint: 'Select brand',
                          items: _brands,
                          onChanged: (String value) {
                            setState(() => _brand = value);
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        const AppLabel('Model*'),
                        AppTextField(
                          controller: _modelController,
                          hint: 'Enter Model',
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const AppLabel('Model year'),
              AppDropdown(
                value: _modelYear,
                items: _years,
                onChanged: (String value) {
                  setState(() => _modelYear = value);
                },
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        const AppLabel('Fuel type'),
                        AppDropdown(
                          value: _fuelType,
                          hint: 'Select fuel',
                          items: _fuelTypes,
                          onChanged: (String value) {
                            setState(() => _fuelType = value);
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        const AppLabel('Odometer (km)'),
                        AppTextField(
                          controller: _odometerController,
                          hint: 'Enter reading',
                          keyboardType: TextInputType.number,
                          maxLength: 7,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const Text(
                'You can add documents and add service records after saving your vehicle.',
                style: TextStyle(fontSize: 12),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _save,
                child: const Text('+ Save vehicle'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
