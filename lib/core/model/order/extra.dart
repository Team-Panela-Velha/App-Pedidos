class Extra {
  final int id;
  final String name;
  final double price;
  final int quantity;

  Extra({
    required this.id,
    required this.name,
    required this.price,
    this.quantity = 1,
  });

  factory Extra.fromJson(Map<String, dynamic> json) {
    return Extra(
      id: json['id'],
      name: json['name'],
      price: (json['price'] as num).toDouble(),
      quantity: (json['quantity'] as num?)?.toInt() ?? 1,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'quantity': quantity,
    };
  }
}
