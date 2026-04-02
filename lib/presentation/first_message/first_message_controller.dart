import 'package:flutter_riverpod/flutter_riverpod.dart';

final firstMessageControllerProvider = Provider<FirstMessageController>(
  (ref) => FirstMessageController(),
);

class FirstMessageController {
  void generateOpener() {}
}
