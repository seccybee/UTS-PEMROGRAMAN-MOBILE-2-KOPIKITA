import 'package:flutter_test/flutter_test.dart';
import 'package:kopikita/providers/menu_provider.dart';

void main() {
  test('Data awal, pencarian, dan reset', () {
    final menu = MenuProvider();
    expect(menu.visibleDrinks.length, 6);
    menu.search('MATCHA');
    expect(menu.visibleDrinks.single.id, 'matcha');
    menu.resetFilters();
    expect(menu.visibleDrinks.length, 6);
    menu.dispose();
  });

  test('Kategori dan favorit dapat digabungkan', () {
    final menu = MenuProvider();
    menu.selectCategory('Non-Coffee');
    expect(menu.visibleDrinks.length, 2);
    menu.toggleFavorite('matcha');
    menu.toggleFavoritesOnly();
    expect(menu.visibleDrinks.single.id, 'matcha');
    menu.toggleFavorite('matcha');
    expect(menu.visibleDrinks, isEmpty);
    menu.dispose();
  });
}
