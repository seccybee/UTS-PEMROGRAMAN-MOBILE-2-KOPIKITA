class Drink {
  final String id;
  final String name;
  final String category;
  final String description;
  final int price;
  final String image;

  const Drink({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.price,
    required this.image,
  });

  String get priceLabel {
    final thousands = price ~/ 1000;
    final remainder = (price % 1000).toString().padLeft(3, '0');
    return 'Rp$thousands.$remainder';
  }
}
