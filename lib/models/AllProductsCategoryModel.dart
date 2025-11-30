import 'ProductBase.dart';

class AllProductsCategoryModel{
  final List<AllProductsCategoryDataModel> products;
  AllProductsCategoryModel.fromJson(Map<String, dynamic> json)
      : products = (json["products"] as List<dynamic>? ?? [])
      .map((e) => AllProductsCategoryDataModel.fromJson(e as Map<String, dynamic>))
      .toList();
}
class AllProductsCategoryDataModel extends ProductBase {
  final int id;
  final String title;
  final String category;
  final double price;
  final double rating;
  final List<String> images;
  final double? discountPercentage;

  AllProductsCategoryDataModel.fromJson(Map<String, dynamic> json)
      : id = json["id"] as int? ?? 0,
        title = json["title"] as String? ?? "",
        category = json["category"] as String? ?? "",
        price = (json["price"] as num?)?.toDouble() ?? 0.0,
        discountPercentage = (json["discountPercentage"] as num?)?.toDouble(),
        rating = (json["rating"] as num?)?.toDouble() ?? 0.0,
        images = List<String>.from(json["images"] as List? ?? []);
}