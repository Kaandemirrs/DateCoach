import 'package:flutter_riverpod/flutter_riverpod.dart';

final onboardingControllerProvider = Provider<OnboardingController>(
  (ref) => OnboardingController(),
);

class OnboardingController {
  void completeOnboarding() {}
}
