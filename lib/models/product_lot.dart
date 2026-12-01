import 'package:flutter/material.dart';

class ProductLot {
  final String id;
  final String name;
  final String category;
  final int quantity;
  final String expirationDateText;
  final double unitPrice;
  final String status;
  final bool isPromoted;
  bool isSelected;

  ProductLot({
    required this.id,
    required this.name,
    required this.category,
    required this.quantity,
    required this.expirationDateText,
    required this.unitPrice,
    required this.status,
    this.isPromoted = false,
    this.isSelected = false,
  });

  double get totalValue => unitPrice * quantity;

  Color get statusBgColor {
    switch (status) {
      case 'Crítico':
        return const Color(0xFFFFE2E2);
      case 'Atenção':
        return const Color(0xFFFEF3C7);
      case 'Em dia':
        return const Color(0xFFDCFCE7);
      case 'Descartado':
        return const Color(0xFFF1F5F9);
      default:
        return const Color(0xFFF1F5F9);
    }
  }

  Color get statusTextColor {
    switch (status) {
      case 'Crítico':
        return const Color(0xFF991B1B);
      case 'Atenção':
        return const Color(0xFF92400E);
      case 'Em dia':
        return const Color(0xFF166534);
      case 'Descartado':
        return const Color(0xFF64748B);
      default:
        return const Color(0xFF64748B);
    }
  }

  ProductLot copyWith({
    String? id,
    String? name,
    String? category,
    int? quantity,
    String? expirationDateText,
    double? unitPrice,
    String? status,
    bool? isPromoted,
    bool? isSelected,
  }) {
    return ProductLot(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      quantity: quantity ?? this.quantity,
      expirationDateText: expirationDateText ?? this.expirationDateText,
      unitPrice: unitPrice ?? this.unitPrice,
      status: status ?? this.status,
      isPromoted: isPromoted ?? this.isPromoted,
      isSelected: isSelected ?? this.isSelected,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'category': category,
        'quantity': quantity,
        'expirationDateText': expirationDateText,
        'unitPrice': unitPrice,
        'status': status,
        'isPromoted': isPromoted,
      };

  factory ProductLot.fromJson(Map<String, dynamic> json) => ProductLot(
        id: json['id'] as String,
        name: json['name'] as String,
        category: json['category'] as String,
        quantity: (json['quantity'] as num).toInt(),
        expirationDateText: json['expirationDateText'] as String,
        unitPrice: (json['unitPrice'] as num).toDouble(),
        status: json['status'] as String? ?? 'Em dia',
        isPromoted: json['isPromoted'] as bool? ?? false,
      );
}
