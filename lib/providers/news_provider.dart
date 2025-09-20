import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/news_services.dart';
import '../utils/logger.dart';
import 'package:dio/dio.dart';

// Service provider
final newsServicesProvider = Provider((ref) => NewsServices());

// Language state provider (default: English)
final languageProvider = StateProvider<String>((ref) => 'en');

// Async provider to fetch news based on selected language
final newsProvider = FutureProvider<Response>((ref) async {
  final service = ref.watch(newsServicesProvider);
  final language = ref.watch(languageProvider);

  // Fallback: NewsAPI supports only certain languages
  final supportedLanguages = ['ar', 'de', 'en', 'es', 'fr', 'he', 'it', 'nl', 'no', 'pt', 'ru', 'se', 'ud', 'zh'];
  final lang = supportedLanguages.contains(language) ? language : 'en';

  try {
    final response = await service.fetchNews(language: lang);
    return response;
  } on DioException catch (dioError) {
    // Log detailed Dio error
    logger.e(
      'DioException in newsProvider: ${dioError.message}, status: ${dioError.response?.statusCode}, data: ${dioError.response?.data}',
      error: dioError,
      stackTrace: dioError.stackTrace,
    );
    rethrow;
  } catch (e, stackTrace) {
    // Log unexpected errors
    logger.e('Unexpected error in newsProvider', error: e, stackTrace: stackTrace);
    rethrow;
  }
});



