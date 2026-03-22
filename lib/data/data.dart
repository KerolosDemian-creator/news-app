import 'package:dio/dio.dart';

Future<dynamic> fetchNews(String query) async {
  try {
    final response = await Dio(
      BaseOptions(
        baseUrl: 'https://newsapi.org/v2/',
        queryParameters: {
          'q':query,
          'sortBy': 'publishedAt',
          'pageSize': 20,
          'apiKey': '6d1359c84a6b497f8fed6259d25f512e',
        },
      ),
    ).get('everything');

    return response.data['articles'];
  } catch (e) {
    print(e);
  }
}
