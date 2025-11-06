class CartItem {
  final String name;
  final double price;
  final String imagePath;
  final String provider;
  int quantity;

  CartItem({
    required this.name,
    required this.price,
    required this.imagePath,
    required this.provider,
    this.quantity = 1,
  });

  double get total => price * quantity;
}

