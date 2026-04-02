import 'package:flutter/material.dart';

import '../../shared/widgets/custom_app_bar.dart';
import '../../shared/widgets/loading_widget.dart';

class AnalysisScreen extends StatelessWidget {
  const AnalysisScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: CustomAppBar(title: 'Analysis'),
      body: LoadingWidget(),
    );
  }
}
