import 'package:dio/dio.dart';
import '../constants/constants.dart';
import '../utils/logger.dart';

class NewsServices {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: ApiUrls.baseUrl, // e.g., 'https://newsapi.org/v2'
      responseType: ResponseType.json,
    ),
  );

  // Fetch news with dynamic language
Future<Response> fetchNews({
  required String language,
  String? nextPage,
}) async {
  try {
    final lang = (language == 'sn') ? 'en' : language;

    final queryParams = {
      'apikey': ApiKeys.newsApiKey,
      'q': 'environment OR sustainability OR climate OR weather',
      'category': 'environment',
      'language': lang,
    };

    if (nextPage != null) {
      queryParams['page'] = nextPage;
    }

    final response = await _dio.get(
      ApiUrls.baseUrl,
      queryParameters: queryParams,
    );

    return response;
  } on DioException catch (e) {
    logger.e('DioException fetching news: ${e.message}', error: e, stackTrace: e.stackTrace);
    rethrow;
  } catch (e, stackTrace) {
    logger.e('Unexpected error fetching news', error: e, stackTrace: stackTrace);
    rethrow;
  }
}
}