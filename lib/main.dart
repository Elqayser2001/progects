import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled4/manager/app_cubit.dart';
import 'package:untitled4/screens/home_screen.dart';

main(){runApp(MyApp());}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AppCubit()..getArticle(),
      child: MaterialApp(
        home: HomeScreen(),
      ),
    );
  }
}
