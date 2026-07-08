import 'package:flutter/material.dart';

class ConvertButton extends StatelessWidget {
  final VoidCallback onPressed;

  const ConvertButton({
    super.key,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: FilledButton.icon(
  onPressed: onPressed,
  icon: const Icon(Icons.swap_horiz),
  label: const Text(
    "CONVERT",
    style: TextStyle(
      letterSpacing: 1.2,
      fontWeight: FontWeight.bold,
    ),
  ),
),
    );
  }
}