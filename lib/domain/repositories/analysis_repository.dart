import '../entities/analysis_entity.dart';

abstract class AnalysisRepository {
  Future<AnalysisEntity> generateOpener({
    required String profileDescription,
  });

  Future<AnalysisEntity> analyzeChat({
    required String chatTranscript,
  });

  Future<AnalysisEntity> analyzeMistake({
    required String situationDescription,
  });
}
