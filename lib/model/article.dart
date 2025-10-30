/* موديل بيانات الخبر نفسه*/
class Article {
  final String title;
  final String? description;
  final String? urlToImage;
  final String url;
  Article({required this.title, required this.description, required this.urlToImage, required this.url});
  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      title: json['title']??'No title',
      description: json['description']??'No description',
      urlToImage: json['urlToImage']??'No image',
      url: json['url']??'No url',
    );
  }
}
