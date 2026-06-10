class MaintenanceRequest {
  final String requestId;
  final String tenantId;
  final String propertyId;
  final String title;
  final String description;
  final List<String> images;
  final String status; // 'pending', 'in-progress', 'resolved'
  final DateTime createdAt;

  MaintenanceRequest({
    required this.requestId,
    required this.tenantId,
    required this.propertyId,
    required this.title,
    required this.description,
    required this.images,
    required this.status,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'requestId': requestId,
      'tenantId': tenantId,
      'propertyId': propertyId,
      'title': title,
      'description': description,
      'images': images,
      'status': status,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory MaintenanceRequest.fromMap(Map<String, dynamic> map) {
    return MaintenanceRequest(
      requestId: map['requestId'] ?? '',
      tenantId: map['tenantId'] ?? '',
      propertyId: map['propertyId'] ?? '',
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      images: List<String>.from(map['images'] ?? []),
      status: map['status'] ?? 'pending',
      createdAt: DateTime.parse(map['createdAt'] ?? DateTime.now().toIso8601String()),
    );
  }
}
