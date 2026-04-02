import '../../domain/entities/analysis_entity.dart';
import '../../domain/repositories/analysis_repository.dart';
import '../datasources/openai_datasource.dart';

class AnalysisRepositoryImpl implements AnalysisRepository {
  final OpenAIDatasource datasource;

  const AnalysisRepositoryImpl(this.datasource);

  @override
  Future<AnalysisEntity> generateOpener({
    required String profileDescription,
  }) {
    return datasource.generateAnalysis(prompt: profileDescription);
  }

  @override
  Future<AnalysisEntity> analyzeChat({
    required String chatTranscript,
  }) {
    return datasource.generateAnalysis(prompt: chatTranscript);
  }

  @override
  Future<AnalysisEntity> analyzeMistake({
    required String situationDescription,
  }) {
    return datasource.generateAnalysis(prompt: situationDescription);
  }
}
