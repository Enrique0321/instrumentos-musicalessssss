import 'package:flutter/foundation.dart';
import 'cart_item.dart';

class CartProvider with ChangeNotifier {
  List<CartItem> _items = [];

  List<CartItem> get items => _items;

  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);

  double get totalPrice {
    return _items.fold(0.0, (sum, item) => sum + item.total);
  }

  void addItem(String name, double price, String imagePath, String provider) {
    // Buscar si el item ya existe en el carrito
    final existingIndex = _items.indexWhere(
      (item) => item.name == name && item.provider == provider,
    );

    if (existingIndex >= 0) {
      // Si existe, incrementar la cantidad
      _items[existingIndex].quantity++;
    } else {
      // Si no existe, agregar nuevo item
      _items.add(CartItem(
        name: name,
        price: price,
        imagePath: imagePath,
        provider: provider,
        quantity: 1,
      ));
    }
    notifyListeners();
  }

  void removeItem(int index) {
    if (index >= 0 && index < _items.length) {
      _items.removeAt(index);
      notifyListeners();
    }
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}

