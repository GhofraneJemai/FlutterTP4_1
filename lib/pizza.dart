class Pizza {
  int id;
  String pizzaName;
  String description;
  double price;
  String imageUrl;

  Pizza({
    required this.id,
    required this.pizzaName,
    required this.description,
    required this.price,
    required this.imageUrl,
  });

  Pizza.fromJson(Map<String, dynamic> json)
      : id = json['id'] ?? 0,
        pizzaName = (json['pizzaName'] ?? '').toString(),
        description = (json['description'] ?? '').toString(),
        price = (json['price'] is int)
            ? (json['price'] as int).toDouble()
            : (json['price'] is num)
                ? (json['price'] as num).toDouble()
                : 0.0,
        imageUrl = (json['imageUrl'] ?? '').toString();

  Map<String, dynamic> toJson() => {
        'id': id,
        'pizzaName': pizzaName,
        'description': description,
        'price': price,
        'imageUrl': imageUrl,
      };
}
