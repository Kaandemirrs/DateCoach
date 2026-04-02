import '../entities/analysis_entity.dart';
import '../repositories/analysis_repository.dart';

class AnalyzeChatUseCase {
  final AnalysisRepository repository;

  const AnalyzeChatUseCase(this.repository);

  Future<AnalysisEntity> call({
    required String chatTranscript,
  }) {
    return repository.analyzeChat(chatTranscript: chatTranscript);
  }
}
