import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/place.dart';
import '../../data/places_repository.dart';

class SearchQueryNotifier extends Notifier<String> {
  @override
  String build() => '';
  void updateQuery(String value) => state = value;
}

final searchQueryProvider = NotifierProvider<SearchQueryNotifier, String>(() => SearchQueryNotifier());

class SelectedCategoryNotifier extends Notifier<Category?> {
  @override
  Category? build() => null;
  void updateCategory(Category? value) => state = value;
}

final selectedCategoryProvider = NotifierProvider<SelectedCategoryNotifier, Category?>(() => SelectedCategoryNotifier());

final categoriesProvider = FutureProvider<List<Category>>((ref) async {
  final repository = ref.watch(placesRepositoryProvider);
  return repository.getCategories();
});

final placesListProvider = FutureProvider<List<Place>>((ref) async {
  final query = ref.watch(searchQueryProvider);
  final category = ref.watch(selectedCategoryProvider);
  final repository = ref.watch(placesRepositoryProvider);
  
  return repository.searchPlaces(query: query, category: category);
});
