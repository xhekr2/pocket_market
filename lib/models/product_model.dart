class ProductModel {
  final String name, category, condition, imageUrl;
  final int id, price;
  final bool isFavorite;

  const new({
    required this.name,
    required this.category,
    required this.condition,
    required this.imageUrl,
    required this.id,
    required this.price,
    required this.isFavorite,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) => ProductModel(
    name: json['name'],
    category: json['category'],
    condition: json['condition'],
    imageUrl: json['imageUrl'],
    id: json['id'],
    price: json['price'],
    isFavorite: json['isFavorite'],
  );

  ProductModel copyWith({bool? isFavorite}) => ProductModel(
    name: name,
    category: category,
    condition: condition,
    imageUrl: imageUrl,
    id: id,
    price: price,
    isFavorite: isFavorite ?? this.isFavorite,
  );
}
