class GetUsersModel{
  List<GetUsersDataModel>users=[];
GetUsersModel.fromJson(Map<String,dynamic>json){
json["users"].forEach((element){
  users.add(GetUsersDataModel.fromJson(element));
});
}
}
class GetUsersDataModel{
String? username;
String? password;
int?id;
GetUsersDataModel.fromJson(Map<String,dynamic>json){
  username=json["username"]??"";
  password=json["password"]??"";
  id=json["id"]??"";
}
}