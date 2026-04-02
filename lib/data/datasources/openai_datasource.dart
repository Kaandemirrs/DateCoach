import 'package:dio/dio.dart';

import '../../core/errors/failures.dart';
import '../models/analysis_model.dart';

class OpenAIFailure extends Failure {
  const OpenAIFailure(String message) : super(message);
}

class OpenAIDatasource {
  final Dio client;
  final String apiKey;

  OpenAIDatasource({
    required this.client,
    required this.apiKey,
  });

  Future<AnalysisModel> generateAnalysis({
    required String prompt,
  }) async {
    try {
      final response = await client.post<Map<String, dynamic>>(
        '/v1/chat/completions',
        options: Options(
          headers: {
            'Authorization': 'Bearer $apiKey',
          },
        ),
        data: {
          'model': 'gpt-4.1-mini',
          'messages': [
            {
              'role': 'user',
              'content': prompt,
            }
          ],
        },
      );

      final data = response.data ?? {};

      return AnalysisModel(
        id: data['id'] as String? ?? '',
        summary: data['choices']?[0]?['message']?['content'] as String? ??
            'No analysis available',
        score: 0,
        createdAt: DateTime.now(),
      );
    } on DioException catch (e) {
      throw OpenAIFailure(e.message ?? 'OpenAI request failed');
    } catch (e) {
      throw OpenAIFailure(e.toString());
    }
  }
}
