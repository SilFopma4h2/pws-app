class HistoricalSource {
  const HistoricalSource({
    required this.title,
    required this.organization,
    this.url,
    this.code,
    this.locator,
    this.reviewNote,
  });

  final String title;
  final String organization;
  final String? url;
  final String? code;
  final String? locator;

  /// Bron geraadpleegd is niet hetzelfde als door leerlingen goedgekeurd.
  final String? reviewNote;
}
