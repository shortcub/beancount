import 'package:flutter/material.dart';
import '../logic/stock_calculator.dart';
import '../models/ingredient.dart';
import '../widgets/add_sheet.dart';
import '../widgets/ingredient_card.dart';
import '../widgets/summary_bar.dart';

/// The one screen. Items live in this List while the app is open (no database).
class StockPage extends StatefulWidget {
  const StockPage({super.key});

  @override
  State<StockPage> createState() => _StockPageState();
}

class _StockPageState extends State<StockPage> {
  final List<Ingredient> _items = [];

  int _count(String status) => _items
      .where((i) => i.checked && StockCalculator.status(i) == status)
      .length;

  // "Check stock": mark every item as checked and refresh the cards
  void _check() {
    setState(() {
      for (final i in _items) {
        i.checked = true;
      }
    });
  }

  // "+" opens the sheet empty; tapping a card opens it with that item
  void _openSheet([Ingredient? item]) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => AddSheet(
        edit: item,
        onSave: (i) => setState(() {
          if (!_items.contains(i)) _items.add(i);
        }),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('BeanCount'),
        backgroundColor: const Color(0xFF6F4E37),
        foregroundColor: Colors.white,
      ),
      body: Column(children: [
        SummaryBar(
            under: _count('Under'), ok: _count('OK'), over: _count('Over')),
        Expanded(
          child: _items.isEmpty
              ? const Center(
                  child: Text('No ingredients yet.\nTap + to add your first one.',
                      textAlign: TextAlign.center))
              : ListView(children: [
                  for (final i in _items)
                    IngredientCard(item: i, onTap: () => _openSheet(i)),
                ]),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 88, 16),
          child: SizedBox(
            width: double.infinity,
            child: FilledButton(
                onPressed: _check, child: const Text('Check stock')),
          ),
        ),
      ]),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openSheet(),
        child: const Icon(Icons.add),
      ),
    );
  }
}
