import 'package:flutter/material.dart';
import '../services/conversion_service.dart';
import '../utils/validators.dart';
import 'package:flutter/services.dart';

class ConverterProvider extends ChangeNotifier {
  final TextEditingController valueController = TextEditingController();

  String selectedCategory = "Length";

  String fromUnit = "Meter";

  String toUnit = "Kilometer";

  String result = "0.0 Kilometer";

  final List<String> categories = ["Length", "Weight", "Temperature"];

  final Map<String, List<String>> units = {
    "Length": ["Millimeter", "Centimeter", "Meter", "Kilometer"],
    "Weight": ["Milligram", "Gram", "Kilogram"],
    "Temperature": ["Celsius", "Fahrenheit", "Kelvin"],
  };

  void changeCategory(String category) {
    selectedCategory = category;

    fromUnit = units[category]!.first;
    toUnit = units[category]![1];

    notifyListeners();
  }

  void changeFromUnit(String value) {
    fromUnit = value;
    notifyListeners();
  }

  void changeToUnit(String value) {
    toUnit = value;
    notifyListeners();
  }

  String? convert() {
    String input = valueController.text;

    String? error = Validators.validateNumber(input);

    if (error != null) {
      return error;
    }

    HapticFeedback.lightImpact();

    double value = double.parse(input);

    double converted = ConversionService.convert(
      value: value,
      category: selectedCategory,
      fromUnit: fromUnit,
      toUnit: toUnit,
    );

    result = "${converted.toStringAsFixed(2)} $toUnit";

    notifyListeners();

    return null;
  }

  void swapUnits() {
    final temp = fromUnit;

    fromUnit = toUnit;

    toUnit = temp;

    notifyListeners();
  }

  void clear() {
    valueController.clear();

    result = "0.0";

    notifyListeners();
  }
}
