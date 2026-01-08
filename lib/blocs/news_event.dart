
abstract class NewsEvent {}
class LoadFullNews extends NewsEvent {}

class LoadTopHeadlines extends NewsEvent {}

class LoadCategoryNews extends NewsEvent {
  final String category;
  LoadCategoryNews(this.category);
}
