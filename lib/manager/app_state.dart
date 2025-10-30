import 'package:untitled4/model/article.dart';

abstract class AppState {}
class InitialState extends AppState {}
class LoadingState extends AppState {}


class ErrorState extends AppState {
  final String massage;

  ErrorState({required this.massage});}


class SuccessState extends AppState {
 final List<Article> articles;
  SuccessState({required this.articles});
}
