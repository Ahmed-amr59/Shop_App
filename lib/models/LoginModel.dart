class LoginModel {
   String? accesstoken;
   int? id;
   String? email;
   String? username;

  LoginModel.fromJson(Map<String, dynamic> json) {
    accesstoken = json["accessToken"] ?? "";
    id = json["id"] ?? 0;
    email = json["email"] ?? "";
    username = json["username"] ?? "";
  }
}
