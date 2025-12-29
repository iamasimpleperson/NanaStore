import 'package:nana_gaming_store/module/cartItem.dart';

class CartService {
  static final CartService _instance = CartService._internal();
  factory CartService() => _instance;

  CartService._internal();

  final List<CartItem> _items = [
  ];

  List<CartItem> get items => _items;

  void addToCart(CartItem item) {
    _items.add(item);
  }

  void removeFromCart(CartItem item) {
    _items.remove(item);
  }

  void clearCart() {
    _items.clear();
  }
}
