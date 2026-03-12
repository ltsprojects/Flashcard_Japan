class Kotoba {
  final int id;
  final int bab;
  final String japanese;
  final String reading;
  final String meaning;
  final String audio;

  bool isStarred;
  bool isMastered;

  Kotoba({
    required this.id,
    required this.bab,
    required this.japanese,
    required this.reading,
    required this.meaning,
    required this.audio,
    this.isStarred = false,
    this.isMastered = false,
  });
}