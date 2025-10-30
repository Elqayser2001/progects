import 'package:flutter/material.dart';
import 'package:untitled4/widget/see.dart';
import '../model/article.dart';
import '../model/category_article.dart';

class ArticleWidget extends StatelessWidget {
  const ArticleWidget({super.key, required this.article});

  final Article article;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.0),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.only(
              topRight: Radius.circular(20),
              topLeft: Radius.circular(20),
            ),
            child: Image.network(
              fit: BoxFit.fill,
              article.urlToImage ?? testimage,
            ),
          ),
          SeeMoreText(text: article.title, trimLines: 1),
          Text(
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 16, color: Colors.black54),
            article.description ?? "No description",
          ),
        ],
      ),
    );
  }
}
