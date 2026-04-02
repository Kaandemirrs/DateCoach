import '../../domain/entities/analysis_entity.dart';

class AnalysisModel extends AnalysisEntity {
  const AnalysisModel({
    required super.id,
    required super.summary,
    required super.score,
    required super.createdAt,
  });

  factory AnalysisModel.fromJson(Map<String, dynamic> json) {
    return AnalysisModel(
      id: json['id'] as String,
      summary: json['summary'] as String,
      score: (json['score'] as num).toDouble(),
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'summary': summary,
      'score': score,
      'created_at': createdAt.toIso8601String(),
    };
  }
}
