import 'package:flutter/material.dart';
import '../logic/stock_calculator.dart';
import '../models/ingredient.dart';

/// One card per ingredient. Tap it to type the counts.
class IngredientCard extends StatelessWidget {
  final Ingredient item;
  final VoidCallback onTap;

  const IngredientCard({super.key, required this.item, required this.onTap});

  @override
  Widget build(BuildContext context) {
    const fmt = StockCalculator.fmt;
    final status = StockCalculator.status(item);
    final colors = {
      'Under': Colors.red,
      'OK': Colors.green,
      'Over': Colors.amber.shade800,
    };

    // before the check: raw counts; after the check: change and % of target
    final subtitle = item.checked
        ? '${fmt(StockCalculator.change(item))} ${item.unit}'
            '  |  ${StockCalculator.level(item).round()}% of target'
        : 'Prev ${fmt(item.previous)}  Now ${fmt(item.current)}  '
            'Target ${fmt(item.target)} ${item.unit}';

    return Card(
      child: ListTile(
        onTap: onTap,
        title: Text(item.name,
            style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: item.checked
            ? Chip(
                label: Text(status,
                    style: const TextStyle(color: Colors.white)),
                backgroundColor: colors[status],
              )
            : null,
      ),
    );
  }
}
