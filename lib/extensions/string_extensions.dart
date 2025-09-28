extension StringExtensions on String? {
  bool get isNullOrEmpty => this == null || this!.trim().isEmpty;

  bool get isNotNullOrEmpty => this?.trim().isNotEmpty ?? false;
}
