import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'dart:ui';
import '../providers/places_provider.dart';
import '../../domain/place.dart';
import '../../../auth/data/auth_repository.dart';
import '../widgets/category_chip.dart';
import '../widgets/place_row.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final placesAsyncValue = ref.watch(placesListProvider);
    final selectedCategory = ref.watch(selectedCategoryProvider);
    final authState = ref.watch(authStateProvider);
    final user = authState.value?.session?.user;
    final isLoggedIn = user != null;
    final avatarUrl = user?.userMetadata?['avatar_url'] as String?;

    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          // ── Header ──
          SliverToBoxAdapter(
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(28, 20, 28, 0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Text(
                        'Pados.',
                        style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                          fontWeight: FontWeight.w900,
                          color: const Color(0xFF111111),
                          letterSpacing: -1.5,
                          fontSize: 32,
                        ),
                      ),
                    ),
                    if (isLoggedIn) ...[
                      GestureDetector(
                        onTap: () => context.push('/add-place'),
                        child: Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: const Color(0xFF111111),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: const Icon(Icons.add_rounded, color: Colors.white, size: 22),
                        ),
                      ),
                      const SizedBox(width: 12),
                    ],
                    GestureDetector(
                      onTap: () {
                        if (isLoggedIn) {
                          showModalBottomSheet(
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
                                  Text(
                                    user.userMetadata?['full_name'] ?? 'Profil',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFF111111),
                                      fontSize: 18,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    user.email ?? '',
                                    style: const TextStyle(color: Color(0xFF999999), fontSize: 14),
                                  ),
                                  const SizedBox(height: 24),
                                  GestureDetector(
                                    onTap: () async {
                                      Navigator.pop(context);
                                      await ref.read(authRepositoryProvider).signOut();
                                    },
                                    child: Container(
                                      height: 56,
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFFEE2E2),
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: const Center(
                                        child: Text(
                                          'Keluar Akun',
                                          style: TextStyle(
                                            color: Color(0xFFEF4444),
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
                          );
                        } else {
                          context.push('/login');
                        }
                      },
                      child: Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: const Color(0xFFF5F5F5),
                          borderRadius: BorderRadius.circular(14),
                          image: avatarUrl != null
                              ? DecorationImage(
                                  image: NetworkImage(avatarUrl),
                                  fit: BoxFit.cover,
                                )
                              : null,
                        ),
                        child: avatarUrl == null
                            ? const Icon(Icons.person_outline_rounded, color: Color(0xFF555555), size: 22)
                            : null,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // ── Search ──
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(28, 28, 28, 0),
              child: Container(
                height: 52,
                decoration: BoxDecoration(
                  color: const Color(0xFFF7F7F7),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: TextField(
                  style: const TextStyle(fontSize: 15, color: Color(0xFF111111)),
                  decoration: const InputDecoration(
                    hintText: 'Cari tempat...',
                    hintStyle: TextStyle(color: Color(0xFFAAAAAA), fontWeight: FontWeight.w400, fontSize: 15),
                    prefixIcon: Padding(
                      padding: EdgeInsets.only(left: 16, right: 12),
                      child: Icon(Icons.search_rounded, color: Color(0xFFAAAAAA), size: 22),
                    ),
                    prefixIconConstraints: BoxConstraints(minWidth: 0, minHeight: 0),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 16),
                  ),
                  onChanged: (value) => ref.read(searchQueryProvider.notifier).updateQuery(value),
                ),
              ),
            ),
          ),

          // ── Categories ──
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.only(top: 24),
              child: SizedBox(
                height: 40,
                child: ref.watch(categoriesProvider).when(
                  data: (categories) {
                    return ListView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      children: [
                        CategoryChip(
                          label: 'Semua',
                          isSelected: selectedCategory == null,
                          onTap: () => ref.read(selectedCategoryProvider.notifier).updateCategory(null),
                        ),
                        ...categories.map((cat) => CategoryChip(
                          label: cat.name,
                          isSelected: selectedCategory?.id == cat.id,
                          onTap: () => ref.read(selectedCategoryProvider.notifier).updateCategory(cat),
                        )),
                      ],
                    );
                  },
                  loading: () => const Center(child: CircularProgressIndicator()),
                  error: (err, stack) => Center(child: Text('Gagal memuat kategori: $err')),
                ),
              ),
            ),
          ),

          // ── Section Title ──
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(28, 36, 28, 4),
              child: Text(
                'Sekitar Anda',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: const Color(0xFF999999),
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.5,
                  fontSize: 11,
                ),
              ),
            ),
          ),

          // ── Divider ──
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 28),
              child: Divider(color: Color(0xFFF0F0F0), height: 24, thickness: 1),
            ),
          ),

          // ── List ──
          placesAsyncValue.when(
            data: (places) {
              if (places.isEmpty) {
                return SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 80),
                    child: Center(
                      child: Column(
                        children: [
                          Container(
                            width: 64,
                            height: 64,
                            decoration: BoxDecoration(
                              color: const Color(0xFFF5F5F5),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Icon(Icons.explore_off_rounded, size: 28, color: Color(0xFFCCCCCC)),
                          ),
                          const SizedBox(height: 20),
                          const Text(
                            'Belum ada tempat',
                            style: TextStyle(color: Color(0xFF999999), fontWeight: FontWeight.w500, fontSize: 15),
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            'Jadilah yang pertama menambahkan.',
                            style: TextStyle(color: Color(0xFFBBBBBB), fontSize: 13),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }
              return SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) => PlaceRow(place: places[index]),
                  childCount: places.length,
                ),
              );
            },
            loading: () => const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 60),
                child: Center(child: CircularProgressIndicator(strokeWidth: 2, color: Color(0xFF111111))),
              ),
            ),
            error: (err, stack) => SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(40),
                child: Center(child: Text('Error: $err', style: const TextStyle(color: Color(0xFF999999)))),
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 100)),
        ],
      ),
    );
  }
}

