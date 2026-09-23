class NewsModel {
  final int id;
  final String name;
  final int age;
  final dynamic email;
  final String username;
  final dynamic password;

  NewsModel({
    required this.id,
    required this.name,
    required this.age,
    this.email,
    required this.username,
    this.password,
  });

  factory NewsModel.fromjson(Map<String, dynamic> news) {
    return NewsModel(
      id: news['id'],
      name: news['firstName'],
      age: news['age'],
      email: news['email'], 
      username: news['username'],
      password: news['password'],
    );
  }
}
