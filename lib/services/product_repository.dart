import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/product_lot.dart';

class ProductRepository {
  static const String _storageKey = 'products_json_data';
  static ProductRepository? _instance;

  ProductRepository._();

  static ProductRepository get instance {
    _instance ??= ProductRepository._();
    return _instance!;
  }

  // Load lots from SharedPreferences, or fallback to asset JSON file 'assets/data/products.json'
  Future<List<ProductLot>> loadLots() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_storageKey);

    if (jsonString != null && jsonString.trim().isNotEmpty) {
      final List<dynamic> decoded = json.decode(jsonString);
      return decoded.map((item) => ProductLot.fromJson(item)).toList();
    }

    // Load initial seed JSON from assets
    try {
      final assetJson = await rootBundle.loadString('assets/data/products.json');
      final List<dynamic> decoded = json.decode(assetJson);
      final List<ProductLot> initialLots = decoded.map((item) => ProductLot.fromJson(item)).toList();

      // Save initial JSON to SharedPreferences
      await saveLots(initialLots);
      return initialLots;
    } catch (e) {
      return [];
    }
  }

  // Save current list of ProductLot items to JSON in SharedPreferences
  Future<void> saveLots(List<ProductLot> lots) async {
    final prefs = await SharedPreferences.getInstance();
    final List<Map<String, dynamic>> jsonList = lots.map((lot) => lot.toJson()).toList();
    final jsonString = json.encode(jsonList);
    await prefs.setString(_storageKey, jsonString);
  }

  // Add a new product lot and persist to JSON
  Future<List<ProductLot>> addLot({
    required String name,
    required String category,
    required int quantity,
    required String expirationDateText,
    double unitPrice = 7.50,
  }) async {
    final currentLots = await loadLots();
    final newLot = ProductLot(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
      category: category,
      quantity: quantity,
      expirationDateText: expirationDateText,
      unitPrice: unitPrice,
      status: _determineStatus(expirationDateText),
      isPromoted: false,
    );

    currentLots.insert(0, newLot);
    await saveLots(currentLots);
    return currentLots;
  }

  // Update status or apply promotions/sales for a set of lot IDs
  Future<List<ProductLot>> updateLotsStatus(List<String> ids, String newStatus) async {
    final currentLots = await loadLots();
    final updatedLots = currentLots.map((lot) {
      if (ids.contains(lot.id)) {
        return lot.copyWith(status: newStatus);
      }
      return lot;
    }).toList();

    await saveLots(updatedLots);
    return updatedLots;
  }

  // Toggle promotion for a set of lot IDs
  Future<List<ProductLot>> promoteLots(List<String> ids) async {
    final currentLots = await loadLots();
    final updatedLots = currentLots.map((lot) {
      if (ids.contains(lot.id)) {
        return lot.copyWith(isPromoted: true);
      }
      return lot;
    }).toList();

    await saveLots(updatedLots);
    return updatedLots;
  }

  // Delete lots by ID and persist to JSON
  Future<List<ProductLot>> deleteLots(List<String> ids) async {
    final currentLots = await loadLots();
    final filteredLots = currentLots.where((lot) => !ids.contains(lot.id)).toList();
    await saveLots(filteredLots);
    return filteredLots;
  }

  String _determineStatus(String expirationDateText) {
    if (expirationDateText.contains('2026') || expirationDateText.contains('21/11')) {
      return 'Crítico';
    } else if (expirationDateText.contains('24/11') || expirationDateText.contains('26/11')) {
      return 'Atenção';
    }
    return 'Em dia';
  }
}
