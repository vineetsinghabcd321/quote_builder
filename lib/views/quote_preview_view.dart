import 'package:flutter/material.dart';
import 'package:quote_builder/models/quote_controller.dart';

class QuotePreviewView extends StatelessWidget {
  final QuoteController controller;
  const QuotePreviewView({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final fmt = controller.currencyFormat();
        final quote = controller.model;

        return SingleChildScrollView(
          padding: const EdgeInsets.all(18),
          child: Card(
            margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 12),
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  // If the available width is small, allow a minimum table width (so rows stay on single line)
                  final minTableWidth = 350.0;
                  final tableWidth = constraints.maxWidth.isFinite &&
                          constraints.maxWidth > minTableWidth
                      ? constraints.maxWidth
                      : minTableWidth;

                  return SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: SizedBox(
                      width: tableWidth,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Quote',
                                    style: TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text('Reference: ${quote.reference}'),
                                  Text('Status: ${quote.status.name}'),
                                ],
                              ),
                              const Spacer(),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  const Text(
                                    'Client:',
                                    style:
                                        TextStyle(fontWeight: FontWeight.bold),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    quote.clientName,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold),
                                  ),
                                  Text(quote.clientAddress),
                                ],
                              ),
                            ],
                          ),
                          const Divider(height: 26),
                          Container(
                            color: Colors.grey.shade100,
                            padding: const EdgeInsets.symmetric(
                              vertical: 8,
                              horizontal: 6,
                            ),
                            child: Row(
                              children: const [
                                Expanded(flex: 2, child: Text('Item')),
                                Expanded(
                                    child: Text('Qty',
                                        textAlign: TextAlign.right)),
                                Expanded(
                                    child: Text('Rate',
                                        textAlign: TextAlign.right)),
                                Expanded(
                                    child: Text('Tax',
                                        textAlign: TextAlign.right)),
                                Expanded(
                                    child: Text('Total',
                                        textAlign: TextAlign.right)),
                              ],
                            ),
                          ),
                          const SizedBox(height: 6),
                          ...quote.items.map((it) {
                            final c =
                                it.calculate(taxInclusive: quote.taxInclusive);
                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 6),
                              child: Row(
                                children: [
                                  Expanded(
                                    flex: 2,
                                    child:
                                        Text(it.name.isEmpty ? '—' : it.name),
                                  ),
                                  Expanded(
                                    child: Text(
                                      it.quantity.toString(),
                                      textAlign: TextAlign.right,
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      fmt.format(it.unitAfterDiscount),
                                      textAlign: TextAlign.right,
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      '${it.taxPercent.toStringAsFixed(2)}%',
                                      textAlign: TextAlign.right,
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      fmt.format(c['total']),
                                      textAlign: TextAlign.right,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
                          const Divider(height: 26),
                          Align(
                            alignment: Alignment.centerRight,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text('Subtotal: ${fmt.format(quote.subtotal)}'),
                                Text('Tax: ${fmt.format(quote.taxTotal)}'),
                                Text(
                                  'Grand total: ${fmt.format(quote.grandTotal)}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 18),
                          const Text(
                            'Notes',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            'Thank you for your interest. This quote is valid for 30 days.',
                          ),
                          const SizedBox(height: 18),
                          ElevatedButton.icon(
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content: Text('Print simulated')),
                              );
                            },
                            icon: const Icon(Icons.print),
                            label: const Text('Print / Export (simulate)'),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }
}
