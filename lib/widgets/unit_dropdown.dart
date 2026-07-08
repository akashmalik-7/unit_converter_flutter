import 'package:flutter/material.dart';

class UnitDropdown extends StatelessWidget {
  final String label;
  final List<String> items;
  final String value;
  final Function(String?) onChanged;

  const UnitDropdown({
    super.key,
    required this.label,
    required this.items,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField(
      value: value,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: const Icon(Icons.straighten),
      ),
      items: items.map((unit) {
        return DropdownMenuItem(
          value: unit,
          child: Text(unit),
        );
      }).toList(),
      onChanged: onChanged,
    );
  }
}