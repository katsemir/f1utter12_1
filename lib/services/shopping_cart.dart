import 'package:collection/collection.dart';
import 'package:f1utter12_1/models/product.dart';
import 'package:f1utter12_1/services/promo_code_repository.dart';

class CartItem {
  final Product product;
  final int quantity;

  const CartItem({required this.product, required this.quantity});

  double get subtotal => product.discountedPrice * quantity;
}

class ShoppingCart {
  ShoppingCart({required PromoCodeRepository promoCodeRepository})
      : _promoCodeRepository = promoCodeRepository;

  final PromoCodeRepository _promoCodeRepository;
  final List<CartItem> _items = [];
  double _promoDiscountPercent = 0;
  String? _appliedPromoCode;

  List<CartItem> get items => List.unmodifiable(_items);
  String? get appliedPromoCode => _appliedPromoCode;
  double get promoDiscountPercent => _promoDiscountPercent;

  void addItem(Product product, int quantity) {
    if (quantity <= 0) {
      throw ArgumentError('Quantity must be greater than zero');
    }

    final existingIndex =
        _items.indexWhere((item) => item.product.id == product.id);

    if (existingIndex == -1) {
      _items.add(CartItem(product: product, quantity: quantity));
    } else {
      final existingItem = _items[existingIndex];
      _items[existingIndex] = CartItem(
        product: existingItem.product,
        quantity: existingItem.quantity + quantity,
      );
    }
  }

  void removeItem(String productId) {
    _items.removeWhere((item) => item.product.id == productId);
  }

  double get subtotal => _items.fold(0, (sum, item) => sum + item.subtotal);

  double get total => subtotal * (1 - _promoDiscountPercent / 100);

  void applyPromoCode(String code) {
    final normalizedCode = code.trim();
    final discount = _promoCodeRepository.getDiscount(normalizedCode);

    if (discount <= 0) {
      throw ArgumentError('Promo code does not exist');
    }

    _promoDiscountPercent = discount;
    _appliedPromoCode = normalizedCode;
  }

  CartItem? getItemByProductId(String productId) {
    return _items.firstWhereOrNull((item) => item.product.id == productId);
  }

  void clear() {
    _items.clear();
    _promoDiscountPercent = 0;
    _appliedPromoCode = null;
  }
}
