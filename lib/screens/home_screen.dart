import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:unit_converter/provider/converter_provider.dart';
import 'package:unit_converter/provider/theme_provider.dart';

import '../widgets/category_dropdown.dart';
import '../widgets/convert_button.dart';
import '../widgets/input_field.dart';
import '../widgets/result_card.dart';
import '../widgets/unit_dropdown.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ConverterProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Unit Converter"),

        actions: [
          Consumer<ThemeProvider>(
            builder: (context, themeProvider, child) {
              return IconButton(
                icon: Icon(
                  themeProvider.isDark ? Icons.light_mode : Icons.dark_mode,
                ),
                onPressed: themeProvider.toggleTheme,
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Container(
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                CategoryDropdown(
                  items: provider.categories,
                  value: provider.selectedCategory,
                  onChanged: (value) => provider.changeCategory(value!),
                ),

                const SizedBox(height: 14),

                InputField(controller: provider.valueController),

                const SizedBox(height: 14),

                UnitDropdown(
                  label: "From Unit",
                  items: provider.units[provider.selectedCategory]!,
                  value: provider.fromUnit,
                  onChanged: (value) => provider.changeFromUnit(value!),
                ),

                const SizedBox(height: 14),

                UnitDropdown(
                  label: "To Unit",
                  items: provider.units[provider.selectedCategory]!,
                  value: provider.toUnit,
                  onChanged: (value) => provider.changeToUnit(value!),
                ),
                const SizedBox(height: 18),

                OutlinedButton.icon(
                  onPressed: provider.swapUnits,

                  icon: const Icon(Icons.swap_vert),

                  label: const Text("Swap Units"),
                ),

                const SizedBox(height: 18),

                ConvertButton(
                  onPressed: () {
                    final error = provider.convert();

                    if (error != null) {
                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(SnackBar(content: Text(error)));
                    }
                  },
                ),
                const SizedBox(height: 18),

                OutlinedButton.icon(
                  onPressed: provider.clear,

                  icon: const Icon(Icons.refresh),

                  label: const Text("Clear"),
                ),
                const SizedBox(height: 18),

                ResultCard(result: provider.result),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
