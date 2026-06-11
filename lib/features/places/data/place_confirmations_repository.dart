import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../domain/place.dart';

final placeConfirmationsRepositoryProvider = Provider<PlaceConfirmationsRepository>((ref) {
  return PlaceConfirmationsRepository(Supabase.instance.client);
});

class PlaceConfirmationsRepository {
  final SupabaseClient _client;

  PlaceConfirmationsRepository(this._client);

  Future<void> confirmStatus(String placeId, PlaceStatus status) async {
    final String confTypeStr;
    switch (status) {
      case PlaceStatus.buka:
        confTypeStr = 'masih_buka';
        break;
      case PlaceStatus.tutup:
        confTypeStr = 'tutup_sementara';
        break;
      case PlaceStatus.tidakDiketahui:
        confTypeStr = 'info_tidak_akurat';
        break;
    }
    
    // Ambil ID user jika sedang login, null jika guest
    final userId = _client.auth.currentUser?.id;
    if (userId == null) throw 'Silakan login terlebih dahulu untuk konfirmasi.';
    
    await _client.from('place_confirmations').insert({
      'place_id': placeId,
      'user_id': userId,
      'conf_type': confTypeStr,
    });
  }
}
