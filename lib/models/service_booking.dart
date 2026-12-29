enum BookingStatus { pending, confirmed, completed, cancelled }

class ServiceBooking {
  final int id;
  final String workshopName;
  final String workshopLocation;
  final String motorcycle;
  final String service;
  final DateTime scheduledAt;
  final int? costInNpr;
  final BookingStatus status;

  const ServiceBooking({
    required this.id,
    required this.workshopName,
    required this.workshopLocation,
    required this.motorcycle,
    required this.service,
    required this.scheduledAt,
    this.costInNpr,
    this.status = BookingStatus.pending,
  });

  ServiceBooking copyWith({BookingStatus? status}) {
    return ServiceBooking(
      id: id,
      workshopName: workshopName,
      workshopLocation: workshopLocation,
      motorcycle: motorcycle,
      service: service,
      scheduledAt: scheduledAt,
      costInNpr: costInNpr,
      status: status ?? this.status,
    );
  }
}

String formatBookingDate(DateTime dateTime) {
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
  final hour = dateTime.hour % 12 == 0 ? 12 : dateTime.hour % 12;
  final minute = dateTime.minute.toString().padLeft(2, '0');
  final period = dateTime.hour < 12 ? 'AM' : 'PM';
  return '${dateTime.day} ${months[dateTime.month - 1]} ${dateTime.year}, '
      '$hour:$minute $period';
}
