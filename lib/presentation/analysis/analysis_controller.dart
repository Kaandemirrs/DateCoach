import 'package:flutter_riverpod/flutter_riverpod.dart';

final analysisControllerProvider = Provider<AnalysisController>(
  (ref) => AnalysisController(),
);

class AnalysisController {
  void analyze() {}
}
