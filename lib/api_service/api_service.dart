import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../model/article.dart';

class ApiService{
Dio dio = Dio();
getNews()async{
  Response response = await dio.get("https://newsapi.org/v2/top-headlines?country=us&apiKey=87da42f066794bbe9026fec79b9abcd1",);
  Map<String, dynamic> json = response.data;
  List<Article> articles = [];
  for (var item in json["articles"]){
    articles.add(
      Article(
        title: item["title"],
        description: item["description"],
        urlToImage: item["urlToImage"],
        url: item["url"],
      ),
    );
  }
  return articles;
}
}