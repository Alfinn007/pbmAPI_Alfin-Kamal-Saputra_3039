class Product{
  final int? id;
  final String name;
  final int price;
  final String description;

  Product({
    this.id,
    required this.name,
    required this.price,
    required this.description,
});

  factory Product.fromJson(Map<String, dynamic> json){
    return Product(
      id: json['id'],
      name: json['name'],
      price: json['price'] == null ? 0 : (num.tryParse(json['price'].toString())?.round() ?? 0),
      description: json['description'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    'name': name,
    'price': price,
    'description': description,
  };
}

