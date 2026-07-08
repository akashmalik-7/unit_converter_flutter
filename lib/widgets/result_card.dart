import 'package:flutter/material.dart';

class ResultCard extends StatelessWidget {

  final String result;

  const ResultCard({
    super.key,
    required this.result,
  });

  @override
  Widget build(BuildContext context) {

    return Card(

      elevation: 3,

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),

      child: Padding(

        padding: const EdgeInsets.all(24),

        child: Column(

          children: [

            const Icon(
              Icons.calculate,
              size: 48,
              color: Colors.blue,
            ),

            const SizedBox(height: 16),

            const Text(
              "Converted Value",
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Text(
              result,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

          ],

        ),

      ),

    );

  }

}