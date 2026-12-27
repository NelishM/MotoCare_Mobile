import 'package:flutter/material.dart';
import 'package:moto_care/Pages/onboarding_screen_two_page.dart';

class OnboardingScreenThree extends StatelessWidget {
  const OnboardingScreenThree({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.fromLTRB(18, 34, 18, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(flex: 10, child: Center(child: _GarageCard())),
          Expanded(
            flex: 5,
            child: OnboardingText(
              title: 'Keep Your Ride Ready',
              description: 'Store your bikes, track maintenance, and get reminders before service is due.',
            ),
          ),
        ],
      ),
    );
  }
}

class _GarageCard extends StatelessWidget {
  const _GarageCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(maxWidth: 420),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFCBD1D7)),
        borderRadius: BorderRadius.circular(3),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 176,
            width: double.infinity,
            decoration: const BoxDecoration(
              color: Color(0xFFF7F8FA),
              borderRadius: BorderRadius.vertical(top: Radius.circular(2)),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Positioned(
                  right: 18,
                  top: 18,
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: const Color(0xFFD1D6DC)),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.notifications_none_outlined,
                      color: Color(0xFF214A78),
                      size: 22,
                    ),
                  ),
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 116,
                      height: 116,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(
                          color: const Color(0xFFD1D6DC),
                          width: 2,
                        ),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.two_wheeler_outlined,
                        color: Color(0xFF214A78),
                        size: 68,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'YAMAHA FZ V3',
                      style: TextStyle(
                        color: Color(0xFF263238),
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Divider(height: 1, thickness: 1, color: Color(0xFFE1E4E7)),
          const Padding(
            padding: EdgeInsets.all(12),
            child: Column(
              children: [
                _ReminderRow(
                  icon: Icons.oil_barrel_outlined,
                  title: 'Engine oil change',
                  detail: 'Due in 450 km',
                  due: 'Due soon',
                  urgent: true,
                ),
                SizedBox(height: 8),
                _ReminderRow(
                  icon: Icons.description_outlined,
                  title: 'Bluebook renewal',
                  detail: 'Expires in 62 days',
                  due: 'Reminder',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ReminderRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String detail;
  final String due;
  final bool urgent;

  const _ReminderRow({
    required this.icon,
    required this.title,
    required this.detail,
    required this.due,
    this.urgent = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 58,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFFBFBFC),
        border: Border.all(color: const Color(0xFFD1D6DC)),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: const Color(0xFF59626A)),
          const SizedBox(width: 9),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Color(0xFF263238),
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  detail,
                  style: const TextStyle(color: Color(0xFF7A8188), fontSize: 8),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 5),
            decoration: BoxDecoration(
              color: urgent ? const Color(0xFFFFF1F1) : const Color(0xFFEAF1F8),
              border: Border.all(
                color: urgent
                    ? const Color(0xFFFFCACA)
                    : const Color(0xFFC5D9EC),
              ),
            ),
            child: Text(
              due,
              style: TextStyle(
                color: urgent
                    ? const Color(0xFFC62828)
                    : const Color(0xFF5A6875),
                fontSize: 7,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
