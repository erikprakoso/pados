import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:geolocator/geolocator.dart';
import '../../domain/place.dart';
import '../providers/places_provider.dart';
import '../../data/places_repository.dart';

class AddPlaceScreen extends ConsumerStatefulWidget {
  const AddPlaceScreen({super.key});

  @override
  ConsumerState<AddPlaceScreen> createState() => _AddPlaceScreenState();
}

class _AddPlaceScreenState extends ConsumerState<AddPlaceScreen> {
  final _formKey = GlobalKey<FormState>();
  String _name = '';
  Category? _category;
  String _address = '';
  String? _description;
  String? _phoneNumber;
  PlaceStatus _status = PlaceStatus.tidakDiketahui;

  double? _lat;
  double? _lng;
  bool _isLoadingLocation = false;
  bool _isLoading = false;

  Future<void> _pickLocation() async {
    setState(() => _isLoadingLocation = true);
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        throw 'GPS Anda mati. Silakan nyalakan fitur Lokasi (GPS) di HP Anda.';
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          throw 'Izin lokasi ditolak.';
        }
      }
      if (permission == LocationPermission.deniedForever) {
        throw 'Izin lokasi diblokir permanen. Buka pengaturan untuk mengaktifkan.';
      }

      Position? position = await Geolocator.getLastKnownPosition();

      try {
        position = await Geolocator.getCurrentPosition(
          locationSettings: const LocationSettings(
            accuracy: LocationAccuracy.high,
            timeLimit: Duration(seconds: 10),
          ),
        );
      } catch (e) {
        if (position == null) {
          throw 'Sinyal GPS lemah atau tidak tersedia. Coba di luar ruangan.';
        }
      }

      if (position != null) {
        setState(() {
          _lat = position!.latitude;
          _lng = position!.longitude;
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(e.toString()),
            backgroundColor: const Color(0xFFEF4444),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoadingLocation = false);
    }
  }

  void _submit() async {
    if (!_formKey.currentState!.validate()) return;
    if (_category == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Silakan pilih kategori'),
          backgroundColor: const Color(0xFFEF4444),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
      return;
    }
    _formKey.currentState!.save();

    setState(() => _isLoading = true);
    try {
      await ref.read(placesRepositoryProvider).addPlace(
        name: _name,
        category: _category!,
        address: _address,
        description: _description,
        phoneNumber: _phoneNumber,
        status: _status,
        lat: _lat,
        lng: _lng,
      );

      ref.invalidate(placesListProvider);

      if (mounted) {
        context.pop();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Tempat berhasil ditambahkan'),
            backgroundColor: const Color(0xFF111111),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: $e'),
            backgroundColor: const Color(0xFFEF4444),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // ── Top bar ──
            Padding(
              padding: const EdgeInsets.fromLTRB(28, 12, 28, 0),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => context.pop(),
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF5F5F5),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(Icons.arrow_back_rounded, color: Color(0xFF555555), size: 20),
                    ),
                  ),
                  const Spacer(),
                  Text(
                    'Tambah Tempat',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF111111),
                      fontSize: 16,
                    ),
                  ),
                  const Spacer(),
                  const SizedBox(width: 44),
                ],
              ),
            ),

            const SizedBox(height: 8),
            const Divider(color: Color(0xFFF0F0F0), height: 1, thickness: 1),

            // ── Form ──
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(28, 28, 28, 40),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildLabel('Nama Tempat'),
                      const SizedBox(height: 8),
                      _buildTextField(
                        hint: 'contoh: Warung Soto Pak Joko',
                        validator: (val) => val == null || val.isEmpty ? 'Wajib diisi' : null,
                        onSaved: (val) => _name = val!,
                      ),

                      const SizedBox(height: 28),
                      _buildLabel('Kategori'),
                      const SizedBox(height: 12),
                      ref.watch(categoriesProvider).when(
                        data: (categories) {
                          return Wrap(
                            spacing: 10,
                            runSpacing: 10,
                            children: categories.map((cat) {
                              final isSelected = _category?.id == cat.id;
                              return GestureDetector(
                                onTap: () => setState(() => _category = cat),
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 200),
                                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                                  decoration: BoxDecoration(
                                    color: isSelected ? const Color(0xFF111111) : Colors.transparent,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: isSelected ? const Color(0xFF111111) : const Color(0xFFE5E5E5),
                                      width: 1,
                                    ),
                                  ),
                                  child: Text(
                                    cat.name,
                                    style: TextStyle(
                                      color: isSelected ? Colors.white : const Color(0xFF777777),
                                      fontWeight: FontWeight.w600,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),
                          );
                        },
                        loading: () => const CircularProgressIndicator(),
                        error: (err, stack) => Text('Gagal memuat kategori: $err', style: const TextStyle(color: Colors.red)),
                      ),

                      const SizedBox(height: 28),
                      _buildLabel('Alamat / Patokan'),
                      const SizedBox(height: 8),
                      _buildTextField(
                        hint: 'contoh: Depan masjid Al-Ikhlas, Jl. Merdeka',
                        maxLines: 2,
                        validator: (val) => val == null || val.isEmpty ? 'Wajib diisi' : null,
                        onSaved: (val) => _address = val!,
                      ),

                      // ── Location Picker ──
                      const SizedBox(height: 28),
                      _buildLabel('Lokasi di Peta', isOptional: true),
                      const SizedBox(height: 12),
                      GestureDetector(
                        onTap: _isLoadingLocation ? null : _pickLocation,
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF7F7F7),
                            borderRadius: BorderRadius.circular(16),
                            border: _lat != null
                                ? Border.all(color: const Color(0xFF111111), width: 1.5)
                                : null,
                          ),
                          child: _isLoadingLocation
                              ? const Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SizedBox(
                                      width: 18,
                                      height: 18,
                                      child: CircularProgressIndicator(strokeWidth: 2, color: Color(0xFF111111)),
                                    ),
                                    SizedBox(width: 12),
                                    Text(
                                      'Mendapatkan lokasi...',
                                      style: TextStyle(color: Color(0xFF999999), fontSize: 14),
                                    ),
                                  ],
                                )
                              : _lat != null
                                  ? Row(
                                      children: [
                                        Container(
                                          width: 40,
                                          height: 40,
                                          decoration: BoxDecoration(
                                            color: const Color(0xFF111111),
                                            borderRadius: BorderRadius.circular(12),
                                          ),
                                          child: const Icon(Icons.check_rounded, color: Colors.white, size: 20),
                                        ),
                                        const SizedBox(width: 14),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              const Text(
                                                'Lokasi ditandai',
                                                style: TextStyle(
                                                  fontWeight: FontWeight.w600,
                                                  color: Color(0xFF111111),
                                                  fontSize: 14,
                                                ),
                                              ),
                                              const SizedBox(height: 2),
                                              Text(
                                                '${_lat!.toStringAsFixed(6)}, ${_lng!.toStringAsFixed(6)}',
                                                style: const TextStyle(
                                                  color: Color(0xFF999999),
                                                  fontSize: 12,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        const Icon(Icons.refresh_rounded, color: Color(0xFF999999), size: 20),
                                      ],
                                    )
                                  : const Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Icon(Icons.my_location_rounded, color: Color(0xFF999999), size: 20),
                                        SizedBox(width: 10),
                                        Text(
                                          'Tandai lokasi saya saat ini',
                                          style: TextStyle(
                                            color: Color(0xFF999999),
                                            fontWeight: FontWeight.w500,
                                            fontSize: 14,
                                          ),
                                        ),
                                      ],
                                    ),
                        ),
                      ),

                      const SizedBox(height: 28),
                      _buildLabel('Deskripsi', isOptional: true),
                      const SizedBox(height: 8),
                      _buildTextField(
                        hint: 'Ceritakan sedikit tentang tempat ini',
                        maxLines: 3,
                        onSaved: (val) => _description = val,
                      ),

                      const SizedBox(height: 28),
                      _buildLabel('Nomor Telepon', isOptional: true),
                      const SizedBox(height: 8),
                      _buildTextField(
                        hint: '08xx xxxx xxxx',
                        keyboardType: TextInputType.phone,
                        onSaved: (val) => _phoneNumber = val,
                      ),

                      const SizedBox(height: 28),
                      _buildLabel('Status Saat Ini'),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          _buildStatusOption('Buka', PlaceStatus.buka, const Color(0xFF22C55E)),
                          const SizedBox(width: 10),
                          _buildStatusOption('Tutup', PlaceStatus.tutup, const Color(0xFFEF4444)),
                          const SizedBox(width: 10),
                          _buildStatusOption('Tidak Tahu', PlaceStatus.tidakDiketahui, const Color(0xFFAAAAAA)),
                        ],
                      ),

                      const SizedBox(height: 44),

                      // ── Submit ──
                      GestureDetector(
                        onTap: _isLoading ? null : _submit,
                        child: Container(
                          width: double.infinity,
                          height: 56,
                          decoration: BoxDecoration(
                            color: const Color(0xFF111111),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Center(
                            child: _isLoading
                                ? const SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                                  )
                                : const Text(
                                    'Simpan Tempat',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 15,
                                    ),
                                  ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Helpers ──

  Widget _buildLabel(String text, {bool isOptional = false}) {
    return Row(
      children: [
        Text(
          text,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: Color(0xFF111111),
            fontSize: 14,
          ),
        ),
        if (isOptional) ...[
          const SizedBox(width: 6),
          const Text(
            'opsional',
            style: TextStyle(color: Color(0xFFBBBBBB), fontSize: 12),
          ),
        ],
      ],
    );
  }

  Widget _buildTextField({
    required String hint,
    int maxLines = 1,
    TextInputType? keyboardType,
    FormFieldValidator<String>? validator,
    FormFieldSetter<String>? onSaved,
  }) {
    return TextFormField(
      maxLines: maxLines,
      keyboardType: keyboardType,
      validator: validator,
      onSaved: onSaved,
      style: const TextStyle(fontSize: 15, color: Color(0xFF111111)),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Color(0xFFBBBBBB), fontSize: 14),
        filled: true,
        fillColor: const Color(0xFFF7F7F7),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFF111111), width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFEF4444), width: 1),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      ),
    );
  }



  Widget _buildStatusOption(String label, PlaceStatus value, Color dotColor) {
    final isSelected = _status == value;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _status = value),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: 44,
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFFF7F7F7) : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected ? const Color(0xFF111111) : const Color(0xFFE5E5E5),
              width: isSelected ? 1.5 : 1,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 7,
                height: 7,
                decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle),
              ),
              const SizedBox(width: 8),
              Text(
                label,
                style: TextStyle(
                  color: isSelected ? const Color(0xFF111111) : const Color(0xFF999999),
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
