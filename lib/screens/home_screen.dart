import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/menu_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/drink_card.dart';
import '../widgets/hero_banner.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final menu = context.watch<MenuProvider>();
    final drinks = menu.visibleDrinks;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: CustomScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 17, 20, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 43, height: 43,
                              decoration: BoxDecoration(color: AppTheme.coffee,
                                borderRadius: BorderRadius.circular(15)),
                              child: const Icon(Icons.coffee_rounded, color: Colors.white),
                            ),
                            const SizedBox(width: 11),
                            const Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('KopiKita', style: TextStyle(fontSize: 26,
                                    height: 1.1, fontWeight: FontWeight.w800,
                                    color: AppTheme.ink, letterSpacing: -1)),
                                  SizedBox(height: 4),
                                  Text('Teman setiap tegukan.', style: TextStyle(
                                    fontSize: 12, color: AppTheme.muted)),
                                ],
                              ),
                            ),
                            Stack(
                              clipBehavior: Clip.none,
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    color: menu.favoritesOnly ? AppTheme.coffee : Colors.white,
                                    borderRadius: BorderRadius.circular(15),
                                    border: Border.all(color: AppTheme.border)),
                                  child: IconButton(
                                    tooltip: menu.favoritesOnly ? 'Tampilkan semua menu' : 'Lihat favorit',
                                    onPressed: menu.toggleFavoritesOnly,
                                    color: menu.favoritesOnly ? Colors.white : AppTheme.coffee,
                                    icon: Icon(menu.favoritesOnly ? Icons.favorite : Icons.favorite_border),
                                  ),
                                ),
                                if (menu.favoriteCount > 0)
                                  Positioned(right: -3, top: -4,
                                    child: IgnorePointer(child: Container(
                                      padding: const EdgeInsets.all(5),
                                      decoration: const BoxDecoration(color: Color(0xFFB34D47),
                                        shape: BoxShape.circle),
                                      child: Text('${menu.favoriteCount}', style: const TextStyle(
                                        fontSize: 10, color: Colors.white, fontWeight: FontWeight.bold)),
                                    )),
                                  ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        TextField(
                          controller: _searchController,
                          onChanged: menu.search,
                          textInputAction: TextInputAction.search,
                          decoration: InputDecoration(
                            hintText: 'Cari minuman favoritmu...',
                            hintStyle: const TextStyle(fontSize: 13, color: AppTheme.muted),
                            filled: true, fillColor: Colors.white,
                            prefixIcon: const Icon(Icons.search, color: AppTheme.coffee),
                            suffixIcon: _searchController.text.isEmpty ? null : IconButton(
                              tooltip: 'Hapus pencarian',
                              icon: const Icon(Icons.close),
                              onPressed: () { _searchController.clear(); menu.search(''); }),
                            contentPadding: const EdgeInsets.symmetric(vertical: 13, horizontal: 15),
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(17),
                              borderSide: const BorderSide(color: AppTheme.border)),
                            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(17),
                              borderSide: const BorderSide(color: AppTheme.border)),
                            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(17),
                              borderSide: const BorderSide(color: AppTheme.coffee, width: 1.5)),
                          ),
                        ),
                        const SizedBox(height: 17),
                        const HeroBanner(),
                        const SizedBox(height: 21),
                        const Text('Kategori', style: TextStyle(fontSize: 14,
                          fontWeight: FontWeight.w700, color: AppTheme.ink)),
                        const SizedBox(height: 7),
                        Wrap(
                          spacing: 8, runSpacing: 4,
                          children: MenuProvider.categories.map((category) {
                            final selected = menu.category == category;
                            return ChoiceChip(
                              label: Text(category), selected: selected,
                              showCheckmark: false,
                              selectedColor: AppTheme.coffee, backgroundColor: Colors.white,
                              side: BorderSide(color: selected ? AppTheme.coffee : AppTheme.border),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                              labelStyle: TextStyle(fontSize: 12, fontWeight: FontWeight.w600,
                                color: selected ? Colors.white : AppTheme.coffee),
                              onSelected: (_) => menu.selectCategory(category),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 15),
                        Row(
                          children: [
                            Expanded(child: Text(menu.favoritesOnly ? 'Menu Favorit' : 'Pilihan Menu',
                              style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w800,
                                color: AppTheme.ink, letterSpacing: -.4))),
                            Text('${drinks.length} minuman', style: const TextStyle(
                              fontSize: 12, color: AppTheme.muted)),
                          ],
                        ),
                        const SizedBox(height: 12),
                      ],
                    ),
                  ),
                ),
                if (drinks.isEmpty)
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(25, 25, 25, 40),
                      child: Column(children: [
                        const Icon(Icons.coffee_outlined, size: 48, color: AppTheme.coffee),
                        const SizedBox(height: 10),
                        const Text('Belum ada menu yang cocok.', style: TextStyle(
                          color: AppTheme.ink, fontWeight: FontWeight.w700)),
                        const SizedBox(height: 4),
                        const Text('Coba kata kunci atau kategori lain.',
                          textAlign: TextAlign.center, style: TextStyle(color: AppTheme.muted)),
                        TextButton(onPressed: () {
                          _searchController.clear(); menu.resetFilters();
                        }, child: const Text('Reset filter')),
                      ]),
                    ),
                  )
                else
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: LayoutBuilder(builder: (context, constraints) {
                        final columns = constraints.maxWidth >= 600 ? 3 :
                            (constraints.maxWidth < 270 ? 1 : 2);
                        return GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          padding: EdgeInsets.zero,
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: columns, mainAxisSpacing: 12,
                            crossAxisSpacing: 12, mainAxisExtent: 224),
                          itemCount: drinks.length,
                          itemBuilder: (context, index) {
                            final drink = drinks[index];
                            return DrinkCard(
                              key: ValueKey(drink.id), drink: drink,
                              favorite: menu.isFavorite(drink.id),
                              onFavorite: () => menu.toggleFavorite(drink.id),
                            );
                          },
                        );
                      }),
                    ),
                  ),
                const SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 25),
                    child: Text('KOPIKITA  •  EVERY SIP MATTERS', textAlign: TextAlign.center,
                      style: TextStyle(color: AppTheme.muted, fontSize: 10, letterSpacing: 1.2)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
