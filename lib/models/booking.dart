class Booking {
  final String bookingId;
  final String tenantId;
  final String propertyId;
  final DateTime moveInDate;
  final String leaseDuration;
  final String bookingStatus; // 'pending', 'approved', 'rejected'
  final DateTime createdAt;

  Booking({
    required this.bookingId,
    required this.tenantId,
    required this.propertyId,
    required this.moveInDate,
    required this.leaseDuration,
    required this.bookingStatus,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'bookingId': bookingId,
      'tenantId': tenantId,
      'propertyId': propertyId,
      'moveInDate': moveInDate.toIso8601String(),
      'leaseDuration': leaseDuration,
      'bookingStatus': bookingStatus,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory Booking.fromMap(Map<String, dynamic> map) {
    return Booking(
      bookingId: map['bookingId'] ?? '',
      tenantId: map['tenantId'] ?? '',
      propertyId: map['propertyId'] ?? '',
      moveInDate: DateTime.parse(map['moveInDate'] ?? DateTime.now().toIso8601String()),
      leaseDuration: map['leaseDuration'] ?? '',
      bookingStatus: map['bookingStatus'] ?? 'pending',
      createdAt: DateTime.parse(map['createdAt'] ?? DateTime.now().toIso8601String()),
    );
  }
}
