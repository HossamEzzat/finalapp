class ProductModel {
  final int id;
  final String title;
  final String description;
  final String category;
  final double rating;
  final String thumbnail;
  final double price;

  ProductModel({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.rating,
    required this.thumbnail,
    required this.price,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] ?? 0,
      title: json['title'] ?? "Unknown",
      description: json['description'] ?? "Unknown",
      category: json['category'] ?? "Unknown",
      rating: json['rating'] ?? 0.0,
      thumbnail: json['thumbnail'] ?? "",
      price: json['price'] ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'category': category,
      'rating': rating,
      'thumbnail': thumbnail,
      'price': price,
    };
  }
}
