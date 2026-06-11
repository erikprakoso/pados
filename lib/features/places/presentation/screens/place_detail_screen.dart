import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:timeago/timeago.dart' as timeago;
import '../../domain/place.dart';
import '../providers/places_provider.dart';
import '../../data/place_confirmations_repository.dart';

class PlaceDetailScreen extends ConsumerWidget {
  final Place place;

  const PlaceDetailScreen({super.key, required this.place});

  Future<void> _openMaps() async {
    final query = place.lat != null && place.lng != null
        ? '${place.lat},${place.lng}'
        : Uri.encodeComponent(place.address);
    final url = Uri.parse('https://www.google.com/maps/search/?api=1&query=$query');

    try {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } catch (e) {
      // Ignore if cannot launch
    }
  }

  Future<void> _callPhone(BuildContext context) async {
    if (place.phoneNumber == null || place.phoneNumber!.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Nomor telepon tidak tersedia'),
          backgroundColor: const Color(0xFF111111),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
      return;
    }
    final url = Uri.parse('tel:${place.phoneNumber}');
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    }
  }

  Future<void> _showConfirmationDialog(BuildContext context, WidgetRef ref) async {
    final status = await showModalBottomSheet<PlaceStatus>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        padding: const EdgeInsets.fromLTRB(28, 24, 28, 40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: const Color(0xFFE5E5E5),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Konfirmasi Status',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                color: Color(0xFF111111),
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Apakah tempat ini sedang buka atau tutup saat ini?',
              style: TextStyle(color: Color(0xFF999999), fontSize: 14),
            ),
            const SizedBox(height: 24),
            _buildStatusButton(context, 'Buka', PlaceStatus.buka, const Color(0xFF22C55E)),
            const SizedBox(height: 10),
            _buildStatusButton(context, 'Tutup', PlaceStatus.tutup, const Color(0xFFEF4444)),
            const SizedBox(height: 10),
            _buildStatusButton(context, 'Tidak Tahu', PlaceStatus.tidakDiketahui, const Color(0xFFAAAAAA)),
          ],
        ),
      ),
    );

    if (status != null && context.mounted) {
      try {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (_) => const Center(
            child: CircularProgressIndicator(strokeWidth: 2, color: Color(0xFF111111)),
          ),
        );

        await ref.read(placeConfirmationsRepositoryProvider).confirmStatus(place.id, status);

        if (context.mounted) {
          Navigator.pop(context); // Close loading
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Text('Terima kasih atas konfirmasi Anda!'),
              backgroundColor: const Color(0xFF111111),
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
          );
          ref.invalidate(placesListProvider);
          context.pop();
        }
      } catch (e) {
        if (context.mounted) {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Gagal mengirim: $e'),
              backgroundColor: const Color(0xFFEF4444),
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
          );
        }
      }
    }
  }

  Widget _buildStatusButton(BuildContext context, String label, PlaceStatus status, Color dotColor) {
    return GestureDetector(
      onTap: () => Navigator.pop(context, status),
      child: Container(
        width: double.infinity,
        height: 52,
        decoration: BoxDecoration(
          color: const Color(0xFFF7F7F7),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle),
            ),
            const SizedBox(width: 10),
            Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: Color(0xFF111111),
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
                  _StatusPill(status: place.currentStatus),
                ],
              ),
            ),

            const SizedBox(height: 8),
            const Divider(color: Color(0xFFF0F0F0), height: 1, thickness: 1),

            // ── Content ──
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(28, 32, 28, 40),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Name
                    Text(
                      place.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF111111),
                        fontSize: 28,
                        letterSpacing: -0.5,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      place.category.name,
                      style: const TextStyle(
                        color: Color(0xFF999999),
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                        letterSpacing: 0.5,
                      ),
                    ),

                    if (place.description != null && place.description!.isNotEmpty) ...[
                      const SizedBox(height: 24),
                      Text(
                        place.description!,
                        style: const TextStyle(
                          color: Color(0xFF666666),
                          fontSize: 15,
                          height: 1.6,
                        ),
                      ),
                    ],

                    const SizedBox(height: 32),
                    const Divider(color: Color(0xFFF0F0F0), height: 1, thickness: 1),
                    const SizedBox(height: 32),

                    // Address
                    _buildInfoRow(
                      icon: Icons.location_on_outlined,
                      label: 'Alamat',
                      value: place.address,
                    ),

                    if (place.phoneNumber != null && place.phoneNumber!.isNotEmpty) ...[
                      const SizedBox(height: 24),
                      _buildInfoRow(
                        icon: Icons.phone_outlined,
                        label: 'Telepon',
                        value: place.phoneNumber!,
                      ),
                    ],

                    if (place.statusUpdatedAt != null) ...[
                      const SizedBox(height: 24),
                      _buildInfoRow(
                        icon: Icons.schedule_outlined,
                        label: 'Diperbarui',
                        value: timeago.format(place.statusUpdatedAt!, locale: 'id'),
                      ),
                    ],

                    const SizedBox(height: 32),

                    // ── Action Buttons Row ──
                    Row(
                      children: [
                        // Call button
                        Expanded(
                          child: GestureDetector(
                            onTap: () => _callPhone(context),
                            child: Container(
                              height: 56,
                              decoration: BoxDecoration(
                                color: const Color(0xFFF7F7F7),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.phone_outlined,
                                    color: place.phoneNumber != null && place.phoneNumber!.isNotEmpty
                                        ? const Color(0xFF111111)
                                        : const Color(0xFFCCCCCC),
                                    size: 22,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Telepon',
                                    style: TextStyle(
                                      color: place.phoneNumber != null && place.phoneNumber!.isNotEmpty
                                          ? const Color(0xFF555555)
                                          : const Color(0xFFCCCCCC),
                                      fontWeight: FontWeight.w600,
                                      fontSize: 11,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(width: 12),

                        // Route button
                        Expanded(
                          child: GestureDetector(
                            onTap: _openMaps,
                            child: Container(
                              height: 56,
                              decoration: BoxDecoration(
                                color: const Color(0xFF111111),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: const Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.directions_rounded, color: Colors.white, size: 22),
                                  SizedBox(height: 4),
                                  Text(
                                    'Rute',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 11,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    // Confirm button
                    GestureDetector(
                      onTap: () => _showConfirmationDialog(context, ref),
                      child: Container(
                        width: double.infinity,
                        height: 52,
                        decoration: BoxDecoration(
                          color: Colors.transparent,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: const Color(0xFFE5E5E5), width: 1),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.verified_outlined, color: Color(0xFF555555), size: 18),
                            SizedBox(width: 8),
                            Text(
                              'Konfirmasi Info Ini',
                              style: TextStyle(
                                color: Color(0xFF555555),
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow({required IconData icon, required String label, required String value}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: const Color(0xFFF7F7F7),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: const Color(0xFF999999), size: 20),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  color: Color(0xFFAAAAAA),
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  color: Color(0xFF111111),
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }


}

class _StatusPill extends StatelessWidget {
  final PlaceStatus status;

  const _StatusPill({required this.status});

  @override
  Widget build(BuildContext context) {
    Color dotColor;
    String text;

    switch (status) {
      case PlaceStatus.buka:
        dotColor = const Color(0xFF22C55E);
        text = 'Buka';
        break;
      case PlaceStatus.tutup:
        dotColor = const Color(0xFFEF4444);
        text = 'Tutup';
        break;
      case PlaceStatus.tidakDiketahui:
        dotColor = const Color(0xFFD4D4D4);
        text = 'Tidak diketahui';
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F7F7),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 7,
            height: 7,
            decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle),
          ),
          const SizedBox(width: 8),
          Text(
            text,
            style: const TextStyle(
              color: Color(0xFF555555),
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
