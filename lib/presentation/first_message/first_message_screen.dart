import 'package:flutter/material.dart';

import '../../shared/widgets/custom_app_bar.dart';
import '../../shared/widgets/primary_button.dart';

class FirstMessageScreen extends StatelessWidget {
  const FirstMessageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'First message'),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const TextField(
              decoration: InputDecoration(
                labelText: 'Describe their profile',
              ),
              maxLines: 4,
            ),
            const SizedBox(height: 24),
            PrimaryButton(
              label: 'Generate opener',
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}
