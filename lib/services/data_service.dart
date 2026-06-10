import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/property.dart';
import '../models/booking.dart';
import '../models/payment.dart';
import '../models/maintenance_request.dart';

final dataServiceProvider = Provider((ref) => DataService());

class DataService {
  final List<Property> _properties = [
    Property(
      id: 'p1',
      landlordId: 'l1',
      title: 'Diamond Plaza Penthouse',
      description: 'Ultra-modern penthouse with a private rooftop garden and infinity pool. Features floor-to-ceiling windows with a 360-degree view of the city skyline.',
      location: 'Nairobi, Parklands',
      latitude: -1.2612,
      longitude: 36.8223,
      rentPrice: 120000,
      bedrooms: 3,
      bathrooms: 3,
      amenities: ['Rooftop Pool', 'Gym', 'Private Lift', 'Fiber Internet'],
      status: 'available',
      images: [
        'https://images.unsplash.com/photo-1512918728675-ed5a9ecdebfd?auto=format&fit=crop&w=800',
        'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?auto=format&fit=crop&w=800'
      ],
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
    Property(
      id: 'p2',
      landlordId: 'l1',
      title: 'Ocean Breeze Residency',
      description: 'Stunning beachfront apartment. Wake up to the sound of waves and enjoy the cool sea breeze from your spacious balcony.',
      location: 'Mombasa, Nyali',
      latitude: -4.0435,
      longitude: 39.7100,
      rentPrice: 85000,
      bedrooms: 2,
      bathrooms: 2,
      amenities: ['Beach Access', 'Swimming Pool', 'CCTV', 'Air Conditioning'],
      status: 'available',
      images: [
        'https://images.unsplash.com/photo-1512917774080-9991f1c4c750?auto=format&fit=crop&w=800',
        'https://images.unsplash.com/photo-1582268611958-ebfd161ef9cf?auto=format&fit=crop&w=800'
      ],
      createdAt: DateTime.now().subtract(const Duration(days: 5)),
    ),
    Property(
      id: 'p3',
      landlordId: 'l2',
      title: 'The Savannah Villa',
      description: 'Luxurious 5-bedroom villa located in a gated community. Features a massive lawn, servant quarters, and solar water heating.',
      location: 'Nairobi, Karen',
      latitude: -1.3200,
      longitude: 36.7000,
      rentPrice: 250000,
      bedrooms: 5,
      bathrooms: 4,
      amenities: ['Large Garden', 'Gated Community', 'Solar Power', 'DSQ'],
      status: 'available',
      images: [
        'https://images.unsplash.com/photo-1613490493576-7fde63acd811?auto=format&fit=crop&w=800',
        'https://images.unsplash.com/photo-1613977257363-b9016c0bbf00?auto=format&fit=crop&w=800'
      ],
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
    Property(
      id: 'p4',
      landlordId: 'l2',
      title: 'Highlands Smart Studio',
      description: 'Compact studio equipped with smart home features. Perfect for young professionals. Walking distance to major corporate offices.',
      location: 'Nairobi, Upper Hill',
      latitude: -1.2980,
      longitude: 36.8120,
      rentPrice: 35000,
      bedrooms: 1,
      bathrooms: 1,
      amenities: ['Smart Locks', 'High-speed WiFi', 'Laundry Service', 'Backup Generator'],
      status: 'available',
      images: [
        'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?auto=format&fit=crop&w=800',
        'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?auto=format&fit=crop&w=800'
      ],
      createdAt: DateTime.now().subtract(const Duration(days: 10)),
    ),
    Property(
      id: 'p5',
      landlordId: 'l3',
      title: 'Lakeside Heights',
      description: 'Elegant 3-bedroom apartment with a view of Lake Victoria. Features modern finishes and a very quiet environment.',
      location: 'Kisumu, Milimani',
      latitude: -0.1000,
      longitude: 34.7500,
      rentPrice: 55000,
      bedrooms: 3,
      bathrooms: 2,
      amenities: ['Lake View', 'Security', 'Ample Parking', 'Borehole'],
      status: 'available',
      images: [
        'https://images.unsplash.com/photo-1493809842364-78817add7ffb?auto=format&fit=crop&w=800',
        'https://images.unsplash.com/photo-1484154218962-a197022b5858?auto=format&fit=crop&w=800'
      ],
      createdAt: DateTime.now().subtract(const Duration(days: 3)),
    ),
    Property(
      id: 'p6',
      landlordId: 'l3',
      title: 'Rift Valley Eco-Cabin',
      description: 'Unique eco-friendly cabin on the slopes of the Rift Valley. Perfect for weekend getaways or peaceful living close to nature.',
      location: 'Nakuru, Milimani',
      latitude: -0.2833,
      longitude: 36.0667,
      rentPrice: 45000,
      bedrooms: 2,
      bathrooms: 1,
      amenities: ['Solar Energy', 'Rainwater Harvesting', 'Fireplace', 'Nature Trail'],
      status: 'available',
      images: [
        'https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?auto=format&fit=crop&w=800',
        'https://images.unsplash.com/photo-1500382017468-9049fee74a52?auto=format&fit=crop&w=800'
      ],
      createdAt: DateTime.now().subtract(const Duration(days: 7)),
    ),
    Property(
      id: 'p7',
      landlordId: 'l4',
      title: 'Zamani Executive Suites',
      description: 'Fully furnished executive suites in the heart of the city. Ideal for expatriates and short-term corporate stays.',
      location: 'Nairobi, Westlands',
      latitude: -1.2633,
      longitude: 36.8041,
      rentPrice: 150000,
      bedrooms: 2,
      bathrooms: 2,
      amenities: ['Fully Furnished', 'Housekeeping', 'Gym', 'Business Center'],
      status: 'available',
      images: [
        'https://images.unsplash.com/photo-1536376074432-ad7374f11bd2?auto=format&fit=crop&w=800',
        'https://images.unsplash.com/photo-1545324418-f1d3c5b53571?auto=format&fit=crop&w=800'
      ],
      createdAt: DateTime.now().subtract(const Duration(days: 4)),
    ),
    Property(
      id: 'p8',
      landlordId: 'l4',
      title: 'Syokimau Comfort Homes',
      description: 'Budget-friendly 2-bedroom apartment in a fast-growing neighborhood. Close to the SGR station and the airport.',
      location: 'Nairobi, Syokimau',
      latitude: -1.3551,
      longitude: 36.9432,
      rentPrice: 25000,
      bedrooms: 2,
      bathrooms: 2,
      amenities: ['Parking', 'Security', 'Water Backup'],
      status: 'available',
      images: [
        'https://images.unsplash.com/photo-1560448204-61dc36dc98ce?auto=format&fit=crop&w=800',
        'https://images.unsplash.com/photo-1486406146926-c627a92ad1ab?auto=format&fit=crop&w=800'
      ],
      createdAt: DateTime.now().subtract(const Duration(days: 12)),
    ),
  ];

  final List<Booking> _bookings = [];
  final List<Payment> _payments = [];
  final List<MaintenanceRequest> _maintenanceRequests = [];

  // Properties
  Stream<List<Property>> getProperties() {
    return Stream.value(_properties);
  }

  Future<Property?> getPropertyById(String id) async {
    try {
      return _properties.firstWhere((p) => p.id == id);
    } catch (e) {
      return null;
    }
  }

  Future<void> addProperty(Property property) async {
    _properties.add(property);
  }

  // Bookings
  Stream<List<Booking>> getTenantBookings(String tenantId) {
    return Stream.value(_bookings.where((b) => b.tenantId == tenantId).toList());
  }

  Stream<List<Booking>> getLandlordBookings(String landlordId) {
    // This would require checking the property's landlordId
    return Stream.value(_bookings); 
  }

  Future<void> createBooking(Booking booking) async {
    _bookings.add(booking);
  }

  Future<void> updateBookingStatus(String bookingId, String status) async {
    final index = _bookings.indexWhere((b) => b.bookingId == bookingId);
    if (index != -1) {
      final old = _bookings[index];
      _bookings[index] = Booking(
        bookingId: old.bookingId,
        tenantId: old.tenantId,
        propertyId: old.propertyId,
        moveInDate: old.moveInDate,
        leaseDuration: old.leaseDuration,
        bookingStatus: status,
        createdAt: old.createdAt,
      );
    }
  }

  // Payments
  Stream<List<Payment>> getTenantPayments(String tenantId) {
    return Stream.value(_payments.where((p) => p.tenantId == tenantId).toList());
  }

  Future<void> makePayment(Payment payment) async {
    _payments.add(payment);
  }

  // Maintenance
  Stream<List<MaintenanceRequest>> getTenantMaintenance(String tenantId) {
    return Stream.value(_maintenanceRequests.where((m) => m.tenantId == tenantId).toList());
  }

  Future<void> submitMaintenanceRequest(MaintenanceRequest request) async {
    _maintenanceRequests.add(request);
  }
}
