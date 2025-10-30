import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled4/api_service/api_service.dart';
import 'package:untitled4/manager/app_state.dart';
import 'package:untitled4/model/article.dart';

class AppCubit extends Cubit<AppState> {
  AppCubit() : super(InitialState());
  ApiService apiService = ApiService();
  List<Article> articles = [];

  getArticle() async {
    emit(LoadingState());
    try {
      articles = await apiService.getNews();
      emit(SuccessState(articles: articles));
    } catch (e) {
      emit(ErrorState(massage: e.toString()));
      // TODO
    }
  }
}
