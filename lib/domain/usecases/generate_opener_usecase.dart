import '../entities/analysis_entity.dart';
import '../repositories/analysis_repository.dart';

class GenerateOpenerUseCase {
  final AnalysisRepository repository;

  const GenerateOpenerUseCase(this.repository);

  Future<AnalysisEntity> call({
    required String profileDescription,
  }) {
    return repository.generateOpener(profileDescription: profileDescription);
  }
}
