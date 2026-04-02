class AnalysisEntity {
  final String id;
  final String summary;
  final double score;
  final DateTime createdAt;

  const AnalysisEntity({
    required this.id,
    required this.summary,
    required this.score,
    required this.createdAt,
  });
}
