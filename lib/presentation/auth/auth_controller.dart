import 'package:flutter_riverpod/flutter_riverpod.dart';

final authControllerProvider = Provider<AuthController>(
  (ref) => AuthController(),
);

class AuthController {
  void signIn(String email, String password) {}

  void signUp(String email, String password) {}
}
