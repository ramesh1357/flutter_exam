class LoginModel {
  String usr;
  String password;

  LoginModel({required this.usr, required this.password});

  Map<String, dynamic> toJson() => {
        "usr": usr,
        "pwd": password,
      };
}
