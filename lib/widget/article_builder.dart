import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer_animation/shimmer_animation.dart';
import 'package:untitled4/manager/app_cubit.dart';
import '../manager/app_state.dart';

import 'article_widget.dart';

class ArticleBuilder extends StatelessWidget {

  const ArticleBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppCubit, AppState>(
      builder: (context, state) {
        if (state is SuccessState) {
          return ListView.builder(
            physics: NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemBuilder: (context, int index) {
              return ArticleWidget(article: state.articles[index]);
            },
            itemCount: state.articles.length,
          );
        } else if (state is ErrorState) {
          return Center(child: Text('Error: ${state.massage}'));
        }
        return Center(child:Shimmer(child: Container(height: 900,width: double.infinity,color: Colors.deepPurple,),duration: Duration(minutes: 1),));
      },
    );
  }
}
