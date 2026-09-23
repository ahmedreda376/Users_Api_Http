import 'dart:convert';
import 'package:flutter_application_1/Models/news_model.dart';
import 'package:http/http.dart' as http;

Future<List<NewsModel>> getNews() async {
  var response = await http.get(Uri.parse('https://dummyjson.com/users'));
  try {
    if (response.statusCode == 200) {
      var newsData = jsonDecode(response.body);

      List<NewsModel> newsList = [];

      for (var news in newsData['users']) {
        newsList.add(NewsModel.fromjson(news));
      }
      return newsList;
    } else {
      throw Exception('Error In Your Code');
    }
  } catch (e) {
    throw Exception('Error : $e');
  }
}
