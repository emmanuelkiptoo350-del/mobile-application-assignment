import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/property.dart';
import 'data_service.dart';

final propertyServiceProvider = Provider((ref) {
  final dataService = ref.watch(dataServiceProvider);
  return PropertyService(dataService);
});

final propertiesStreamProvider = StreamProvider<List<Property>>((ref) {
  return ref.watch(propertyServiceProvider).getProperties();
});

class PropertyService {
  final DataService _dataService;

  PropertyService(this._dataService);

  // Fetch all properties
  Stream<List<Property>> getProperties() {
    return _dataService.getProperties();
  }

  // Fetch single property
  Future<Property?> getPropertyById(String id) async {
    return _dataService.getPropertyById(id);
  }

  // Add new property (Landlord)
  Future<void> addProperty(Property property) async {
    await _dataService.addProperty(property);
  }

  // Update property
  Future<void> updateProperty(Property property) async {
    // Implement update in data service if needed
  }

  // Delete property
  Future<void> deleteProperty(String id) async {
    // Implement delete in data service if needed
  }

  // Search properties
  Future<List<Property>> searchProperties(String query) async {
    final all = await _dataService.getProperties().first;
    return all.where((p) => 
      p.title.toLowerCase().contains(query.toLowerCase()) || 
      p.location.toLowerCase().contains(query.toLowerCase())
    ).toList();
  }
}
