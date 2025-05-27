import 'package:dio/dio.dart';
import 'package:weather_app/models/news.dart';

class NewsService {
  final Dio _dio = Dio();

  Future<List<News>> fetchUpdatedNews(String country) async {
    try {
      final response = await _dio.get(
        'https://newsapi.org/v2/top-headlines',
        queryParameters: {
          'country': country,
          'apiKey': '8ff386c14c224bff8c6bf7bbb0f89b16',
        },
      );
      final List<dynamic> data = response.data['articles'];
      return data.map((e) => News.fromJson(e)).toList();
    } on DioException catch (e) {
      final code = e.response?.statusCode;
      if (code == 400) {
        throw Exception("Bad Request (400)");
      } else if (code == 404) {
        throw Exception(
          "Not Found (404): The requested resource was not found",
        );
      } else if (code == 500) {
        throw Exception(
          "Internal Server Error (500): Something went wrong on the server.",
        );
      } else {
        throw Exception("Network error: $e");
      }
    }
  }

  Future<List<News>> fetchUpdatedBitCoinNews(String q) async {
    final response = await _dio.get(
      'https://newsapi.org/v2/everything',
      queryParameters: {'q': q, 'apiKey': '8ff386c14c224bff8c6bf7bbb0f89b16'},
    );
    final List<dynamic> bitCoinData = response.data['articles'];
    return bitCoinData.map((e) => News.fromJson(e)).toList();
  }

  Future<List<News>> fetchUpdatedBbcNews(String sources) async {
    final response = await _dio.get(
      'https://newsapi.org/v2/top-headlines',
      queryParameters: {
        'sources': sources,
        'apiKey': '8ff386c14c224bff8c6bf7bbb0f89b16',
      },
    );
    final List<dynamic> bbcNewsData = response.data['articles'];
    return bbcNewsData.map((e) => News.fromJson(e)).toList();
  }
}
