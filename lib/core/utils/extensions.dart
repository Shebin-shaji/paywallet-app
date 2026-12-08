extension StringExtensions on String {
  String get digitsOnly => replaceAll(RegExp(r'\D'), '');

  String get capitalized =>
      isEmpty ? this : '${this[0].toUpperCase()}${substring(1)}';
}

