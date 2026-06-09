import 'package:equatable/equatable.dart';

class ProductModel extends Equatable {
  final int id;
  final String title;
  final double price;
  final String image;

  const ProductModel({
    required this.id,
    required this.title,
    required this.price,
    required this.image,
  });

  /// fromJson() converts API JSON response into a ProductModel object.
  /// This is the deserialization process - converting JSON data to Dart objects.
  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] as int,
      title: json['title'] as String,
      price: (json['price'] as num).toDouble(),
      image: json['image'] as String,
    );
  }

  /// Equatable allows us to compare ProductModel instances.
  /// Without Equatable, two ProductModel objects with the same data would not be equal.
  /// This is important for Cubit state comparisons and testing.
  @override
  List<Object?> get props => [id, title, price, image];
}
