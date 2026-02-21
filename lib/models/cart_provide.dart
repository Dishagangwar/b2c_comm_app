import 'cart_item.dart';

class CartProvider {
  // Singleton instance
  static final CartProvider _instance = CartProvider._internal();
  factory CartProvider() => _instance;
  CartProvider._internal();

  // The cart list
  final List<CartItem> _cartItems = [];

  List<CartItem> get cartItems => _cartItems;

  void addItem(CartItem item) {
    // If item already exists, increase quantity
    final index = _cartItems.indexWhere((e) => e.name == item.name);
    if (index >= 0) {
      _cartItems[index].quantity += item.quantity;
    } else {
      _cartItems.add(item);
    }
  }

  void removeItem(CartItem item) {
    _cartItems.remove(item);
  }

  double get totalAmount =>
      _cartItems.fold(0, (sum, item) => sum + item.total);

  void clearCart() {
    _cartItems.clear();
  }
}