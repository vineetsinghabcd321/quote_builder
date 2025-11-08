class LineItem {
  String name;
  double quantity;
  double rate;
  double discount; 
  double taxPercent;

  LineItem({
    this.name = '',
    this.quantity = 1.0,
    this.rate = 0.0,
    this.discount = 0.0,
    this.taxPercent = 0.0,
  });

  double get unitAfterDiscount => (rate - discount).clamp(0.0, double.infinity);

  
  Map<String, double> calculate({required bool taxInclusive}) {
    final unit = unitAfterDiscount;
    if (!taxInclusive) {
      final base = unit * quantity;
      final tax = base * (taxPercent / 100.0);
      final total = base + tax;
      return {'base': base, 'tax': tax, 'total': total};
    } else {
      
      final divisor = (1 + taxPercent / 100.0);
      final basePerUnit = divisor > 0 ? unit / divisor : unit;
      final base = basePerUnit * quantity;
      final total = unit * quantity;
      final tax = total - base;
      return {'base': base, 'tax': tax, 'total': total};
    }
  }

  Map<String, dynamic> toJson() => {
    'name': name,
    'quantity': quantity,
    'rate': rate,
    'discount': discount,
    'taxPercent': taxPercent,
  };

  factory LineItem.fromJson(Map<String, dynamic> j) => LineItem(
    name: j['name'] ?? '',
    quantity: (j['quantity'] ?? 1.0).toDouble(),
    rate: (j['rate'] ?? 0.0).toDouble(),
    discount: (j['discount'] ?? 0.0).toDouble(),
    taxPercent: (j['taxPercent'] ?? 0.0).toDouble(),
  );
}
