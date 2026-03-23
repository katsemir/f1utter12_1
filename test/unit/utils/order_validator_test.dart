import 'package:flutter_test/flutter_test.dart';
import 'package:f1utter12_1/utils/order_validator.dart';

void main() {
  late OrderValidator validator;

  setUp(() {
    validator = OrderValidator();
  });

  group('OrderValidator address validation', () {
    test('returns true for valid address', () {
      // Arrange

      // Act
      final result = validator.isValidAddress(
        street: 'Shevchenka 10',
        city: 'Lviv',
        zipCode: '79000',
      );

      // Assert
      expect(result, isTrue);
    });

    test('returns false for empty street', () {
      // Arrange

      // Act
      final result = validator.isValidAddress(
        street: '',
        city: 'Lviv',
        zipCode: '79000',
      );

      // Assert
      expect(result, isFalse);
    });

    test('returns false for empty city', () {
      // Arrange

      // Act
      final result = validator.isValidAddress(
        street: 'Shevchenka 10',
        city: '',
        zipCode: '79000',
      );

      // Assert
      expect(result, isFalse);
    });

    test('returns false for invalid zip code', () {
      // Arrange

      // Act
      final result = validator.isValidAddress(
        street: 'Shevchenka 10',
        city: 'Lviv',
        zipCode: '7900',
      );

      // Assert
      expect(result, isFalse);
    });
  });

  group('OrderValidator credit card validation', () {
    test('returns true for valid card and future expiry date', () {
      // Arrange

      // Act
      final result = validator.isValidCreditCard(
        cardNumber: '1234567812345678',
        expiryDate: '12/99',
      );

      // Assert
      expect(result, isTrue);
    });

    test('returns false for card with non 16 digits', () {
      // Arrange

      // Act
      final result = validator.isValidCreditCard(
        cardNumber: '12345678',
        expiryDate: '12/99',
      );

      // Assert
      expect(result, isFalse);
    });

    test('returns false for invalid month in expiry date', () {
      // Arrange

      // Act
      final result = validator.isValidCreditCard(
        cardNumber: '1234567812345678',
        expiryDate: '13/99',
      );

      // Assert
      expect(result, isFalse);
    });

    test('returns false for expired card', () {
      // Arrange

      // Act
      final result = validator.isValidCreditCard(
        cardNumber: '1234567812345678',
        expiryDate: '01/20',
      );

      // Assert
      expect(result, isFalse);
    });
  });

  group('OrderValidator minimum order amount', () {
    test('returns true when amount equals 50', () {
      // Arrange

      // Act
      final result = validator.isMinimumOrderAmountValid(50);

      // Assert
      expect(result, isTrue);
    });

    test('returns true when amount is greater than 50', () {
      // Arrange

      // Act
      final result = validator.isMinimumOrderAmountValid(120.5);

      // Assert
      expect(result, isTrue);
    });

    test('returns false when amount is less than 50', () {
      // Arrange

      // Act
      final result = validator.isMinimumOrderAmountValid(49.99);

      // Assert
      expect(result, isFalse);
    });
  });
}
