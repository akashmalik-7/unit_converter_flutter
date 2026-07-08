class ConversionService {
  static double convert({
    required double value,
    required String category,
    required String fromUnit,
    required String toUnit,
  }) {
    switch (category) {
      case "Length":
        return _convertLength(value, fromUnit, toUnit);

      case "Weight":
        return _convertWeight(value, fromUnit, toUnit);

      case "Temperature":
        return _convertTemperature(value, fromUnit, toUnit);

      default:
        return value;
    }
  }

  // ---------------- LENGTH ----------------

  static double _convertLength(
      double value, String from, String to) {

    final factors = {
      "Millimeter": 0.001,
      "Centimeter": 0.01,
      "Meter": 1.0,
      "Kilometer": 1000.0,
    };

    double meterValue = value * factors[from]!;
    return meterValue / factors[to]!;
  }

  // ---------------- WEIGHT ----------------

  static double _convertWeight(
      double value, String from, String to) {

    final factors = {
      "Milligram": 0.001,
      "Gram": 1.0,
      "Kilogram": 1000.0,
    };

    double gramValue = value * factors[from]!;
    return gramValue / factors[to]!;
  }

  // ------------- TEMPERATURE -------------

  static double _convertTemperature(
      double value, String from, String to) {

    if (from == to) return value;

    // Celsius
    if (from == "Celsius" && to == "Fahrenheit") {
      return value * 9 / 5 + 32;
    }

    if (from == "Celsius" && to == "Kelvin") {
      return value + 273.15;
    }

    // Fahrenheit
    if (from == "Fahrenheit" && to == "Celsius") {
      return (value - 32) * 5 / 9;
    }

    if (from == "Fahrenheit" && to == "Kelvin") {
      return (value - 32) * 5 / 9 + 273.15;
    }

    // Kelvin
    if (from == "Kelvin" && to == "Celsius") {
      return value - 273.15;
    }

    if (from == "Kelvin" && to == "Fahrenheit") {
      return (value - 273.15) * 9 / 5 + 32;
    }

    return value;
  }
}