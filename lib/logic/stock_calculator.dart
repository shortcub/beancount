import '../models/ingredient.dart';

/// The maths and input checks (no widgets, so it is easy to test).
class StockCalculator {
  // Change = Current - Previous (negative means it was used)
  static double change(Ingredient i) => i.current - i.previous;

  // Level = Current / Target x 100%
  static double level(Ingredient i) => i.current * 100 / i.target;

  // Under: below 80%   OK: 80% to 120%   Over: above 120%
  static String status(Ingredient i) {
    final l = level(i);
    if (l < 80) return 'Under';
    if (l > 120) return 'Over';
    return 'OK';
  }

  // Input checks: return an error message, or null if the value is fine.
  static String? checkText(String? v) =>
      (v == null || v.trim().isEmpty) ? 'Required' : null;

  static String? checkNumber(String? v, {bool positive = false}) {
    final n = double.tryParse(v ?? '');
    if (n == null) return 'Enter a number';
    if (n < 0) return 'Cannot be negative';
    if (positive && n == 0) return 'Cannot be zero';
    return null;
  }

  // 12.0 -> "12", 4.5 -> "4.5"
  static String fmt(double n) => n.toStringAsFixed(n % 1 == 0 ? 0 : 1);
}
