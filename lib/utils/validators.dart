class Validators {
  static String? validateNumber(String value) {
    if (value.trim().isEmpty) {
      return "Please enter a value.";
    }

    if (double.tryParse(value) == null) {
      return "Please enter a valid number.";
    }

    return null;
  }
}