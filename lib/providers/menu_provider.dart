import 'package:flutter/foundation.dart';
import '../data/menu_data.dart';
import '../models/drink.dart';

class MenuProvider extends ChangeNotifier {
  static const categories = ['Semua', 'Coffee', 'Non-Coffee'];
  String _query = '';
  String _category = 'Semua';
  bool _favoritesOnly = false;
  final Set<String> _favorites = {};

  String get category => _category;
  bool get favoritesOnly => _favoritesOnly;
  int get favoriteCount => _favorites.length;
  bool isFavorite(String id) => _favorites.contains(id);

  List<Drink> get visibleDrinks => menuData.where((drink) {
        final categoryMatches = _category == 'Semua' || drink.category == _category;
        final queryMatches = drink.name.toLowerCase().contains(_query) ||
            drink.description.toLowerCase().contains(_query);
        final favoriteMatches = !_favoritesOnly || isFavorite(drink.id);
        return categoryMatches && queryMatches && favoriteMatches;
      }).toList();

  void search(String value) {
    _query = value.trim().toLowerCase();
    notifyListeners();
  }

  void selectCategory(String value) {
    if (!categories.contains(value)) return;
    _category = value;
    notifyListeners();
  }

  void toggleFavorite(String id) {
    if (!_favorites.add(id)) _favorites.remove(id);
    notifyListeners();
  }

  void toggleFavoritesOnly() {
    _favoritesOnly = !_favoritesOnly;
    notifyListeners();
  }

  void resetFilters() {
    _query = '';
    _category = 'Semua';
    _favoritesOnly = false;
    notifyListeners();
  }
}
