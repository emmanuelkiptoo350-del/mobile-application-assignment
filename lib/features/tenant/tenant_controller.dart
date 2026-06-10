import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/property.dart';

final propertyListProvider = StateProvider<List<Property>>((ref) {
  // This will eventually fetch from Firestore
  return []; 
});

final searchFilterProvider = StateProvider<String>((ref) => "");
