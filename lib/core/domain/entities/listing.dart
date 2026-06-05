import 'package:equatable/equatable.dart';

class Listing extends Equatable {
  final String id;
  final String title;
  final String description;
  final String category;
  final String subCategory;
  final double? price;
  final DateTime createdAt;

  // Optional spec fields
  final String? brand;
  final String? model;
  final String? year;
  final String? fuel;
  final int? kms;
  final String? transmission;
  final String? purpose;
  final String? bhk;
  final double? cent;
  final double? sqft;
  final String? meals;
  final String? size;
  final String? product;
  final String? storage;
  final String? condition;

  const Listing({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.subCategory,
    this.price,
    required this.createdAt,
    this.brand,
    this.model,
    this.year,
    this.fuel,
    this.kms,
    this.transmission,
    this.purpose,
    this.bhk,
    this.cent,
    this.sqft,
    this.meals,
    this.size,
    this.product,
    this.storage,
    this.condition,
  });

  @override
  List<Object?> get props => [
    id,
    title,
    description,
    category,
    subCategory,
    price,
    createdAt,
    brand,
    model,
    year,
    fuel,
    kms,
    transmission,
    purpose,
    bhk,
    cent,
    sqft,
    meals,
    size,
    product,
    storage,
    condition,
  ];
}
