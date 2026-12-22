import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:news_app/api/api_constants.dart';
import 'package:news_app/api/api_end_points.dart';
import 'package:news_app/core/models/source/Source_response.dart';

import '../core/models/news/News_response.dart';

class ApiManager {
  // https://newsapi.org/v2/top-headlines/sources?apiKey=0cb6614768fe4b76984be3dd5b1bcad5

  static Future<SourceResponse> getSources({required String categoryId}) async {
    try {
      Uri url = Uri.https(ApiConstants.baseUrl, ApiEndPoints.sourceApi, {
        'apiKey': ApiConstants.apiKey,
        'category': categoryId,
      });
      var response = await http.get(url);
      var responseBody = response.body;
      var json = jsonDecode(responseBody);
      return SourceResponse.fromJson(json);
    } catch (e) {
      rethrow;
    }
  }
  //  https://newsapi.org/v2/everything?q=bitcoin&apiKey=0cb6614768fe4b76984be3dd5b1bcad5
  static Future<NewsResponse> getNewsBySourceId(
      {required String sourceId}) async {
    try {
      Uri url = Uri.https(ApiConstants.baseUrl, ApiEndPoints.newsApi, {
        'apiKey': ApiConstants.apiKey,
        'sources': sourceId
      });
      var response = await http.get(url);
      var responseBody = response.body;
      var json = jsonDecode(responseBody);
      return NewsResponse.fromJson(json);
    } catch (e) {
      rethrow;
    }
  }

  static Future<NewsResponse> searchNews({required String query}) async {
    try {
      Uri url = Uri.https(ApiConstants.baseUrl, ApiEndPoints.newsApi, {
        'apiKey': ApiConstants.apiKey,
        'q': query,
      });
      var response = await http.get(url);
      var json = jsonDecode(response.body);
      return NewsResponse.fromJson(json);
    } catch (e) {
      rethrow;
    }
  }
}

