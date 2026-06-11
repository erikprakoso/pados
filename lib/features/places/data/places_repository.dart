import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../domain/place.dart';

final placesRepositoryProvider = Provider<PlacesRepository>((ref) {
  return PlacesRepository(Supabase.instance.client);
});

class PlacesRepository {
  final SupabaseClient _client;

  PlacesRepository(this._client);

  Future<List<Category>> getCategories() async {
    final response = await _client.from('categories').select().order('name', ascending: true);
    return (response as List).map((json) => Category.fromJson(json)).toList();
  }

  Future<List<Place>> searchPlaces({String? query, Category? category}) async {
    // Join places with categories table to get the category name
    var request = _client.from('places').select('*, categories(*)');
    
    if (category != null) {
      request = request.eq('category_id', category.id);
    }
    
    if (query != null && query.isNotEmpty) {
      // Menggunakan ilike untuk pencarian case-insensitive pada nama
      request = request.ilike('name', '%$query%'); 
    }
    
    final response = await request.order('created_at', ascending: false);
    return (response as List).map((json) => Place.fromJson(json)).toList();
  }

  Future<void> addPlace({
    required String name,
    required Category category,
    required String address,
    String? description,
    String? phoneNumber,
    required PlaceStatus status,
    double? lat,
    double? lng,
  }) async {
    final statusStr = status == PlaceStatus.buka ? 'Buka' : (status == PlaceStatus.tutup ? 'Tutup' : 'Tidak Diketahui');
    
    await _client.from('places').insert({
      'name': name,
      'category_id': category.id,
      'address': address,
      'description': description,
      'phone_number': phoneNumber,
      'current_status': statusStr,
      if (lat != null) 'lat': lat,
      if (lng != null) 'lng': lng,
    });
  }
}
