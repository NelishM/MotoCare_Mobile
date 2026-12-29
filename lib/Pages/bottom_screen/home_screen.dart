import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  final VoidCallback? onFindWorkshop;

  const HomeScreen({super.key, this.onFindWorkshop});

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
              'Dashboard',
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
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const _OutlinedCard(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 18,
                      ),
                      child: Text(
                        'Hello, Nelish Maharjan',
                        style: TextStyle(
                          fontFamily: 'OpenSansBold',
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF111111),
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    const Row(
                      children: [
                        Expanded(
                          child: _StatCard(title: 'Total Bikes', value: '2'),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: _StatCard(title: 'Upcoming', value: '1'),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: _StatCard(title: 'Completed', value: '4'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    _OutlinedCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Recent Booking',
                            style: TextStyle(
                              fontFamily: 'OpenSansBold',
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const Divider(
                            height: 18,
                            thickness: 1,
                            color: Color(0xFFCDD2D8),
                          ),
                          const SizedBox(height: 7),
                          const Text(
                            'Jay Auto Workshop',
                            style: _bodyTextStyle,
                          ),
                          const SizedBox(height: 8),
                          const Text('Baneswor', style: _bodyTextStyle),
                          const SizedBox(height: 8),
                          const Text('Yamaha FZ V3', style: _bodyTextStyle),
                          const SizedBox(height: 8),
                          const Text('22/11/2024', style: _bodyTextStyle),
                          const SizedBox(height: 8),
                          const Text(
                            '₹. 1,450',
                            style: TextStyle(
                              fontFamily: 'OpenSansBold',
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF111111),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                    _OutlinedCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const Text(
                            'Rider Utilities & Reminders',
                            style: TextStyle(
                              fontFamily: 'OpenSansBold',
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const Divider(
                            height: 18,
                            thickness: 1,
                            color: Color(0xFFCDD2D8),
                          ),
                          const _ReminderTile(
                            title: 'Engine Oil Change',
                            subtitle: 'Yamaha FZ V3 • Due in 450 km',
                            trailing: 'Due Soon',
                            trailingColor: Color(0xFFC62828),
                          ),
                          const SizedBox(height: 8),
                          const _ReminderTile(
                            title: 'Bluebook / Tax Renewal',
                            subtitle: 'Bagmati Province • Exp: 15 Chaitra',
                            trailing: '62 Days',
                            trailingColor: Color(0xFF111111),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Expanded(
                                child: ElevatedButton(
                                  onPressed: onFindWorkshop,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF164B7A),
                                    foregroundColor: Colors.white,
                                    elevation: 0,
                                    minimumSize: const Size(0, 48),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(2),
                                    ),
                                  ),
                                  child: const Text(
                                    'Schedule Service',
                                    style: TextStyle(
                                      fontFamily: 'OpenSansBold',
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: OutlinedButton(
                                  onPressed: onFindWorkshop,
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: const Color(0xFF111111),
                                    side: const BorderSide(
                                      color: Color(0xFFAEB5BE),
                                    ),
                                    minimumSize: const Size(0, 48),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(2),
                                    ),
                                  ),
                                  child: const Text(
                                    'Find Workshop',
                                    style: TextStyle(
                                      fontFamily: 'OpenSansBold',
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 12,
                            ),
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: const Color(0xFFCDD2D8),
                              ),
                            ),
                            child: const Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Month's Maintenance:",
                                        style: TextStyle(
                                          fontSize: 13,
                                          color: Color(0xFF667085),
                                        ),
                                      ),
                                      SizedBox(height: 7),
                                      Text(
                                        'Last logged: General servicing & Mobil oil change',
                                        style: TextStyle(
                                          fontSize: 13,
                                          color: Color(0xFF667085),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(width: 8),
                                Text(
                                  '₹. 1,450',
                                  style: TextStyle(
                                    fontFamily: 'OpenSansBold',
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF111111),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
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

const TextStyle _bodyTextStyle = TextStyle(
  fontSize: 16,
  height: 1.25,
  color: Color(0xFF111111),
);

class _OutlinedCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;

  const _OutlinedCard({
    required this.child,
    this.padding = const EdgeInsets.all(16),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFAEB5BE)),
      ),
      child: child,
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;

  const _StatCard({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 84,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFAEB5BE)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 13, color: Color(0xFF111111)),
          ),
          Text(
            value,
            style: const TextStyle(
              fontFamily: 'OpenSansBold',
              fontSize: 21,
              fontWeight: FontWeight.w700,
              color: Color(0xFF111111),
            ),
          ),
        ],
      ),
    );
  }
}

class _ReminderTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final String trailing;
  final Color trailingColor;

  const _ReminderTile({
    required this.title,
    required this.subtitle,
    required this.trailing,
    required this.trailingColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFAEB5BE)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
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
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF667085),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            trailing,
            style: TextStyle(
              fontFamily: 'OpenSansBold',
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: trailingColor,
            ),
          ),
        ],
      ),
    );
  }
}
