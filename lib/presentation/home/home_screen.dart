import 'package:flutter/material.dart';

import '../../shared/widgets/custom_app_bar.dart';
import '../../shared/widgets/primary_button.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Home'),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            PrimaryButton(
              label: 'First message help',
              onPressed: () {},
            ),
            const SizedBox(height: 16),
            PrimaryButton(
              label: 'Chat help',
              onPressed: () {},
            ),
            const SizedBox(height: 16),
            PrimaryButton(
              label: 'Analysis',
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}
