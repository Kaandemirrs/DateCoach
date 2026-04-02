import '../entities/analysis_entity.dart';
import '../repositories/analysis_repository.dart';

class AnalyzeMistakeUseCase {
  final AnalysisRepository repository;

  const AnalyzeMistakeUseCase(this.repository);

  Future<AnalysisEntity> call({
    required String situationDescription,
  }) {
    return repository.analyzeMistake(
      situationDescription: situationDescription,
    );
  }
}
