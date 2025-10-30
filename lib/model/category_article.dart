class CategoryArticle {
  final String name;
  final String image;

  const CategoryArticle({required this.name, required this.image});
}
List<CategoryArticle> CategoryArticles = [
  CategoryArticle(name: "Sports", image: testimage),
  CategoryArticle(name: "Politics", image: testimage),
  CategoryArticle(name: "Technology", image: testimage),
  CategoryArticle(name: "Science", image: testimage),
  CategoryArticle(name: "Health", image: testimage),
  CategoryArticle(name: "Business", image: testimage),

];
String testimage ="https://images.pexels.com/photos/3970330/pexels-photo-3970330.jpeg";
