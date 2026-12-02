import 'package:flutter/material.dart';

/// Counts of under, OK and over items at a glance.
class SummaryBar extends StatelessWidget {
  final int under, ok, over;

  const SummaryBar(
      {super.key, required this.under, required this.ok, required this.over});

  Widget _tile(String text, Color color) => Expanded(
        child: Card(
          color: color,
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Text(text,
                textAlign: TextAlign.center,
                style: const TextStyle(
                    color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(children: [
        _tile('$under Under', Colors.red),
        _tile('$ok OK', Colors.green),
        _tile('$over Over', Colors.amber.shade800),
      ]),
    );
  }
}
