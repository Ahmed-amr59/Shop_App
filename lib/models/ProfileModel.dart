class ProfileModel{
  int? id;
  String? firstName;
  String? lastName;
  int? age;
  String? gender;
  String? email;
  String ?phone;
  String ?image;
  String ?username;
  String ?password;
  String ?country;
  ProfileModel.fromJson(Map<String,dynamic>json){
      id=json["id"]??"";
      firstName=json["firstName"]??"";
      lastName=json["lastName"]??"";
      age=json["age"]??"";
      gender=json["gender"]??"";
      email=json["email"]??"";
      phone=json["phone"]??"";
      image=json["image"]??"";
      username=json["username"]??"";
      password=json["password"]??"";
      country=json["country"]??"";
  }
}