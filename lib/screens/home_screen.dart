import 'package:flutter/material.dart';
import 'package:shimmer_animation/shimmer_animation.dart';
import 'package:untitled4/widget/article_builder.dart';
import 'package:untitled4/widget/category_builder.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "News App",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: Colors.black87,
          ),
        ),
        backgroundColor: Colors.teal,
        centerTitle: true,
      ),
      body: CustomScrollView(
        slivers: [
          ListViewBuilerItems(),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(15.0),
              child: Text(
                "General News",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          SliverToBoxAdapter(child: ArticleBuilder()),
          SliverToBoxAdapter(child: SizedBox(height: 10)),

        ],
      ),
    );
  }
}
