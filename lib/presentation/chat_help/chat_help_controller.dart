import 'package:flutter_riverpod/flutter_riverpod.dart';

final chatHelpControllerProvider = Provider<ChatHelpController>(
  (ref) => ChatHelpController(),
);

class ChatHelpController {
  void analyzeChat() {}
}
