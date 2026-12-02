import 'package:flutter/material.dart';
import 'screens/stock_page.dart';

void main() => runApp(const BeanCountApp());

class BeanCountApp extends StatelessWidget {
  const BeanCountApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BeanCount',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: const Color(0xFF6F4E37)),
      home: const StockPage(),
    );
  }
}
