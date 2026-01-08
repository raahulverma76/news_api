import 'dart:async';
import 'dart:math';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/news_model.dart';

class RandomNewsCubit extends Cubit<NewsArticle?> {
  Timer? _timer;
  RandomNewsCubit() : super(null);

  void start(List<NewsArticle> articles) {
    _timer?.cancel();

    if (articles.isEmpty) {
      emit(null); // do not try random
      return;
    }

    emit(articles[Random().nextInt(articles.length)]);

    _timer = Timer.periodic(const Duration(seconds: 5), (_) {
      emit(articles[Random().nextInt(articles.length)]);
    });
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
