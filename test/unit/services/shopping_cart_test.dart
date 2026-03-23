import 'package:flutter_test/flutter_test.dart';
import 'package:f1utter12_1/models/product.dart';
import 'package:f1utter12_1/services/promo_code_repository.dart';
import 'package:f1utter12_1/services/shopping_cart.dart';
import 'package:mocktail/mocktail.dart';

class MockPromoCodeRepository extends Mock implements PromoCodeRepository {}

void main() {
  late ShoppingCart cart;
  late MockPromoCodeRepository mockPromoCodeRepository;
  late Product phone;
  late Product laptop;

  setUp(() {
    mockPromoCodeRepository = MockPromoCodeRepository();
    cart = ShoppingCart(promoCodeRepository: mockPromoCodeRepository);

    phone = const Product(
      id: '1',
      name: 'Phone',
      price: 1000,
      discountPercent: 10,
    );
    laptop = const Product(
      id: '2',
      name: 'Laptop',
      price: 2000,
      discountPercent: 0,
    );
  });

  group('ShoppingCart addItem', () {
    test('adds new item to cart', () {
      // Arrange
      expect(cart.items, isEmpty);

      // Act
      cart.addItem(phone, 2);

      // Assert
      expect(cart.items.length, 1);
      expect(cart.items.first.product, phone);
      expect(cart.items.first.quantity, 2);
    });

    test('increases quantity for existing item', () {
      // Arrange
      cart.addItem(phone, 1);

      // Act
      cart.addItem(phone, 3);

      // Assert
      expect(cart.items.length, 1);
      expect(cart.items.first.quantity, 4);
    });

    test('throws error when quantity equals zero', () {
      // Arrange
      final action = () => cart.addItem(phone, 0);

      // Act & Assert
      expect(action, throwsArgumentError);
    });

    test('throws error when quantity is negative', () {
      // Arrange
      final action = () => cart.addItem(phone, -1);

      // Act & Assert
      expect(action, throwsArgumentError);
    });
  });

  group('ShoppingCart removeItem', () {
    test('removes item by product id', () {
      // Arrange
      cart.addItem(phone, 1);
      cart.addItem(laptop, 1);

      // Act
      cart.removeItem('1');

      // Assert
      expect(cart.items.length, 1);
      expect(cart.items.first.product.id, '2');
    });

    test('does nothing when product id does not exist', () {
      // Arrange
      cart.addItem(phone, 1);

      // Act
      cart.removeItem('999');

      // Assert
      expect(cart.items.length, 1);
    });
  });

  group('ShoppingCart total', () {
    test('returns 0 for empty cart', () {
      // Arrange

      // Act
      final total = cart.total;

      // Assert
      expect(total, 0);
    });

    test('calculates total with product discounts', () {
      // Arrange
      cart.addItem(phone, 2); // 1000 - 10% = 900; 900 * 2 = 1800
      cart.addItem(laptop, 1); // 2000

      // Act
      final total = cart.total;

      // Assert
      expect(total, 3800);
    });
  });

  group('ShoppingCart applyPromoCode', () {
    test('applies 10 percent promo code', () {
      // Arrange
      cart.addItem(phone, 1); // 900
      when(() => mockPromoCodeRepository.getDiscount('PROMO10'))
          .thenReturn(10);

      // Act
      cart.applyPromoCode('PROMO10');

      // Assert
      expect(cart.promoDiscountPercent, 10);
      expect(cart.total, 810);
      verify(() => mockPromoCodeRepository.getDiscount('PROMO10')).called(1);
    });

    test('applies 20 percent promo code', () {
      // Arrange
      cart.addItem(laptop, 1);
      when(() => mockPromoCodeRepository.getDiscount('PROMO20'))
          .thenReturn(20);

      // Act
      cart.applyPromoCode('PROMO20');

      // Assert
      expect(cart.total, 1600);
      verify(() => mockPromoCodeRepository.getDiscount('PROMO20')).called(1);
    });

    test('applies 30 percent promo code', () {
      // Arrange
      cart.addItem(laptop, 1);
      when(() => mockPromoCodeRepository.getDiscount('PROMO30'))
          .thenReturn(30);

      // Act
      cart.applyPromoCode('PROMO30');

      // Assert
      expect(cart.total, 1400);
      verify(() => mockPromoCodeRepository.getDiscount('PROMO30')).called(1);
    });

    test('trims promo code before repository call', () {
      // Arrange
      when(() => mockPromoCodeRepository.getDiscount('PROMO10'))
          .thenReturn(10);

      // Act
      cart.applyPromoCode('  PROMO10  ');

      // Assert
      expect(cart.appliedPromoCode, 'PROMO10');
      verify(() => mockPromoCodeRepository.getDiscount('PROMO10')).called(1);
    });

    test('throws error for unknown promo code', () {
      // Arrange
      when(() => mockPromoCodeRepository.getDiscount('UNKNOWN'))
          .thenReturn(0);
      final action = () => cart.applyPromoCode('UNKNOWN');

      // Act & Assert
      expect(action, throwsArgumentError);
      verify(() => mockPromoCodeRepository.getDiscount('UNKNOWN')).called(1);
    });
  });
}
