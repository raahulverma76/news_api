import 'package:flutter_bloc/flutter_bloc.dart';
import '../repositories/news_repository.dart';
import 'news_event.dart';
import 'news_state.dart';

class NewsBloc extends Bloc<NewsEvent, NewsState> {
  final NewsRepository repository;
  NewsBloc(this.repository) : super(NewsLoading()) {
    on<LoadTopHeadlines>((event, emit) async {
      emit(NewsLoading());
      try {
        final data = await repository.fetchFullNews();
        emit(NewsLoaded(data));
      } catch (e) {
        emit(NewsError(e.toString()));
      }
    });


    on<LoadCategoryNews>((event, emit) async {
      emit(NewsLoading());
      try {
        final data = await repository.fetchCategoryNews(event.category);
        emit(NewsLoaded(data));
      } catch (e) {
        emit(NewsError(e.toString()));
      }
    });
    on<LoadFullNews>((event, emit) async {
      emit(NewsLoading());
      try {
        final data = await repository.fetchFullNews();
        emit(NewsLoaded(data));
      } catch (e) {
        emit(NewsError(e.toString()));
      }
    });

  }
}
