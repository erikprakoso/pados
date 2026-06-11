import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../domain/place.dart';

class PlaceRow extends StatelessWidget {
  final Place place;

  const PlaceRow({super.key, required this.place});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      child: InkWell(
        onTap: () => context.push('/place', extra: place),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 18),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Icon container
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: const Color(0xFFF7F7F7),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  _categoryIcon(place.category),
                  color: const Color(0xFF888888),
                  size: 22,
                ),
              ),
              const SizedBox(width: 16),

              // Text content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      place.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF111111),
                        fontSize: 16,
                        height: 1.2,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 5),
                    Text(
                      place.address,
                      style: const TextStyle(
                        color: Color(0xFF999999),
                        fontSize: 13,
                        height: 1.3,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),

              // Status pill
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: StatusDot(status: place.currentStatus),
              ),
            ],
          ),
        ),
      ),
    );
  }

  IconData _categoryIcon(Category category) {
    switch (category.name) {
      case 'Makanan':
      case 'Minuman':
        return Icons.restaurant_outlined;
      case 'Bengkel':
        return Icons.build_outlined;
      case 'Apotek':
        return Icons.local_pharmacy_outlined;
      case 'Minimarket':
        return Icons.storefront_outlined;
      case 'Fotokopi':
        return Icons.print_outlined;
      case 'Laundry':
        return Icons.local_laundry_service_outlined;
      default:
        return Icons.storefront_outlined;
    }
  }
}

class StatusDot extends StatelessWidget {
  final PlaceStatus status;

  const StatusDot({super.key, required this.status});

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
        text = '—';
        break;
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 7,
          height: 7,
          decoration: BoxDecoration(
            color: dotColor,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 6),
        Text(
          text,
          style: const TextStyle(
            color: Color(0xFF999999),
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
