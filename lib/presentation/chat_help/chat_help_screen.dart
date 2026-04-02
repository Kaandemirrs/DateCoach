import 'package:flutter/material.dart';

import '../../shared/widgets/custom_app_bar.dart';
import '../../shared/widgets/primary_button.dart';

class ChatHelpScreen extends StatelessWidget {
  const ChatHelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Chat help'),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const TextField(
              decoration: InputDecoration(
                labelText: 'Paste your chat',
              ),
              maxLines: 6,
            ),
            const SizedBox(height: 24),
            PrimaryButton(
              label: 'Analyze chat',
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}
