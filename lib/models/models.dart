class LossItem {
  final String id;
  final String productName;
  final String category;
  final double quantity;
  final String unit;
  final double costValue;
  final String reason;
  final DateTime date;

  LossItem({
    required this.id,
    required this.productName,
    required this.category,
    required this.quantity,
    required this.unit,
    required this.costValue,
    required this.reason,
    required this.date,
  });
}

class InventoryItem {
  final String id;
  final String name;
  final String category;
  final double quantity;
  final String unit;
  final DateTime expirationDate;
  final double unitPrice;

  InventoryItem({
    required this.id,
    required this.name,
    required this.category,
    required this.quantity,
    required this.unit,
    required this.expirationDate,
    required this.unitPrice,
  });

  int get daysUntilExpiration => expirationDate.difference(DateTime.now()).inDays;

  bool get isExpired => daysUntilExpiration < 0;
  bool get isCritical => daysUntilExpiration >= 0 && daysUntilExpiration <= 3;
  bool get isWarning => daysUntilExpiration > 3 && daysUntilExpiration <= 7;
}
