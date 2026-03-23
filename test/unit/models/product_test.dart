import 'package:flutter_test/flutter_test.dart';
import 'package:f1utter12_1/models/product.dart';

void main() {
  group('Product model', () {
    test('fromJson creates Product correctly', () {
      // Arrange
      final json = {
        'id': '1',
        'name': 'Phone',
        'price': 1000,
        'discountPercent': 10,
      };

      // Act
      final product = Product.fromJson(json);

      // Assert
      expect(product.id, '1');
      expect(product.name, 'Phone');
      expect(product.price, 1000);
      expect(product.discountPercent, 10);
    });

    test('toJson returns correct map', () {
      // Arrange
      const product = Product(
        id: '1',
        name: 'Phone',
        price: 1000,
        discountPercent: 10,
      );

      // Act
      final json = product.toJson();

      // Assert
      expect(json, {
        'id': '1',
        'name': 'Phone',
        'price': 1000.0,
        'discountPercent': 10.0,
      });
    });

    test('discountedPrice returns discounted price', () {
      // Arrange
      const product = Product(
        id: '1',
        name: 'Phone',
        price: 1000,
        discountPercent: 25,
      );

      // Act
      final discountedPrice = product.discountedPrice;

      // Assert
      expect(discountedPrice, 750);
    });

    test('copyWith changes only provided fields', () {
      // Arrange
      const product = Product(
        id: '1',
        name: 'Phone',
        price: 1000,
        discountPercent: 10,
      );

      // Act
      final updatedProduct = product.copyWith(name: 'Laptop', price: 2000);

      // Assert
      expect(updatedProduct.id, '1');
      expect(updatedProduct.name, 'Laptop');
      expect(updatedProduct.price, 2000);
      expect(updatedProduct.discountPercent, 10);
    });

    test('equality returns true for identical values', () {
      // Arrange
      const first = Product(
        id: '1',
        name: 'Phone',
        price: 1000,
        discountPercent: 10,
      );
      const second = Product(
        id: '1',
        name: 'Phone',
        price: 1000,
        discountPercent: 10,
      );

      // Act
      final result = first == second;

      // Assert
      expect(result, isTrue);
      expect(first.hashCode, second.hashCode);
    });
  });
}
