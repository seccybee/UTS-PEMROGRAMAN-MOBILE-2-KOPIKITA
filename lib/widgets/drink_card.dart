import 'package:flutter/material.dart';
import '../models/drink.dart';
import '../theme/app_theme.dart';

class DrinkCard extends StatelessWidget {
  final Drink drink;
  final bool favorite;
  final VoidCallback onFavorite;

  const DrinkCard({super.key, required this.drink, required this.favorite,
    required this.onFavorite});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      color: Colors.white,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(color: AppTheme.border),
      ),
      child: Padding(
        padding: const EdgeInsets.all(9),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(13),
                    child: Image.asset(drink.image, fit: BoxFit.cover,
                      semanticLabel: drink.name),
                  ),
                  Positioned(
                    top: 5, right: 5,
                    child: Material(
                      color: AppTheme.cream,
                      shape: const CircleBorder(),
                      child: IconButton(
                        tooltip: favorite ? 'Hapus ${drink.name} dari favorit'
                            : 'Tambahkan ${drink.name} ke favorit',
                        iconSize: 20,
                        color: favorite ? const Color(0xFFB34D47) : AppTheme.coffee,
                        icon: Icon(favorite ? Icons.favorite : Icons.favorite_border),
                        onPressed: onFavorite,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(4, 9, 4, 3),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(drink.name, maxLines: 1, overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700,
                      color: AppTheme.ink)),
                  const SizedBox(height: 3),
                  Text(drink.description, maxLines: 1, overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 11, color: AppTheme.muted)),
                  const SizedBox(height: 7),
                  Text(drink.priceLabel, style: const TextStyle(fontSize: 15,
                    color: AppTheme.coffee, fontWeight: FontWeight.w800)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
