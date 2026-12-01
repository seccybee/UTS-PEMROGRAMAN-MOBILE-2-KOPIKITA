import '../models/drink.dart';

// Seluruh data menu bersifat dummy, tanpa API atau database.
const menuData = <Drink>[
  Drink(id: 'latte', name: 'Caffè Latte', category: 'Coffee',
      description: 'Espresso & susu', price: 22000, image: 'assets/images/latte.png'),
  Drink(id: 'americano', name: 'Iced Americano', category: 'Coffee',
      description: 'Espresso & es', price: 18000, image: 'assets/images/americano.png'),
  Drink(id: 'cappuccino', name: 'Cappuccino', category: 'Coffee',
      description: 'Kopi & foam susu', price: 25000, image: 'assets/images/cappuccino.png'),
  Drink(id: 'matcha', name: 'Matcha Latte', category: 'Non-Coffee',
      description: 'Matcha & susu', price: 24000, image: 'assets/images/matcha.png'),
  Drink(id: 'chocolate', name: 'Iced Chocolate', category: 'Non-Coffee',
      description: 'Cokelat & susu', price: 23000, image: 'assets/images/chocolate.png'),
  Drink(id: 'caramel', name: 'Caramel Latte', category: 'Coffee',
      description: 'Kopi & karamel', price: 28000, image: 'assets/images/caramel.png'),
];
