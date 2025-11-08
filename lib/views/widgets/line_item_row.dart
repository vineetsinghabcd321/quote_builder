import 'package:flutter/material.dart';
import 'package:quote_builder/models/line_item.dart';
import 'package:quote_builder/models/quote_controller.dart';

class LineItemRow extends StatefulWidget {
  final int index;
  final LineItem item;
  final QuoteController controller;

  const LineItemRow({
    super.key,
    required this.index,
    required this.item,
    required this.controller,
  });

  @override
  State<LineItemRow> createState() => _LineItemRowState();
}

class _LineItemRowState extends State<LineItemRow> {
  late final TextEditingController nameCtrl;
  late final TextEditingController qtyCtrl;
  late final TextEditingController rateCtrl;
  late final TextEditingController discCtrl;
  late final TextEditingController taxCtrl;

  @override
  void initState() {
    super.initState();
    nameCtrl = TextEditingController(text: widget.item.name);
    qtyCtrl = TextEditingController(text: widget.item.quantity.toString());
    rateCtrl = TextEditingController(text: widget.item.rate.toString());
    discCtrl = TextEditingController(text: widget.item.discount.toString());
    taxCtrl = TextEditingController(text: widget.item.taxPercent.toString());
  }

  @override
  void didUpdateWidget(covariant LineItemRow oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.item != widget.item) {
      nameCtrl.text = widget.item.name;
      qtyCtrl.text = widget.item.quantity.toString();
      rateCtrl.text = widget.item.rate.toString();
      discCtrl.text = widget.item.discount.toString();
      taxCtrl.text = widget.item.taxPercent.toString();
    }
  }

  double _parse(String v) {
    final cleaned = v.replaceAll(',', '').trim();
    return double.tryParse(cleaned) ?? 0.0;
  }

  @override
  Widget build(BuildContext context) {
    final fmt = widget.controller.currencyFormat();
    final calc = widget.item.calculate(
      taxInclusive: widget.controller.model.taxInclusive,
    );
    final base = calc['base']!;
    final tax = calc['tax']!;
    final total = calc['total']!;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final wide = constraints.maxWidth > 700;
            if (wide) {
              // Use Wrap so fields automatically flow to next line when there's not enough horizontal space.
              return Wrap(
                spacing: 8,
                runSpacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                alignment: WrapAlignment.start,
                children: [
                  // Product / Service (takes more space)
                  ConstrainedBox(
                    constraints:
                        const BoxConstraints(minWidth: 160, maxWidth: 360),
                    child: SizedBox(
                      width: constraints.maxWidth * 0.32, 
                      child: TextField(
                        controller: nameCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Product / Service',
                        ),
                        onChanged: (v) => widget.controller.updateItemField(
                          widget.index,
                          'name',
                          v,
                        ),
                      ),
                    ),
                  ),

                  // Qty
                  ConstrainedBox(
                    constraints:
                        const BoxConstraints(minWidth: 70, maxWidth: 120),
                    child: SizedBox(
                      width: constraints.maxWidth * 0.10,
                      child: TextField(
                        controller: qtyCtrl,
                        decoration: const InputDecoration(labelText: 'Qty'),
                        keyboardType: const TextInputType.numberWithOptions(
                            decimal: true),
                        onChanged: (v) => widget.controller.updateItemField(
                          widget.index,
                          'quantity',
                          _parse(v),
                        ),
                      ),
                    ),
                  ),

                  // Rate
                  ConstrainedBox(
                    constraints:
                        const BoxConstraints(minWidth: 90, maxWidth: 140),
                    child: SizedBox(
                      width: constraints.maxWidth * 0.13,
                      child: TextField(
                        controller: rateCtrl,
                        decoration: const InputDecoration(labelText: 'Rate'),
                        keyboardType: const TextInputType.numberWithOptions(
                            decimal: true),
                        onChanged: (v) => widget.controller.updateItemField(
                          widget.index,
                          'rate',
                          _parse(v),
                        ),
                      ),
                    ),
                  ),

                  // Discount
                  ConstrainedBox(
                    constraints:
                        const BoxConstraints(minWidth: 80, maxWidth: 130),
                    child: SizedBox(
                      width: constraints.maxWidth * 0.12,
                      child: TextField(
                        controller: discCtrl,
                        decoration:
                            const InputDecoration(labelText: 'Discount'),
                        keyboardType: const TextInputType.numberWithOptions(
                            decimal: true),
                        onChanged: (v) => widget.controller.updateItemField(
                          widget.index,
                          'discount',
                          _parse(v),
                        ),
                      ),
                    ),
                  ),

                  // Tax %
                  ConstrainedBox(
                    constraints:
                        const BoxConstraints(minWidth: 70, maxWidth: 120),
                    child: SizedBox(
                      width: constraints.maxWidth * 0.10,
                      child: TextField(
                        controller: taxCtrl,
                        decoration: const InputDecoration(labelText: 'Tax %'),
                        keyboardType: const TextInputType.numberWithOptions(
                            decimal: true),
                        onChanged: (v) => widget.controller.updateItemField(
                          widget.index,
                          'taxPercent',
                          _parse(v),
                        ),
                      ),
                    ),
                  ),

                  // Summary column (aligned to right when there's room)
                  ConstrainedBox(
                    constraints:
                        const BoxConstraints(minWidth: 120, maxWidth: 220),
                    child: SizedBox(
                      width: constraints.maxWidth * 0.18,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text('Base: ${fmt.format(base)}'),
                          Text('Tax: ${fmt.format(tax)}'),
                          Text(
                            'Total: ${fmt.format(total)}',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          IconButton(
                            onPressed: () =>
                                widget.controller.removeItem(widget.index),
                            icon: const Icon(Icons.delete_outline),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            } else {
              // narrow/mobile layout (same as before)
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextField(
                    controller: nameCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Product / Service',
                    ),
                    onChanged: (v) => widget.controller.updateItemField(
                      widget.index,
                      'name',
                      v,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: qtyCtrl,
                          decoration: const InputDecoration(labelText: 'Qty'),
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          onChanged: (v) => widget.controller.updateItemField(
                            widget.index,
                            'quantity',
                            _parse(v),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: TextField(
                          controller: rateCtrl,
                          decoration: const InputDecoration(labelText: 'Rate'),
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          onChanged: (v) => widget.controller.updateItemField(
                            widget.index,
                            'rate',
                            _parse(v),
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () =>
                            widget.controller.removeItem(widget.index),
                        icon: const Icon(Icons.delete_outline),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: discCtrl,
                          decoration: const InputDecoration(
                            labelText: 'Discount',
                          ),
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          onChanged: (v) => widget.controller.updateItemField(
                            widget.index,
                            'discount',
                            _parse(v),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: TextField(
                          controller: taxCtrl,
                          decoration: const InputDecoration(labelText: 'Tax %'),
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          onChanged: (v) => widget.controller.updateItemField(
                            widget.index,
                            'taxPercent',
                            _parse(v),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Base: ${fmt.format(base)}'),
                      Text('Tax: ${fmt.format(tax)}'),
                      Text(
                        'Total: ${fmt.format(total)}',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ],
              );
            }
          },
        ),
      ),
    );
  }

  @override
  void dispose() {
    nameCtrl.dispose();
    qtyCtrl.dispose();
    rateCtrl.dispose();
    discCtrl.dispose();
    taxCtrl.dispose();
    super.dispose();
  }
}
