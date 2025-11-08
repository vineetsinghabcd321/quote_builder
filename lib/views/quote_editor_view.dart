import 'package:flutter/material.dart';
import 'package:quote_builder/models/line_item.dart';
import 'package:quote_builder/models/quote.dart';
import 'package:quote_builder/models/quote_controller.dart';
import 'package:quote_builder/views/widgets/line_item_row.dart';

class QuoteEditorView extends StatefulWidget {
  final QuoteController controller;
  const QuoteEditorView({super.key, required this.controller});

  @override
  State<QuoteEditorView> createState() => _QuoteEditorViewState();
}

class _QuoteEditorViewState extends State<QuoteEditorView> {
  late final QuoteController controller;

  @override
  void initState() {
    super.initState();
    controller = widget.controller;
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final fmt = controller.currencyFormat();

        return SingleChildScrollView(
          padding: const EdgeInsets.only(top: 0),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8.0,
                  vertical: 6.0,
                ),
                child: ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: controller.model.items.length + 1,
                  itemBuilder: (context, idx) {
                    if (idx == controller.model.items.length) {
                      // Responsive footer: Row on wide, Column on narrow
                      return LayoutBuilder(
                        builder: (context, constraints) {
                          final wide = constraints.maxWidth > 520;
                          if (wide) {
                            // Wide layout: buttons left, totals at right (like before) but constrained
                            return Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 12,
                                horizontal: 8,
                              ),
                              child: Row(
                                children: [
                                  ElevatedButton.icon(
                                    onPressed: () => controller.addItem(),
                                    icon: const Icon(Icons.add),
                                    label: const Text('Add item'),
                                  ),
                                  const SizedBox(width: 12),
                                  OutlinedButton.icon(
                                    onPressed: () => controller.addItem(
                                      LineItem(name: 'Sample', rate: 100.0),
                                    ),
                                    icon: const Icon(Icons.add_box),
                                    label: const Text('Add sample'),
                                  ),
                                  const Spacer(),
                                  // Constrain the totals column so it doesn't expand too wide
                                  ConstrainedBox(
                                    constraints: const BoxConstraints(
                                      minWidth: 120,
                                      maxWidth: 240,
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Text(
                                          'Subtotal: ${fmt.format(controller.model.subtotal)}',
                                        ),
                                        Text(
                                          'Tax: ${fmt.format(controller.model.taxTotal)}',
                                        ),
                                        Text(
                                          'Grand: ${fmt.format(controller.model.grandTotal)}',
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            );
                          } else {
                            // Narrow layout: stack buttons and totals vertically to avoid overflow
                            return Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 12,
                                horizontal: 8,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Wrap(
                                    spacing: 8,
                                    runSpacing: 8,
                                    children: [
                                      ElevatedButton.icon(
                                        onPressed: () => controller.addItem(),
                                        icon: const Icon(Icons.add),
                                        label: const Text('Add item'),
                                      ),
                                      OutlinedButton.icon(
                                        onPressed: () => controller.addItem(
                                          LineItem(name: 'Sample', rate: 100.0),
                                        ),
                                        icon: const Icon(Icons.add_box),
                                        label: const Text('Add sample'),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  // Align totals to right but keep them inside constrained box
                                  Align(
                                    alignment: Alignment.centerRight,
                                    child: ConstrainedBox(
                                      constraints: const BoxConstraints(
                                        minWidth: 120,
                                        maxWidth: 260,
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.end,
                                        children: [
                                          Text(
                                            'Subtotal: ${fmt.format(controller.model.subtotal)}',
                                          ),
                                          Text(
                                            'Tax: ${fmt.format(controller.model.taxTotal)}',
                                          ),
                                          Text(
                                            'Grand: ${fmt.format(controller.model.grandTotal)}',
                                            style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }
                        },
                      );
                    }

                    final it = controller.model.items[idx];
                    return LineItemRow(
                      index: idx,
                      item: it,
                      controller: controller,
                    );
                  },
                ),
              ),

              // Actions (wrap-friendly) — keep your existing actions code (Save, Send, Preview, Status)
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Wrap(
                  spacing: 12,
                  runSpacing: 8,
                  alignment: WrapAlignment.start,
                  children: [
                    ElevatedButton.icon(
                      onPressed: () async {
                        await controller.saveToStorage();
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Saved locally')),
                        );
                      },
                      icon: const Icon(Icons.save),
                      label: const Text('Save'),
                    ),
                    ElevatedButton.icon(
                      onPressed: () async {
                        await controller.sendQuote();
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Sent (simulated)')),
                        );
                      },
                      icon: const Icon(Icons.send),
                      label: const Text('Send'),
                    ),
                    OutlinedButton.icon(
                      onPressed: () {
                        final tc = DefaultTabController.of(context);
                        tc?.animateTo(1);
                      },
                      icon: const Icon(Icons.preview),
                      label: const Text('Preview'),
                    ),
                    const SizedBox(width: 8),
                    ConstrainedBox(
                      constraints:
                          const BoxConstraints(minWidth: 80, maxWidth: 260),
                      child: Text(
                          'Status: ${controller.model.status.name.toUpperCase()}'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
