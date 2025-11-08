import 'line_item.dart';

enum QuoteStatus { draft, sent, accepted }

class Quote {
  String clientName;
  String clientAddress;
  String reference;
  bool taxInclusive;
  String currency;
  QuoteStatus status;
  List<LineItem> items;

  Quote({
    this.clientName = '',
    this.clientAddress = '',
    this.reference = '',
    this.taxInclusive = false,
    this.currency = 'USD',
    this.status = QuoteStatus.draft,
    List<LineItem>? items,
  }) : items = items ?? [LineItem()];

  double get subtotal => items.fold(
    0.0,
    (s, it) => s + it.calculate(taxInclusive: taxInclusive)['base']!,
  );

  double get taxTotal => items.fold(
    0.0,
    (s, it) => s + it.calculate(taxInclusive: taxInclusive)['tax']!,
  );

  double get grandTotal => items.fold(
    0.0,
    (s, it) => s + it.calculate(taxInclusive: taxInclusive)['total']!,
  );

  Map<String, dynamic> toJson() => {
    'clientName': clientName,
    'clientAddress': clientAddress,
    'reference': reference,
    'taxInclusive': taxInclusive,
    'currency': currency,
    'status': status.index,
    'items': items.map((i) => i.toJson()).toList(),
  };

  factory Quote.fromJson(Map<String, dynamic> j) => Quote(
    clientName: j['clientName'] ?? '',
    clientAddress: j['clientAddress'] ?? '',
    reference: j['reference'] ?? '',
    taxInclusive: j['taxInclusive'] ?? false,
    currency: j['currency'] ?? 'USD',
    status: QuoteStatus
        .values[(j['status'] ?? 0).clamp(0, QuoteStatus.values.length - 1)],
    items:
        (j['items'] as List<dynamic>?)
            ?.map((e) => LineItem.fromJson(Map<String, dynamic>.from(e)))
            .toList() ??
        [LineItem()],
  );
}
