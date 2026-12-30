import 'package:flutter/material.dart';

class GarageScreen extends StatefulWidget {
  const GarageScreen({super.key});

  @override
  State<GarageScreen> createState() => _GarageScreenState();
}

class _GarageScreenState extends State<GarageScreen> {
  final List<_GarageBike> _bikes = [
    const _GarageBike(
      make: 'Yamaha',
      model: 'FZ V3',
      year: 2022,
      registration: 'BA 97 PA 1234',
      odometer: 12450,
      lastService: '12 Nov 2026',
      nextService: 'Due in 550 km',
    ),
    const _GarageBike(
      make: 'Honda',
      model: 'CB Hornet 160R',
      year: 2020,
      registration: 'BA 85 PA 5678',
      odometer: 28700,
      lastService: '28 Oct 2026',
      nextService: 'Due in 1,300 km',
    ),
  ];

  Future<void> _addBike() async {
    final bike = await showModalBottomSheet<_GarageBike>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: const _AddBikeSheet(),
      ),
    );
    if (!mounted || bike == null) return;

    setState(() => _bikes.insert(0, bike));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${bike.make} ${bike.model} added.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            height: 54,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            alignment: Alignment.centerLeft,
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(
                bottom: BorderSide(color: Color(0xFFD8DDE4), width: 1),
              ),
            ),
            child: const Text(
              'Garage',
              style: TextStyle(
                fontFamily: 'OpenSansBold',
                fontSize: 21,
                fontWeight: FontWeight.w700,
                color: Color(0xFF111111),
              ),
            ),
          ),
          Expanded(
            child: ScrollConfiguration(
              behavior: const MaterialScrollBehavior().copyWith(
                overscroll: false,
              ),
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'My Bikes',
                              style: TextStyle(
                                fontFamily: 'OpenSansBold',
                                fontSize: 22,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF111111),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${_bikes.length} ${_bikes.length == 1 ? 'bike' : 'bikes'} in your garage',
                              style: const TextStyle(
                                fontSize: 14,
                                color: Color(0xFF667085),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton.icon(
                        onPressed: _addBike,
                        icon: const Icon(Icons.add, size: 19),
                        label: const Text('Add Bike'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF164B7A),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          minimumSize: const Size(0, 42),
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(3),
                          ),
                          textStyle: const TextStyle(
                            fontFamily: 'OpenSansBold',
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  for (final bike in _bikes) ...[
                    _BikeCard(bike: bike),
                    const SizedBox(height: 14),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GarageBike {
  final String make;
  final String model;
  final int year;
  final String registration;
  final int odometer;
  final String lastService;
  final String nextService;

  const _GarageBike({
    required this.make,
    required this.model,
    required this.year,
    required this.registration,
    required this.odometer,
    required this.lastService,
    required this.nextService,
  });
}

class _BikeCard extends StatelessWidget {
  final _GarageBike bike;

  const _BikeCard({required this.bike});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFAEB5BE)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                width: 52,
                height: 52,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: Color(0xFFEAF1F7),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.two_wheeler,
                  size: 28,
                  color: Color(0xFF164B7A),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${bike.make} ${bike.model}',
                      style: const TextStyle(
                        fontFamily: 'OpenSansBold',
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF111111),
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '${bike.year}  •  ${bike.registration}',
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF667085),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Divider(height: 24, color: Color(0xFFE1E4E8)),
          Row(
            children: [
              Expanded(
                child: _BikeInfo(
                  label: 'Odometer',
                  value: '${_formatNumber(bike.odometer)} km',
                ),
              ),
              Expanded(
                child: _BikeInfo(
                  label: 'Last service',
                  value: bike.lastService,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 10),
            decoration: const BoxDecoration(color: Color(0xFFF2F6FA)),
            child: Row(
              children: [
                const Icon(
                  Icons.build_outlined,
                  size: 18,
                  color: Color(0xFF164B7A),
                ),
                const SizedBox(width: 8),
                const Text(
                  'Next service',
                  style: TextStyle(fontSize: 13, color: Color(0xFF667085)),
                ),
                const Spacer(),
                Text(
                  bike.nextService,
                  style: const TextStyle(
                    fontFamily: 'OpenSansBold',
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF164B7A),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static String _formatNumber(int value) {
    final digits = value.toString();
    final formatted = StringBuffer();
    for (var index = 0; index < digits.length; index++) {
      if (index > 0 && (digits.length - index) % 3 == 0) {
        formatted.write(',');
      }
      formatted.write(digits[index]);
    }
    return formatted.toString();
  }
}

class _BikeInfo extends StatelessWidget {
  final String label;
  final String value;

  const _BikeInfo({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: Color(0xFF667085)),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontFamily: 'OpenSansBold',
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: Color(0xFF111111),
          ),
        ),
      ],
    );
  }
}

class _AddBikeSheet extends StatefulWidget {
  const _AddBikeSheet();

  @override
  State<_AddBikeSheet> createState() => _AddBikeSheetState();
}

class _AddBikeSheetState extends State<_AddBikeSheet> {
  final _formKey = GlobalKey<FormState>();
  final _makeController = TextEditingController();
  final _modelController = TextEditingController();
  final _yearController = TextEditingController();
  final _registrationController = TextEditingController();
  final _odometerController = TextEditingController();

  @override
  void dispose() {
    _makeController.dispose();
    _modelController.dispose();
    _yearController.dispose();
    _registrationController.dispose();
    _odometerController.dispose();
    super.dispose();
  }

  void _saveBike() {
    if (!_formKey.currentState!.validate()) return;

    Navigator.of(context).pop(
      _GarageBike(
        make: _makeController.text.trim(),
        model: _modelController.text.trim(),
        year: int.parse(_yearController.text.trim()),
        registration: _registrationController.text.trim().toUpperCase(),
        odometer: int.parse(_odometerController.text.trim()),
        lastService: 'Not recorded',
        nextService: 'Not scheduled',
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.9,
      ),
      decoration: const BoxDecoration(
        color: Color(0xFFF7F8FA),
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 18, 12, 14),
              child: Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Add a bike',
                      style: TextStyle(
                        fontFamily: 'OpenSansBold',
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF111111),
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Close',
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
            ),
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildField(
                        controller: _makeController,
                        label: 'Make',
                        hint: 'e.g. Yamaha',
                      ),
                      _buildField(
                        controller: _modelController,
                        label: 'Model',
                        hint: 'e.g. FZ V3',
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: _buildField(
                              controller: _yearController,
                              label: 'Year',
                              hint: 'e.g. 2022',
                              numeric: true,
                              validator: _validateYear,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _buildField(
                              controller: _odometerController,
                              label: 'Odometer (km)',
                              hint: 'e.g. 12450',
                              numeric: true,
                              validator: _validateOdometer,
                            ),
                          ),
                        ],
                      ),
                      _buildField(
                        controller: _registrationController,
                        label: 'Registration number',
                        hint: 'e.g. BA 97 PA 1234',
                      ),
                      const SizedBox(height: 4),
                      SizedBox(
                        height: 48,
                        child: ElevatedButton(
                          onPressed: _saveBike,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF164B7A),
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(3),
                            ),
                          ),
                          child: const Text(
                            'Save Bike',
                            style: TextStyle(
                              fontFamily: 'OpenSansBold',
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildField({
    required TextEditingController controller,
    required String label,
    required String hint,
    bool numeric = false,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        keyboardType: numeric ? TextInputType.number : TextInputType.text,
        textCapitalization: TextCapitalization.words,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 12,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(3),
            borderSide: const BorderSide(color: Color(0xFFAEB5BE)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(3),
            borderSide: const BorderSide(color: Color(0xFF164B7A), width: 1.5),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(3),
            borderSide: const BorderSide(color: Color(0xFFC62828)),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(3),
            borderSide: const BorderSide(color: Color(0xFFC62828), width: 1.5),
          ),
        ),
        validator:
            validator ??
            (value) => value == null || value.trim().isEmpty
                ? 'Enter ${label.toLowerCase()}'
                : null,
      ),
    );
  }

  String? _validateYear(String? value) {
    final year = int.tryParse(value?.trim() ?? '');
    if (year == null || year < 1950 || year > DateTime.now().year + 1) {
      return 'Enter a valid year';
    }
    return null;
  }

  String? _validateOdometer(String? value) {
    final odometer = int.tryParse(value?.trim() ?? '');
    if (odometer == null || odometer < 0) {
      return 'Enter valid kilometers';
    }
    return null;
  }
}
