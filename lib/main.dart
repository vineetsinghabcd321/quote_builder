import 'package:flutter/material.dart';

import 'package:quote_builder/models/quote_controller.dart';
import 'package:quote_builder/views/quote_editor_view.dart';
import 'package:quote_builder/views/quote_preview_view.dart';

void main() {
  runApp(const QuoteBuilderApp());
}

class QuoteBuilderApp extends StatefulWidget {
  const QuoteBuilderApp({super.key});

  @override
  State<QuoteBuilderApp> createState() => _QuoteBuilderAppState();
}

class _QuoteBuilderAppState extends State<QuoteBuilderApp> {
  late final QuoteController controller;

  @override
  void initState() {
    super.initState();
    controller = QuoteController();
    controller
        .loadFromStorage(); 
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Quote Builder',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        useMaterial3: true,
      ),
      home: DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Quote Builder'),
            bottom: const TabBar(
              tabs: [
                Tab(icon: Icon(Icons.edit), text: 'Edit'),
                Tab(icon: Icon(Icons.preview), text: 'Preview'),
              ],
            ),
          ),
          body: TabBarView(
            children: [
              QuoteEditorView(controller: controller),
              QuotePreviewView(controller: controller),
            ],
          ),
        ),
      ),
    );
  }
}
