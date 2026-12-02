import 'package:flutter_test/flutter_test.dart';
// ignore: avoid_relative_lib_imports
import '../lib/logic/stock_calculator.dart';
// ignore: avoid_relative_lib_imports
import '../lib/models/ingredient.dart';

void main() {
  // checks one row of the worked example (previous, current, target)
  void row(double prev, double curr, double target, double change, int level,
      String status) {
    final i = Ingredient('x', 'kg', target, prev, curr);
    expect(StockCalculator.change(i), change);
    expect(StockCalculator.level(i).round(), level);
    expect(StockCalculator.status(i), status);
  }

  test('worked example from the proposal', () {
    row(12, 4, 10, -8, 40, 'Under'); // Espresso beans
    row(30, 26, 24, -4, 108, 'OK'); // Whole milk
    row(10, 9, 6, -1, 150, 'Over'); // Oat milk
    row(6, 5, 5, -1, 100, 'OK'); // Vanilla syrup
    row(5, 4.5, 3, -0.5, 150, 'Over'); // Sugar
    row(500, 120, 400, -380, 30, 'Under'); // Paper cups
  });

  test('80% and 120% are still OK', () {
    expect(StockCalculator.status(Ingredient('x', 'kg', 100, 0, 80)), 'OK');
    expect(StockCalculator.status(Ingredient('x', 'kg', 100, 0, 120)), 'OK');
  });

  test('input checks', () {
    expect(StockCalculator.checkText('  '), isNotNull);
    expect(StockCalculator.checkNumber(''), isNotNull);
    expect(StockCalculator.checkNumber('-1'), isNotNull);
    expect(StockCalculator.checkNumber('0'), isNull);
    expect(StockCalculator.checkNumber('0', positive: true), isNotNull);
  });
}
