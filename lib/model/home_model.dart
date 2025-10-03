class HomeModel {
  int userId;
  int id;
  String title;
  String body;
  HomeModel({
    required this.body,
    required this.id,
    required this.userId,
    required this.title,
  });
  factory HomeModel.fromJson(Map<String, dynamic> json) {
    return HomeModel(
      body: json["body"]??"",
      id: json['id']?? 0,
      userId: json['userId'] ?? 0,
      title: json['title'] ?? "",
    );
  }
}
