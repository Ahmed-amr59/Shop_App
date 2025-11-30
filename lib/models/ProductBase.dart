// lib/models/product_base.dart
abstract class ProductBase {
  int get id;
  String get title;
  String get category;
  double get price;
  double get rating;
  List<String> get images;
  double? get discountPercentage;
}