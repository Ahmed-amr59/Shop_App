// models/GetUserCartModel.dart
import 'ProductBase.dart';

/// This is the full response from https://dummyjson.com/carts/user/{id}
class GetUserCartsResponse {
  final List<GetUserCartModel> carts;
  final int total;
  final int skip;
  final int limit;

  GetUserCartsResponse.fromJson(Map<String, dynamic> json)
      : carts = (json["carts"] as List<dynamic>)
      .map((e) => GetUserCartModel.fromJson(e as Map<String, dynamic>))
      .toList(),
        total = json["total"] as int? ?? 0,
        skip = json["skip"] as int? ?? 0,
        limit = json["limit"] as int? ?? 0;
}

/// This is ONE cart (inside the "carts" array)
class GetUserCartModel {
  final int id;
  final List<GetUserCartDataModel> products;
  final double total;
  final double discountedTotal;
  final int userId;
  final int totalProducts;
  final int totalQuantity;

  GetUserCartModel.fromJson(Map<String, dynamic> json)
      : id = json["id"] as int? ?? 0,
        products = (json["products"] as List<dynamic>)
            .map((e) => GetUserCartDataModel.fromJson(e as Map<String, dynamic>))
            .toList(),
        total = (json["total"] as num?)?.toDouble() ?? 0.0,
        discountedTotal = (json["discountedTotal"] as num?)?.toDouble() ?? 0.0,
        userId = json["userId"] as int? ?? 0,
        totalProducts = json["totalProducts"] as int? ?? 0,
        totalQuantity = json["totalQuantity"] as int? ?? 0;
}

/// Product inside cart
class GetUserCartDataModel extends ProductBase {
  @override final int id;
  @override final String title;
  @override final double price;
  final int quantity;
  final double total;
  final double discountedTotal;
  final String thumbnail;
  final double _discountPercentage;

  @override String get category => "";
  @override double get rating => 0.0;
  @override List<String> get images => [thumbnail];
  @override double? get discountPercentage => _discountPercentage;

  GetUserCartDataModel.fromJson(Map<String, dynamic> json)
      : id = json["id"] as int,
        title = json["title"] as String,
        price = (json["price"] as num).toDouble(),
        quantity = json["quantity"] as int,
        total = (json["total"] as num).toDouble(),
        discountedTotal = (json["discountedTotal"] as num).toDouble(),
        thumbnail = json["thumbnail"] as String,
        _discountPercentage = (json["discountPercentage"] as num?)?.toDouble() ?? 0.0;
}