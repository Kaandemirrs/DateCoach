import 'package:flutter_riverpod/flutter_riverpod.dart';

final resultControllerProvider = Provider<ResultController>(
  (ref) => ResultController(),
);

class ResultController {
  void shareResult() {}
}
