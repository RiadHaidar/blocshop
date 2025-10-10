import 'package:json_annotation/json_annotation.dart';

part 'get_product_response.g.dart';

@JsonSerializable()
class GetProductResponse {
  final String id;
  final String productCode;
  final String name;
  final String description;
  @JsonKey(name: 'nameArabic')
  final String arabicName;
  @JsonKey(name: 'descriptionArabic')
  final String arabicDescription;
  final String coverPictureUrl;
  final List<String>? productPictures;
  final double price;
  final int stock;
  final double weight;
  final String color;
  final double rating;
  final int reviewsCount;
  final int discountPercentage;
  final String sellerId;
  final List<String> categories;

  GetProductResponse({
    required this.id,
    required this.productCode,
    required this.name,
    required this.description,
    required this.arabicName,
    required this.arabicDescription,
    required this.coverPictureUrl,
    this.productPictures,
    required this.price,
    required this.stock,
    required this.weight,
    required this.color,
    required this.rating,
    required this.reviewsCount,
    required this.discountPercentage,
    required this.sellerId,
    required this.categories,
  });

  factory GetProductResponse.fromJson(Map<String, dynamic> json) =>
      _$GetProductResponseFromJson(json);

  Map<String, dynamic> toJson() => _$GetProductResponseToJson(this);

  // Computed properties
  bool get isInStock => stock > 0;
  bool get hasDiscount => discountPercentage > 0;

  double get finalPrice {
    if (hasDiscount) {
      return price - (price * discountPercentage / 100);
    }
    return price;
  }

  double get savedAmount {
    if (hasDiscount) {
      return price * discountPercentage / 100;
    }
    return 0;
  }
}
