class CartItem {
  final String label;
  final double price;  // Correctly defined as double
  final int quantity;
  final String image;

  CartItem({
    required this.label,
    required this.price,
    required this.quantity,
    required this.image,
  });
}
