import 'package:pocket_market_module_a_refactor/models/product_model.dart';

class DetailModel extends ProductModel {
  final String description, tradeTypeLabel, conditionLabel;
  final Map<String, dynamic> seller;

  new({
    required super.name,
    required super.category,
    required super.condition,
    required super.imageUrl,
    required super.id,
    required super.price,
    required super.isFavorite,
    required this.description,
    required this.tradeTypeLabel,
    required this.conditionLabel,
    required this.seller,
  });

  factory DetailModel.fromJson(Map<String, dynamic> json) => DetailModel(
    name: json['name'],
    category: json['category'],
    condition: json['condition'],
    imageUrl: json['imageUrl'],
    id: json['id'],
    price: json['price'],
    isFavorite: json['isFavorite'],
    description: json['description'],
    tradeTypeLabel: json['tradeTypeLabel'],
    conditionLabel: json['conditionLabel'],
    seller: Map<String, dynamic>.from(json['seller']),
  );
}
