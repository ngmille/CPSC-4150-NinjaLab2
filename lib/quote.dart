class Quote {
  String text;
  String author;
  String category;
  DateTime createdAt;
  int likes = 0;

  Quote(
      {required this.text,
      required this.author,
      required this.category,
      required this.createdAt,
      this.likes = 0});
}
