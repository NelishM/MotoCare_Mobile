import 'package:flutter/material.dart';
import 'package:moto_care/models/service_booking.dart';

class BookingsScreen extends StatelessWidget {
  final List<ServiceBooking> bookings;
  final VoidCallback onFindWorkshop;
  final ValueChanged<ServiceBooking> onCancelBooking;
  final ValueChanged<ServiceBooking> onCompleteBooking;

  const BookingsScreen({
    super.key,
    required this.bookings,
    required this.onFindWorkshop,
    required this.onCancelBooking,
    required this.onCompleteBooking,
  });

  @override
  Widget build(BuildContext context) {
    final allBookings = [
      ...bookings,
    ]..sort((first, second) => second.scheduledAt.compareTo(first.scheduledAt));
    final activeBookings =
        bookings
            .where(
              (booking) =>
                  booking.status == BookingStatus.pending ||
                  booking.status == BookingStatus.confirmed,
            )
            .toList()
          ..sort(
            (first, second) => first.scheduledAt.compareTo(second.scheduledAt),
          );
    final completedBookings =
        bookings
            .where((booking) => booking.status == BookingStatus.completed)
            .toList()
          ..sort(
            (first, second) => second.scheduledAt.compareTo(first.scheduledAt),
          );

    return DefaultTabController(
      length: 3,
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
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 10),
              child: TabBar(
                labelColor: const Color(0xFF111111),
                unselectedLabelColor: const Color(0xFF111111),
                labelStyle: const TextStyle(
                  fontFamily: 'OpenSansBold',
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
                unselectedLabelStyle: const TextStyle(fontSize: 15),
                indicator: const BoxDecoration(color: Color(0xFFE0E0E0)),
                indicatorSize: TabBarIndicatorSize.tab,
                dividerHeight: 0,
                tabs: [
                  _filterTab('All'),
                  _filterTab('Active'),
                  _filterTab('Completed'),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                children: [
                  _BookingList(
                    bookings: allBookings,
                    emptyTitle: 'No bookings yet',
                    emptyMessage:
                        'Choose a workshop and schedule your next service.',
                    showWorkshopButton: true,
                    onFindWorkshop: onFindWorkshop,
                    onCancelBooking: onCancelBooking,
                    onCompleteBooking: onCompleteBooking,
                  ),
                  _BookingList(
                    bookings: activeBookings,
                    emptyTitle: 'No active bookings',
                    emptyMessage: 'Your scheduled services will appear here.',
                    onFindWorkshop: onFindWorkshop,
                    onCancelBooking: onCancelBooking,
                    onCompleteBooking: onCompleteBooking,
                  ),
                  _BookingList(
                    bookings: completedBookings,
                    emptyTitle: 'No completed bookings',
                    emptyMessage:
                        'Bookings marked as completed will appear here.',
                    onFindWorkshop: onFindWorkshop,
                    onCancelBooking: onCancelBooking,
                    onCompleteBooking: onCompleteBooking,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Tab _filterTab(String label) {
    return Tab(
      height: 46,
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFFAEB5BE)),
        ),
        child: Text(label),
      ),
    );
  }
}

class _BookingList extends StatelessWidget {
  final List<ServiceBooking> bookings;
  final String emptyTitle;
  final String emptyMessage;
  final bool showWorkshopButton;
  final VoidCallback onFindWorkshop;
  final ValueChanged<ServiceBooking> onCancelBooking;
  final ValueChanged<ServiceBooking> onCompleteBooking;

  const _BookingList({
    required this.bookings,
    required this.emptyTitle,
    required this.emptyMessage,
    this.showWorkshopButton = false,
    required this.onFindWorkshop,
    required this.onCancelBooking,
    required this.onCompleteBooking,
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
              if (showWorkshopButton) ...[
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
      padding: const EdgeInsets.fromLTRB(16, 6, 16, 24),
      itemCount: bookings.length,
      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final booking = bookings[index];
        final isActive =
            booking.status == BookingStatus.pending ||
            booking.status == BookingStatus.confirmed;
        final isPast = !booking.scheduledAt.isAfter(DateTime.now());
        final statusLabel = switch (booking.status) {
          BookingStatus.pending => 'Pending',
          BookingStatus.confirmed => 'Confirmed',
          BookingStatus.completed => 'Completed',
          BookingStatus.cancelled => 'Cancelled',
        };
        final statusColor = switch (booking.status) {
          BookingStatus.pending => const Color(0xFF9A6700),
          BookingStatus.confirmed => const Color(0xFF137333),
          BookingStatus.completed => const Color(0xFF137333),
          BookingStatus.cancelled => const Color(0xFF667085),
        };
        final costLabel = booking.costInNpr == null
            ? 'Awaiting workshop quote'
            : 'NPR ${booking.costInNpr}';

        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: const Color(0xFFAEB5BE)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _BookingInfoRow(
                label: 'Workshop',
                value: '${booking.workshopName} – ${booking.workshopLocation}',
              ),
              const SizedBox(height: 8),
              _BookingInfoRow(label: 'Motorcycle', value: booking.motorcycle),
              const SizedBox(height: 8),
              _BookingInfoRow(label: 'Service', value: booking.service),
              const SizedBox(height: 8),
              _BookingInfoRow(
                label: 'Date',
                value: formatBookingDate(booking.scheduledAt),
              ),
              const SizedBox(height: 8),
              _BookingInfoRow(label: 'Cost', value: costLabel),
              const SizedBox(height: 8),
              _BookingInfoRow(
                label: 'Status',
                value: statusLabel,
                valueColor: statusColor,
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => _showDetails(context, booking),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFF273444),
                        backgroundColor: const Color(0xFFF4F5F7),
                        side: const BorderSide(color: Color(0xFFCDD2D8)),
                        minimumSize: const Size(0, 46),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text('View Details'),
                    ),
                  ),
                  if (isActive && !isPast) ...[
                    const SizedBox(width: 10),
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => _confirmCancel(context, booking),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFFC62828),
                          backgroundColor: const Color(0xFFFFF3F3),
                          side: const BorderSide(color: Color(0xFFFFCACA)),
                          minimumSize: const Size(0, 46),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: const Text('Cancel'),
                      ),
                    ),
                  ],
                ],
              ),
              if (isActive && isPast) ...[
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton.icon(
                    onPressed: () => onCompleteBooking(booking),
                    icon: const Icon(Icons.check_circle_outline),
                    label: const Text('Mark as completed'),
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  Future<void> _confirmCancel(
    BuildContext context,
    ServiceBooking booking,
  ) async {
    final shouldCancel = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cancel booking?'),
        content: const Text('This booking will be moved out of Active.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Keep booking'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text(
              'Cancel booking',
              style: TextStyle(color: Color(0xFFC62828)),
            ),
          ),
        ],
      ),
    );
    if (shouldCancel == true) {
      onCancelBooking(booking);
    }
  }

  void _showDetails(BuildContext context, ServiceBooking booking) {
    final statusLabel = switch (booking.status) {
      BookingStatus.pending => 'Pending',
      BookingStatus.confirmed => 'Confirmed',
      BookingStatus.completed => 'Completed',
      BookingStatus.cancelled => 'Cancelled',
    };
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Booking details'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _BookingInfoRow(
              label: 'Workshop',
              value: '${booking.workshopName} – ${booking.workshopLocation}',
            ),
            const SizedBox(height: 10),
            _BookingInfoRow(label: 'Motorcycle', value: booking.motorcycle),
            const SizedBox(height: 10),
            _BookingInfoRow(label: 'Service', value: booking.service),
            const SizedBox(height: 10),
            _BookingInfoRow(
              label: 'Date',
              value: formatBookingDate(booking.scheduledAt),
            ),
            const SizedBox(height: 10),
            _BookingInfoRow(
              label: 'Cost',
              value: booking.costInNpr == null
                  ? 'Awaiting workshop quote'
                  : 'NPR ${booking.costInNpr}',
            ),
            const SizedBox(height: 10),
            _BookingInfoRow(label: 'Status', value: statusLabel),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}

class _BookingInfoRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;

  const _BookingInfoRow({
    required this.label,
    required this.value,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        style: const TextStyle(fontSize: 15, color: Color(0xFF111111)),
        children: [
          TextSpan(
            text: '$label: ',
            style: const TextStyle(
              fontFamily: 'OpenSansBold',
              fontWeight: FontWeight.w700,
            ),
          ),
          TextSpan(
            text: value,
            style: TextStyle(color: valueColor ?? const Color(0xFF111111)),
          ),
        ],
      ),
    );
  }
}
