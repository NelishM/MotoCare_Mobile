import 'package:flutter/material.dart';
import 'package:moto_care/models/service_booking.dart';

class BookingsScreen extends StatelessWidget {
  final List<ServiceBooking> bookings;
  final VoidCallback onFindWorkshop;
  final ValueChanged<ServiceBooking> onCancelBooking;

  const BookingsScreen({
    super.key,
    required this.bookings,
    required this.onFindWorkshop,
    required this.onCancelBooking,
  });

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final upcomingBookings =
        bookings
            .where(
              (booking) =>
                  booking.status == BookingStatus.pending &&
                  booking.scheduledAt.isAfter(now),
            )
            .toList()
          ..sort(
            (first, second) => first.scheduledAt.compareTo(second.scheduledAt),
          );
    final pastBookings =
        bookings
            .where(
              (booking) =>
                  booking.status == BookingStatus.cancelled ||
                  !booking.scheduledAt.isAfter(now),
            )
            .toList()
          ..sort(
            (first, second) => second.scheduledAt.compareTo(first.scheduledAt),
          );

    return DefaultTabController(
      length: 2,
      child: SafeArea(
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
                'Bookings',
                style: TextStyle(
                  fontFamily: 'OpenSansBold',
                  fontSize: 21,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF111111),
                ),
              ),
            ),
            const TabBar(
              labelColor: Color(0xFF164B7A),
              unselectedLabelColor: Color(0xFF667085),
              indicatorColor: Color(0xFF164B7A),
              tabs: [
                Tab(text: 'Upcoming'),
                Tab(text: 'History'),
              ],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  _BookingList(
                    bookings: upcomingBookings,
                    emptyTitle: 'No upcoming bookings',
                    emptyMessage:
                        'Choose a workshop and schedule your next service.',
                    onFindWorkshop: onFindWorkshop,
                    onCancelBooking: onCancelBooking,
                  ),
                  _BookingList(
                    bookings: pastBookings,
                    emptyTitle: 'No booking history',
                    emptyMessage:
                        'Completed and cancelled bookings will appear here.',
                    onFindWorkshop: onFindWorkshop,
                    onCancelBooking: onCancelBooking,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BookingList extends StatelessWidget {
  final List<ServiceBooking> bookings;
  final String emptyTitle;
  final String emptyMessage;
  final VoidCallback onFindWorkshop;
  final ValueChanged<ServiceBooking> onCancelBooking;

  const _BookingList({
    required this.bookings,
    required this.emptyTitle,
    required this.emptyMessage,
    required this.onFindWorkshop,
    required this.onCancelBooking,
  });

  @override
  Widget build(BuildContext context) {
    if (bookings.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.event_note_outlined,
                size: 44,
                color: Color(0xFF7C8794),
              ),
              const SizedBox(height: 14),
              Text(
                emptyTitle,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontFamily: 'OpenSansBold',
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF111111),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                emptyMessage,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 14, color: Color(0xFF667085)),
              ),
              if (emptyTitle == 'No upcoming bookings') ...[
                const SizedBox(height: 18),
                ElevatedButton(
                  onPressed: onFindWorkshop,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF164B7A),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                  child: const Text('Find a workshop'),
                ),
              ],
            ],
          ),
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      itemCount: bookings.length,
      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final booking = bookings[index];
        final cancelled = booking.status == BookingStatus.cancelled;
        final elapsed = !booking.scheduledAt.isAfter(DateTime.now());
        final status = cancelled
            ? 'Cancelled'
            : elapsed
            ? 'Past'
            : 'Pending';
        final statusColor = cancelled || elapsed
            ? const Color(0xFF667085)
            : const Color(0xFF9A6700);

        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: const Color(0xFFAEB5BE)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      booking.workshopName,
                      style: const TextStyle(
                        fontFamily: 'OpenSansBold',
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF111111),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    status,
                    style: TextStyle(
                      fontFamily: 'OpenSansBold',
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: statusColor,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 5),
              Text(
                booking.workshopLocation,
                style: const TextStyle(fontSize: 14, color: Color(0xFF667085)),
              ),
              const Divider(height: 20, color: Color(0xFFE1E4E8)),
              _BookingDetail(
                icon: Icons.two_wheeler_outlined,
                text: booking.motorcycle,
              ),
              const SizedBox(height: 9),
              _BookingDetail(icon: Icons.build_outlined, text: booking.service),
              const SizedBox(height: 9),
              _BookingDetail(
                icon: Icons.calendar_month_outlined,
                text: formatBookingDate(booking.scheduledAt),
              ),
              if (booking.status == BookingStatus.pending && !elapsed) ...[
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () => onCancelBooking(booking),
                    child: const Text(
                      'Cancel booking',
                      style: TextStyle(color: Color(0xFFC62828)),
                    ),
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}

class _BookingDetail extends StatelessWidget {
  final IconData icon;
  final String text;

  const _BookingDetail({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: const Color(0xFF667085)),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(fontSize: 14, color: Color(0xFF111111)),
          ),
        ),
      ],
    );
  }
}
