import 'package:flutter/material.dart';

import '../../shared/widgets/custom_app_bar.dart';
import '../../shared/widgets/primary_button.dart';

class PaywallScreen extends StatelessWidget {
  const PaywallScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Upgrade'),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Unlock premium coaching features'),
            const SizedBox(height: 24),
            PrimaryButton(
              label: 'Continue',
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}
