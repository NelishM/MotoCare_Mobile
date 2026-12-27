import 'package:flutter/material.dart';

class WorkshopsScreen extends StatefulWidget {
  const WorkshopsScreen({super.key});

  @override
  State<WorkshopsScreen> createState() => _WorkshopsScreenState();
}

class _WorkshopsScreenState extends State<WorkshopsScreen> {
  static const List<String> _locations = [
    'All',
    'Kathmandu',
    'Lalitpur',
    'Bhaktapur',
    'Kirtipur',
  ];

  static const List<_Workshop> _workshops = [
    _Workshop(
      name: 'Jay Auto Workshop',
      location: 'Baneswor',
      city: 'Kathmandu',
      phone: '+977 9851023456',
    ),
    _Workshop(
      name: 'Suraj Bike Care',
      location: 'Kirtipur',
      city: 'Kirtipur',
      phone: '+977 9841876543',
    ),
    _Workshop(
      name: 'Alex Motorcycle Service',
      location: 'Lalitpur',
      city: 'Lalitpur',
      phone: '+977 9813215678',
    ),
  ];

  final TextEditingController _searchController = TextEditingController();
  String _selectedLocation = 'All';
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<_Workshop> get _filteredWorkshops {
    final query = _searchQuery.trim().toLowerCase();
    return _workshops.where((workshop) {
      final matchesLocation =
          _selectedLocation == 'All' || workshop.city == _selectedLocation;
      final matchesSearch =
          query.isEmpty ||
          workshop.name.toLowerCase().contains(query) ||
          workshop.location.toLowerCase().contains(query) ||
          workshop.city.toLowerCase().contains(query);
      return matchesLocation && matchesSearch;
    }).toList();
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
              'Find Workshops',
              style: TextStyle(
                fontFamily: 'OpenSansBold',
                fontSize: 21,
                fontWeight: FontWeight.w700,
                color: Color(0xFF6D7580),
              ),
            ),
          ),
          Expanded(
            child: ScrollConfiguration(
              behavior: const MaterialScrollBehavior().copyWith(
                overscroll: false,
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text(
                      'Find Workshops',
                      style: TextStyle(
                        fontFamily: 'OpenSansBold',
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF111111),
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Divider(
                      height: 1,
                      thickness: 1,
                      color: Color(0xFFCBD2D9),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 44,
                      child: TextField(
                        controller: _searchController,
                        onChanged: (value) =>
                            setState(() => _searchQuery = value),
                        style: const TextStyle(
                          fontSize: 16,
                          color: Color(0xFF111111),
                        ),
                        decoration: InputDecoration(
                          hintText: 'Search workshop or area...',
                          hintStyle: const TextStyle(
                            fontSize: 16,
                            color: Color(0xFF8A9199),
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 10,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(2),
                            borderSide: const BorderSide(
                              color: Color(0xFFAEB5BE),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(2),
                            borderSide: const BorderSide(
                              color: Color(0xFF164B7A),
                              width: 1.5,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: _locations.map((location) {
                          final selected = location == _selectedLocation;
                          return Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: SizedBox(
                              height: 40,
                              child: OutlinedButton(
                                onPressed: () => setState(
                                  () => _selectedLocation = location,
                                ),
                                style: OutlinedButton.styleFrom(
                                  backgroundColor: selected
                                      ? const Color(0xFF164B7A)
                                      : Colors.white,
                                  foregroundColor: selected
                                      ? Colors.white
                                      : const Color(0xFF111111),
                                  side: BorderSide(
                                    color: selected
                                        ? const Color(0xFF164B7A)
                                        : const Color(0xFFAEB5BE),
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(3),
                                  ),
                                ),
                                child: Text(
                                  location,
                                  style: const TextStyle(fontSize: 14),
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Divider(
                      height: 1,
                      thickness: 1,
                      color: Color(0xFFCBD2D9),
                    ),
                    const SizedBox(height: 12),
                    ..._filteredWorkshops.map(
                      (workshop) => Padding(
                        padding: const EdgeInsets.only(bottom: 14),
                        child: _WorkshopCard(
                          workshop: workshop,
                          onViewDetails: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  '${workshop.name} - ${workshop.location}',
                                ),
                              ),
                            );
                          },
                          onBook: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Booking request started for ${workshop.name}',
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    if (_filteredWorkshops.isEmpty)
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 32),
                        child: Text(
                          'No workshops found.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16,
                            color: Color(0xFF667085),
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
    );
  }
}

class _Workshop {
  final String name;
  final String location;
  final String city;
  final String phone;

  const _Workshop({
    required this.name,
    required this.location,
    required this.city,
    required this.phone,
  });
}

class _WorkshopCard extends StatelessWidget {
  final _Workshop workshop;
  final VoidCallback onViewDetails;
  final VoidCallback onBook;

  const _WorkshopCard({
    required this.workshop,
    required this.onViewDetails,
    required this.onBook,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFAEB5BE)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                '${workshop.name} - ${workshop.location} ',
                style: const TextStyle(
                  fontFamily: 'OpenSansBold',
                  fontSize: 16,
                  height: 1.35,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF111111),
                ),
              ),
              Text(
                '(${workshop.phone})',
                style: const TextStyle(
                  fontFamily: 'OpenSansBold',
                  fontSize: 16,
                  height: 1.35,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF0A66C2),
                  decoration: TextDecoration.underline,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: onViewDetails,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF111111),
                    side: const BorderSide(color: Color(0xFFAEB5BE)),
                    minimumSize: const Size(0, 42),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                  child: const Text(
                    'View Details',
                    style: TextStyle(
                      fontFamily: 'OpenSansBold',
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: onBook,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF164B7A),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    minimumSize: const Size(0, 42),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                  child: const Text(
                    'Book Service',
                    style: TextStyle(
                      fontFamily: 'OpenSansBold',
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
