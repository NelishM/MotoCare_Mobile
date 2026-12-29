import 'package:flutter/material.dart';
import 'package:moto_care/models/service_booking.dart';

class BookingFormSheet extends StatefulWidget {
  final String workshopName;
  final String workshopLocation;

  const BookingFormSheet({
    super.key,
    required this.workshopName,
    required this.workshopLocation,
  });

  @override
  State<BookingFormSheet> createState() => _BookingFormSheetState();
}

class _BookingFormSheetState extends State<BookingFormSheet> {
  static const _services = [
    'General service',
    'Oil change',
    'Repair / diagnostics',
  ];
  static const _timeSlots = [
    '09:00 AM',
    '11:00 AM',
    '01:00 PM',
    '03:00 PM',
    '05:00 PM',
  ];

  final _formKey = GlobalKey<FormState>();
  final _motorcycleController = TextEditingController(text: 'Yamaha FZ V3');
  String _selectedService = _services.first;
  String? _selectedTime;
  DateTime _selectedDate = DateUtils.dateOnly(
    DateTime.now().add(const Duration(days: 1)),
  );

  @override
  void dispose() {
    _motorcycleController.dispose();
    super.dispose();
  }

  Future<void> _selectDate() async {
    final today = DateUtils.dateOnly(DateTime.now());
    final date = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: today,
      lastDate: DateTime(today.year + 1, today.month, today.day),
    );
    if (date != null) {
      setState(() => _selectedDate = date);
    }
  }

  void _confirmBooking() {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Choose an appointment time.')),
      );
      return;
    }

    final timeParts = _selectedTime!.split(' ');
    final hourAndMinute = timeParts[0].split(':');
    var hour = int.parse(hourAndMinute[0]);
    final minute = int.parse(hourAndMinute[1]);

    if (timeParts[1] == 'PM' && hour != 12) {
      hour += 12;
    }
    if (timeParts[1] == 'AM' && hour == 12) {
      hour = 0;
    }

    Navigator.of(context).pop(
      ServiceBooking(
        id: DateTime.now().millisecondsSinceEpoch,
        workshopName: widget.workshopName,
        workshopLocation: widget.workshopLocation,
        motorcycle: _motorcycleController.text.trim(),
        service: _selectedService,
        scheduledAt: DateTime(
          _selectedDate.year,
          _selectedDate.month,
          _selectedDate.day,
          hour,
          minute,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final sheetHeight = MediaQuery.sizeOf(context).height * 0.9;
    final serviceItems = <DropdownMenuItem<String>>[];
    for (final service in _services) {
      serviceItems.add(
        DropdownMenuItem<String>(value: service, child: Text(service)),
      );
    }

    final timeChips = <Widget>[];
    for (final time in _timeSlots) {
      timeChips.add(_buildTimeChip(time));
    }

    return Container(
      height: sheetHeight,
      decoration: const BoxDecoration(
        color: Color(0xFFF7F8FA),
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 18, 12, 14),
              child: Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Book a service',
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
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _BookingSection(
                        title: 'Workshop',
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.workshopName,
                              style: const TextStyle(
                                fontFamily: 'OpenSansBold',
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              widget.workshopLocation,
                              style: const TextStyle(
                                color: Color(0xFF667085),
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      _BookingSection(
                        title: 'Motorcycle',
                        child: TextFormField(
                          controller: _motorcycleController,
                          textCapitalization: TextCapitalization.words,
                          decoration: _inputDecoration('e.g. Yamaha FZ V3'),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Enter your motorcycle';
                            }
                            return null;
                          },
                        ),
                      ),
                      const SizedBox(height: 12),
                      _BookingSection(
                        title: 'Service',
                        child: DropdownButtonFormField<String>(
                          value: _selectedService,
                          decoration: _inputDecoration('Select a service'),
                          items: serviceItems,
                          onChanged: (service) {
                            if (service != null) {
                              setState(() => _selectedService = service);
                            }
                          },
                        ),
                      ),
                      const SizedBox(height: 12),
                      _BookingSection(
                        title: 'Date',
                        child: OutlinedButton.icon(
                          onPressed: _selectDate,
                          icon: const Icon(Icons.calendar_today_outlined),
                          label: Text(_formatDate(_selectedDate)),
                          style: OutlinedButton.styleFrom(
                            alignment: Alignment.centerLeft,
                            foregroundColor: const Color(0xFF111111),
                            minimumSize: const Size.fromHeight(48),
                            side: const BorderSide(color: Color(0xFFAEB5BE)),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(3),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      _BookingSection(
                        title: 'Available times',
                        child: Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: timeChips,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              child: SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: _confirmBooking,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF164B7A),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                  child: const Text(
                    'Confirm Booking',
                    style: TextStyle(
                      fontFamily: 'OpenSansBold',
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeChip(String time) {
    final selected = time == _selectedTime;
    return ChoiceChip(
      label: Text(time),
      selected: selected,
      onSelected: (isSelected) {
        if (isSelected) {
          setState(() {
            _selectedTime = time;
          });
        }
      },
      selectedColor: const Color(0xFF164B7A),
      labelStyle: TextStyle(
        color: selected ? Colors.white : const Color(0xFF111111),
      ),
      side: BorderSide(
        color: selected ? const Color(0xFF164B7A) : const Color(0xFFAEB5BE),
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
    );
  }

  static InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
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
    );
  }

  static String _formatDate(DateTime date) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }
}

class _BookingSection extends StatelessWidget {
  final String title;
  final Widget child;

  const _BookingSection({required this.title, required this.child});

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
          Text(
            title,
            style: const TextStyle(
              fontFamily: 'OpenSansBold',
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: Color(0xFF111111),
            ),
          ),
          const SizedBox(height: 10),
          child,
        ],
      ),
    );
  }
}
