import '../../domain/entities/listing.dart';

class ListingModel extends Listing {
  const ListingModel({
    required super.id,
    required super.title,
    required super.description,
    required super.category,
    required super.subCategory,
    super.price,
    required super.createdAt,
    super.brand,
    super.model,
    super.year,
    super.fuel,
    super.kms,
    super.transmission,
    super.purpose,
    super.bhk,
    super.cent,
    super.sqft,
    super.meals,
    super.size,
    super.product,
    super.storage,
    super.condition,
  });

  factory ListingModel.fromJson(Map<String, dynamic> json) {
    return ListingModel(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      category: json['category'] as String,
      subCategory: json['subCategory'] as String,
      price: json['price'] != null ? (json['price'] as num).toDouble() : null,
      createdAt: DateTime.parse(json['createdAt'] as String),
      brand: json['brand'] as String?,
      model: json['model'] as String?,
      year: json['year'] as String?,
      fuel: json['fuel'] as String?,
      kms: json['kms'] as int?,
      transmission: json['transmission'] as String?,
      purpose: json['purpose'] as String?,
      bhk: json['bhk'] as String?,
      cent: json['cent'] != null ? (json['cent'] as num).toDouble() : null,
      sqft: json['sqft'] != null ? (json['sqft'] as num).toDouble() : null,
      meals: json['meals'] as String?,
      size: json['size'] as String?,
      product: json['product'] as String?,
      storage: json['storage'] as String?,
      condition: json['condition'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'category': category,
      'subCategory': subCategory,
      'price': price,
      'createdAt': createdAt.toIso8601String(),
      if (brand != null) 'brand': brand,
      if (model != null) 'model': model,
      if (year != null) 'year': year,
      if (fuel != null) 'fuel': fuel,
      if (kms != null) 'kms': kms,
      if (transmission != null) 'transmission': transmission,
      if (purpose != null) 'purpose': purpose,
      if (bhk != null) 'bhk': bhk,
      if (cent != null) 'cent': cent,
      if (sqft != null) 'sqft': sqft,
      if (meals != null) 'meals': meals,
      if (size != null) 'size': size,
      if (product != null) 'product': product,
      if (storage != null) 'storage': storage,
      if (condition != null) 'condition': condition,
    };
  }
}
