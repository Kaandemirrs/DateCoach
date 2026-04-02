import 'package:flutter/material.dart';

import '../../shared/widgets/custom_app_bar.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: CustomAppBar(title: 'Result'),
      body: Center(
        child: Text('Your analysis result will appear here'),
      ),
    );
  }
}
