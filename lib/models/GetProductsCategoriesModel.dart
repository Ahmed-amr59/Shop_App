class ProductsCategoriesModel{
  List<CategoriesDataModel>categories=[];
  ProductsCategoriesModel.fromJson(List<dynamic>json){
json.forEach((value){
  categories.add(CategoriesDataModel.fromJson(value));
});
  }
}
class CategoriesDataModel {
  String? name;
  String?slug;
  String? url;
  CategoriesDataModel.fromJson(Map<String,dynamic>json){
name=json["name"]??"";
slug=json["slug"]??"";
url=json["url"]??"";
  }
}