import '../models/cart_item_model.dart';
import '../models/product_model.dart';

class CartRepository {
  static final CartRepository _instance = CartRepository._internal();
  factory CartRepository() => _instance;
  CartRepository._internal();

  final List<CartItemModel> _cartItems = [];

  List<CartItemModel> getCartItems() => List.unmodifiable(_cartItems);

  void addToCart(ProductModel product, {int quantity = 1}) {
    final existingItemIndex = _cartItems.indexWhere(
      (item) => item.product.id == product.id,
    );

    if (existingItemIndex != -1) {
      final existingItem = _cartItems[existingItemIndex];
      _cartItems[existingItemIndex] = existingItem.copyWith(
        quantity: existingItem.quantity + quantity,
      );
    } else {
      _cartItems.add(CartItemModel(
        product: product,
        quantity: quantity,
      ));
    }
  }

  void removeFromCart(int productId) {
    _cartItems.removeWhere((item) => item.product.id == productId);
  }

  void updateQuantity(int productId, int quantity) {
    if (quantity <= 0) {
      removeFromCart(productId);
      return;
    }

    final itemIndex = _cartItems.indexWhere(
      (item) => item.product.id == productId,
    );

    if (itemIndex != -1) {
      _cartItems[itemIndex] = _cartItems[itemIndex].copyWith(
        quantity: quantity,
      );
    }
  }

  void clearCart() {
    _cartItems.clear();
  }

  int get totalItems => _cartItems.fold(0, (sum, item) => sum + item.quantity);

  double get totalPrice => _cartItems.fold(
        0.0,
        (sum, item) => sum + item.totalPrice,
      );

  bool isInCart(int productId) {
    return _cartItems.any((item) => item.product.id == productId);
  }

  int getQuantity(int productId) {
    final item = _cartItems.firstWhere(
      (item) => item.product.id == productId,
      orElse: () => CartItemModel(
        product: ProductModel(
          id: 0,
          name: '',
          description: '',
          price: 0,
          imageUrl: '',
          category: '',
          stock: 0,
        ),
        quantity: 0,
      ),
    );
    return item.quantity;
  }
}
