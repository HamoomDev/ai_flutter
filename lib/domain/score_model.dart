class ScoreModel {
  final String name;
  final double score;
  final int playCount;

  ScoreModel({
    required this.name,
    required this.score,
    required this.playCount,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'score': score,
      'playCount': playCount,
    };
  }

  factory ScoreModel.fromMap(Map<String, dynamic> map) {
    return ScoreModel(
      name: map['name'] ?? '',
      score: map['score']?.toDouble() ?? 0.0,
      playCount: map['playCount'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() => toMap();

  factory ScoreModel.fromJson(Map<String, dynamic> json) => ScoreModel.fromMap(json);
}
