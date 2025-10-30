import 'package:flutter/material.dart';
import '../model/category_article.dart';

class CategoryWidget extends StatelessWidget {
  CategoryWidget({super.key, required this.x});
  final CategoryArticle x ;
  @override
  Widget build(BuildContext context) {
    SizedBox(height: 20,);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 0.5),
      child: CircleAvatar(
        radius: 60,
        backgroundColor: Colors.red,
        backgroundImage: NetworkImage(testimage),
        child: Text(
          x.name,
          style: TextStyle(fontSize: 20, color: Colors.white),
        ),
      ),
    );
  }
}
