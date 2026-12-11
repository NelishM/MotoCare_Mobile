import 'package:flutter/material.dart';
import 'package:moto_care/Pages/onboarding_screen_two_page.dart';

class OnboardingScreenOne extends StatelessWidget {
  const OnboardingScreenOne({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.fromLTRB(18, 34, 18, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(flex: 10, child: Center(child: _WorkshopMapCard())),
          Expanded(
            flex: 5,
            child: OnboardingText(
              title: 'Find Trusted Workshops',
              description: 'Discover verified two-wheeler mechanics across Baneshwor, Pulchowk & Koteshwor with clear NPR rates.',
            ),
          ),
        ],
      ),
    );
  }
}

class _WorkshopMapCard extends StatelessWidget {
  const _WorkshopMapCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(maxWidth: 420),
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFCBD1D7)),
        borderRadius: BorderRadius.circular(3),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 155,
            width: double.infinity,
            decoration: const BoxDecoration(
              color: Color(0xFFF7F7F7),
              border: Border(
                top: BorderSide(color: Color(0xFF5E7EA4), width: 2),
              ),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 84,
                  height: 84,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: const Color(0xFFD4D4D4)),
                  ),
                  child: const Icon(
                    Icons.location_on_outlined,
                    color: Color(0xFF214A78),
                    size: 42,
                  ),
                ),
                Positioned(
                  right: 14,
                  bottom: 14,
                  child: Container(
                    width: 36,
                    height: 36,
                    decoration: const BoxDecoration(color: Color(0xFF214A78)),
                    child: const Icon(
                      Icons.build_outlined,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 9),
          Container(
            width: 132,
            height: 22,
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: const Color(0xFFE1E4E7)),
              borderRadius: BorderRadius.circular(3),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.place, color: Color(0xFFE56A3A), size: 13),
                SizedBox(width: 4),
                Text(
                  'Kathmandu Valley Network',
                  style: TextStyle(
                    color: Color(0xFF263238),
                    fontSize: 7,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Container(
            height: 28,
            decoration: BoxDecoration(
              color: const Color(0xFFFAFBFC),
              border: Border.all(color: const Color(0xFFE1E4E7)),
            ),
            child: const Row(
              children: [
                SizedBox(width: 9),
                Text(
                  'Baneshwor · Pulchowk · Koteshwor',
                  style: TextStyle(color: Color(0xFF75808A), fontSize: 8),
                ),
                Spacer(),
                Text(
                  'NPR',
                  style: TextStyle(
                    color: Color(0xFF59626A),
                    fontSize: 8,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(width: 8),
                Icon(Icons.tune, color: Color(0xFF59626A), size: 10),
                SizedBox(width: 8),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
