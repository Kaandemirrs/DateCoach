import 'package:flutter_riverpod/flutter_riverpod.dart';

final paywallControllerProvider = Provider<PaywallController>(
  (ref) => PaywallController(),
);

class PaywallController {
  void purchase() {}
}
