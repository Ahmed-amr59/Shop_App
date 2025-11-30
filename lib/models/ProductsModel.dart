import 'ProductBase.dart';

class ProductsModel {
  final List<ProductsDataModel> products;
  ProductsModel.fromJson(Map<String, dynamic> json)
      : products = (json["products"] as List<dynamic>? ?? [])
      .map((e) => ProductsDataModel.fromJson(e as Map<String, dynamic>))
      .toList();
}

class ProductsDataModel extends ProductBase {
  final int id;
  final String title;
  final String category;
  final double price;
  final double rating;
  final List<String> images;
  final double? discountPercentage;

  ProductsDataModel.fromJson(Map<String, dynamic> json)
      : id = json["id"] as int? ?? 0,
        title = json["title"] as String? ?? "",
        category = json["category"] as String? ?? "",
        price = (json["price"] as num?)?.toDouble() ?? 0.0,
        discountPercentage = (json["discountPercentage"] as num?)?.toDouble(),
        rating = (json["rating"] as num?)?.toDouble() ?? 0.0,
        images = List<String>.from(json["images"] as List? ?? []);
}

// class ProductsModel{
//    List<ProductsDataModel>products=[];
//   ProductsModel.fromJson(Map<String,dynamic>json){
//     json["products"].forEach((element){
//       products.add(element);
//     });
//   }
// }
// class ProductsDataModel{
//  late int id;
//  late String title;
//   late String category;
//   late double price;
//   late double rating;
//    List<String>images=[];
//   ProductsDataModel.fromJson(Map<String,dynamic>json){
//       id=json["id"]??0;
//       title=json["title"]??"";
//       category=json["category"]??"";
//       price=json["price"]??0;
//       rating=json["rating"]??0;
//       json["images"].forEach((element){
//         images.add(element);
//       });
//   }
// }