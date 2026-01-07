import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:news_app/models/categories_news_model.dart';
import 'package:news_app/models/news_channels_headlines_model.dart';


class NewsRepository {


  Future<NewsChannelsHeadlinesModel> fetchNewChannelHeadlinesApi(
      String channelName) async {
    String url = 'https://newsapi.org/v2/top-headlines?sources=$channelName&apiKey=8696bcdf4bbe433b8f651ac58c71db7d';
    print(url);
    final response = await http.get(Uri.parse(url));
    if (kDebugMode) {
      print(response.body);
    }
    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      return NewsChannelsHeadlinesModel.fromJson(body);
    }
    throw Exception('Error');
  }



  Future<CategoriesNewsModel> FetchCategoriesNewsApi(
  String category) async {
  String url = 'https://newsapi.org/v2/everything?q=${category}&apiKey=8696bcdf4bbe433b8f651ac58c71db7d';
  print(url);
  final response = await http.get(Uri.parse(url));
  if (kDebugMode) {
  print(response.body);
  }
  if (response.statusCode == 200) {
  final body = jsonDecode(response.body);
  return CategoriesNewsModel.fromJson(body);
  }
  throw Exception('Error');
  }

}
