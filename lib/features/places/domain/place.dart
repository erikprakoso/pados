class Category {
  final String id;
  final String name;

  Category({required this.id, required this.name});

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'],
      name: json['name'],
    );
  }
}

enum PlaceStatus { buka, tutup, tidakDiketahui }

class Place {
  final String id;
  final String name;
  final Category category;
  final String address;
  final String? description;
  final String? phoneNumber;
  final double? lat;
  final double? lng;
  final PlaceStatus currentStatus;
  final DateTime? statusUpdatedAt;
  final String? createdBy;
  final DateTime createdAt;

  Place({
    required this.id,
    required this.name,
    required this.category,
    required this.address,
    this.description,
    this.phoneNumber,
    this.lat,
    this.lng,
    required this.currentStatus,
    this.statusUpdatedAt,
    this.createdBy,
    required this.createdAt,
  });

  factory Place.fromJson(Map<String, dynamic> json) {
    return Place(
      id: json['id'],
      name: json['name'],
      // Assuming Supabase join returns category object inside 'categories'
      category: Category(
        id: json['category_id'] ?? json['categories']['id'],
        name: json['categories']['name'],
      ),
      address: json['address'],
      description: json['description'],
      phoneNumber: json['phone_number'],
      lat: json['lat'] != null ? (json['lat'] as num).toDouble() : null,
      lng: json['lng'] != null ? (json['lng'] as num).toDouble() : null,
      currentStatus: _statusFromString(json['current_status']),
      statusUpdatedAt: json['status_updated_at'] != null ? DateTime.parse(json['status_updated_at']) : null,
      createdBy: json['created_by'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  static PlaceStatus _statusFromString(String? val) {
    switch(val) {
      case 'Buka': return PlaceStatus.buka;
      case 'Tutup': return PlaceStatus.tutup;
      case 'Tidak Diketahui':
      default: return PlaceStatus.tidakDiketahui;
    }
  }
}
