import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/quote.dart';
import '../models/line_item.dart';

class QuoteController extends ChangeNotifier {
  Quote model = Quote();
  bool _loading = false;
  bool get isLoading => _loading;

  NumberFormat currencyFormat() {
    try {
      return NumberFormat.simpleCurrency(name: model.currency);
    } catch (_) {
      return NumberFormat.currency(symbol: model.currency + ' ');
    }
  }

  void addItem([LineItem? item]) {
    model.items.add(item ?? LineItem());
    notifyListeners();
  }

  void removeItem(int index) {
    if (model.items.length <= 1) return;
    model.items.removeAt(index);
    notifyListeners();
  }

  void updateItem(int index, LineItem updated) {
    if (index < 0 || index >= model.items.length) return;
    model.items[index] = updated;
    notifyListeners();
  }

  void updateItemField<T>(int index, String field, T value) {
    if (index < 0 || index >= model.items.length) return;
    final it = model.items[index];
    switch (field) {
      case 'name':
        it.name = value as String;
        break;
      case 'quantity':
        it.quantity = (value as num).toDouble();
        break;
      case 'rate':
        it.rate = (value as num).toDouble();
        break;
      case 'discount':
        it.discount = (value as num).toDouble();
        break;
      case 'taxPercent':
        it.taxPercent = (value as num).toDouble();
        break;
    }
    notifyListeners();
  }

  // Client info
  void setClientInfo({String? name, String? address, String? reference}) {
    if (name != null) model.clientName = name;
    if (address != null) model.clientAddress = address;
    if (reference != null) model.reference = reference;
    notifyListeners();
  }

  void setTaxInclusive(bool v) {
    model.taxInclusive = v;
    notifyListeners();
  }

  void setCurrency(String cur) {
    model.currency = cur;
    notifyListeners();
  }

  void setStatus(QuoteStatus s) {
    model.status = s;
    notifyListeners();
  }

  // Persistence (simple local save)
  Future<void> saveToStorage() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('quote_mvc_v1', jsonEncode(model.toJson()));
  }

  Future<void> loadFromStorage() async {
    _loading = true;
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      final s = prefs.getString('quote_mvc_v1');
      if (s != null) {
        final parsed = jsonDecode(s) as Map<String, dynamic>;
        model = Quote.fromJson(parsed);
      }
    } catch (e) {
      if (kDebugMode) print('Failed to load quote: $e');
    }
    _loading = false;
    notifyListeners();
  }

 
  Future<void> sendQuote() async {
    model.status = QuoteStatus.sent;
    notifyListeners();
 
    await saveToStorage();
  }
}
