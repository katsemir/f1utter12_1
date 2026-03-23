Практична робота 12.1 — Варіант 1

```yaml
dev_dependencies:
  flutter_test:
    sdk: flutter
  mocktail: ^1.0.4
  flutter_lints: ^3.0.2
```

```bash
flutter pub get
flutter test
```

Для coverage:

```bash
flutter test --coverage
```

Що перевіряється

Product
- `fromJson`
- `toJson`
- `discountedPrice`
- `copyWith`
- `equality`

ShoppingCart
- `addItem(product, quantity)`
- `removeItem(productId)`
- `total`
- `applyPromoCode(code)`
- порожній кошик
- `quantity = 0`
- неіснуючий промокод
- перевірка виклику mock-репозиторію

OrderValidator
- адреса доставки: вулиця, місто, індекс
- кредитна картка: 16 цифр, формат і термін дії
- мінімальна сума замовлення: `50 грн`

flutter test --coverage:
maxim@Maksyms-MacBook-Pro f1utter12_1 % flutter test --coverage
00:01 +29: All tests passed!        