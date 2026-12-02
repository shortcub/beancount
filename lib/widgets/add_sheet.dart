import 'package:flutter/material.dart';
import '../logic/stock_calculator.dart';
import '../models/ingredient.dart';

/// Bottom sheet to add an ingredient, or (when [edit] is given)
/// to change the counts of an existing one. Name, unit and target
/// are set once, so they are locked when editing.
class AddSheet extends StatefulWidget {
  final Ingredient? edit;
  final void Function(Ingredient) onSave;

  const AddSheet({super.key, this.edit, required this.onSave});

  @override
  State<AddSheet> createState() => _AddSheetState();
}

class _AddSheetState extends State<AddSheet> {
  final _form = GlobalKey<FormState>();

  String _txt(double? n) => n == null ? '' : StockCalculator.fmt(n);

  late final _name = TextEditingController(text: widget.edit?.name);
  late final _unit = TextEditingController(text: widget.edit?.unit);
  late final _target = TextEditingController(text: _txt(widget.edit?.target));
  late final _prev = TextEditingController(text: _txt(widget.edit?.previous));
  late final _curr = TextEditingController(text: _txt(widget.edit?.current));

  @override
  void dispose() {
    for (final c in [_name, _unit, _target, _prev, _curr]) {
      c.dispose();
    }
    super.dispose();
  }

  Widget _field(String label, TextEditingController c,
      String? Function(String?) check,
      {bool number = true, bool locked = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: TextFormField(
        controller: c,
        validator: check,
        enabled: !locked,
        keyboardType:
            number ? const TextInputType.numberWithOptions(decimal: true) : null,
        decoration:
            InputDecoration(labelText: label, border: const OutlineInputBorder()),
      ),
    );
  }

  void _save() {
    if (!_form.currentState!.validate()) return;
    final p = double.parse(_prev.text);
    final c = double.parse(_curr.text);
    final item = widget.edit ??
        Ingredient(_name.text.trim(), _unit.text.trim(),
            double.parse(_target.text), p, c);
    item.previous = p;
    item.current = c;
    item.checked = false; // counts changed, needs a new check
    widget.onSave(item);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final editing = widget.edit != null;
    return Padding(
      // keeps the sheet above the keyboard
      padding: EdgeInsets.fromLTRB(
          20, 20, 20, MediaQuery.of(context).viewInsets.bottom + 20),
      child: SingleChildScrollView(
        child: Form(
          key: _form,
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Text(editing ? widget.edit!.name : 'Add ingredient',
                style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            _field('Name', _name, StockCalculator.checkText,
                number: false, locked: editing),
            _field('Unit (kg, L, pcs)', _unit, StockCalculator.checkText,
                number: false, locked: editing),
            _field('Target level', _target,
                (v) => StockCalculator.checkNumber(v, positive: true),
                locked: editing),
            _field('Previous count', _prev, StockCalculator.checkNumber),
            _field('Current count', _curr, StockCalculator.checkNumber),
            SizedBox(
              width: double.infinity,
              child: FilledButton(onPressed: _save, child: const Text('Save')),
            ),
          ]),
        ),
      ),
    );
  }
}
