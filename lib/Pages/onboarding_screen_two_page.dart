import 'package:flutter/material.dart';

class OnboardingScreenTwo extends StatelessWidget {
  const OnboardingScreenTwo({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.fromLTRB(18, 34, 18, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(flex: 10, child: Center(child: _BookingCard())),
          Expanded(
            flex: 5,
            child: OnboardingText(
              title: 'Book & Track Service',
              description: 'Schedule servicing in seconds, get live job card updates, and pay via eSewa, Fonepay, or Cash.',
            ),
          ),
        ],
      ),
    );
  }
}

class OnboardingText extends StatelessWidget {
  final String title;
  final String description;

  const OnboardingText({
    super.key,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: Column(
        children: [
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Color(0xFF263238),
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            description,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Color(0xFF616B75),
              fontSize: 13,
              height: 1.45,
            ),
          ),
        ],
      ),
    );
  }
}

class _BookingCard extends StatelessWidget {
  const _BookingCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(maxWidth: 420),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFCBD1D7)),
        borderRadius: BorderRadius.circular(3),
      ),
      child: const Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _ServiceSlotCard(),
          SizedBox(height: 8),
          _JobCard(),
          SizedBox(height: 10),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'PAYMENT OPTIONS',
              style: TextStyle(
                color: Color(0xFF59626A),
                fontSize: 8,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          SizedBox(height: 7),
          Row(
            children: [
              Expanded(
                child: _PaymentOption(
                  label: 'eSewa',
                  icon: Icons.account_balance_wallet_outlined,
                ),
              ),
              SizedBox(width: 7),
              Expanded(
                child: _PaymentOption(label: 'Fonepay', icon: Icons.qr_code_2),
              ),
              SizedBox(width: 7),
              Expanded(
                child: _PaymentOption(
                  label: 'Cash',
                  icon: Icons.payments_outlined,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ServiceSlotCard extends StatelessWidget {
  const _ServiceSlotCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 58,
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFCED4DA)),
        color: const Color(0xFFFBFBFC),
      ),
      child: const Padding(
        padding: EdgeInsets.symmetric(horizontal: 10),
        child: Row(
          children: [
            Icon(
              Icons.calendar_today_outlined,
              color: Color(0xFF59626A),
              size: 17,
            ),
            SizedBox(width: 10),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Service Slot',
                    style: TextStyle(
                      color: Color(0xFF263238),
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    'Patan Workshop • 10:30 AM',
                    style: TextStyle(color: Color(0xFF7A8188), fontSize: 8),
                  ),
                ],
              ),
            ),
            _StatusChip('CONFIRMED'),
          ],
        ),
      ),
    );
  }
}

class _JobCard extends StatelessWidget {
  const _JobCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 46,
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFCED4DA)),
        color: const Color(0xFFFBFBFC),
      ),
      child: const Padding(
        padding: EdgeInsets.symmetric(horizontal: 10),
        child: Row(
          children: [
            Icon(Icons.build_outlined, color: Color(0xFF59626A), size: 16),
            SizedBox(width: 10),
            Expanded(
              child: Text(
                'Job Card #MC-4092',
                style: TextStyle(
                  color: Color(0xFF263238),
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            _StatusChip('In Progress', orange: true),
          ],
        ),
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  final String label;
  final bool orange;

  const _StatusChip(this.label, {this.orange = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 5),
      decoration: BoxDecoration(
        color: orange ? const Color(0xFFFFF5EB) : const Color(0xFFDCE9F5),
        border: Border.all(
          color: orange ? const Color(0xFFFFD9A8) : const Color(0xFFC5D9EC),
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: orange ? const Color(0xFFC87525) : const Color(0xFF5A6875),
          fontSize: 7,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _PaymentOption extends StatelessWidget {
  final String label;
  final IconData icon;

  const _PaymentOption({required this.label, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 58,
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFD1D6DC)),
        color: Colors.white,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: const Color(0xFF214A78), size: 16),
          const SizedBox(height: 5),
          Text(
            label,
            style: const TextStyle(
              color: Color(0xFF263238),
              fontSize: 9,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
