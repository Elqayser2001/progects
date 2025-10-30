import 'package:flutter/material.dart';
import 'package:shimmer_animation/shimmer_animation.dart';
import 'package:untitled4/model/category_article.dart';
import '../api_service/api_service.dart';
import 'category_widget.dart';
class ListViewBuilerItems extends StatefulWidget {
  ListViewBuilerItems({super.key});

  @override
  State<ListViewBuilerItems> createState() => _ListViewBuilerItemsState();
}

class _ListViewBuilerItemsState extends State<ListViewBuilerItems> {
  ApiService apiService = ApiService();

  List<CategoryArticle>? x = CategoryArticles;

  @override
  Widget build(BuildContext context){

    return x==null?SliverToBoxAdapter(child:CircularProgressIndicator()):
    SliverToBoxAdapter(
      child: SizedBox(
        height: 100,
        child: ListView.builder(
          itemBuilder: (context, int index) {
            return CategoryWidget(x: CategoryArticles[index]);
          },
          itemCount: x!.length,
          scrollDirection: Axis.horizontal,
        ),
      ),
    );
  }
  }



