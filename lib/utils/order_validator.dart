class OrderValidator {
  static const double minimumOrderAmount = 50;

  bool isValidAddress({
    required String street,
    required String city,
    required String zipCode,
  }) {
    return street.trim().isNotEmpty &&
        city.trim().isNotEmpty &&
        RegExp(r'^\d{5}$').hasMatch(zipCode.trim());
  }

  bool isValidCreditCard({
    required String cardNumber,
    required String expiryDate,
  }) {
    final normalizedCard = cardNumber.replaceAll(' ', '');
    final isCardNumberValid = RegExp(r'^\d{16}$').hasMatch(normalizedCard);
    if (!isCardNumberValid) {
      return false;
    }

    final expiryMatch = RegExp(r'^(0[1-9]|1[0-2])\/(\d{2})$').firstMatch(expiryDate);
    if (expiryMatch == null) {
      return false;
    }

    final month = int.parse(expiryMatch.group(1)!);
    final year = 2000 + int.parse(expiryMatch.group(2)!);
    final now = DateTime.now();
    final cardExpiry = DateTime(year, month + 1, 0, 23, 59, 59);

    return !cardExpiry.isBefore(now);
  }

  bool isMinimumOrderAmountValid(double total) {
    return total >= minimumOrderAmount;
  }
}
