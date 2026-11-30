/// Route-eigen tekst zonder GPS- of Flutter-afhankelijkheid.
class LocationText {
  const LocationText({
    required this.teaser,
    required this.shortDescription,
    required this.historyText,
    this.readMoreText,
  });

  final String teaser;
  final String shortDescription;
  final String historyText;
  final String? readMoreText;
}
