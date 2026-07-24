// lib/models/item.dart
class Item {
  final String id;
  String name;
  double price;
  int quantity;
  String iconId; // references IconRegistry

  Item({
    required this.id,
    required this.name,
    required this.price,
    required this.quantity,
    this.iconId = 'category',
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'price': price,
    'quantity': quantity,
    'iconId': iconId,
  };

  factory Item.fromJson(Map<String, dynamic> json) => Item(
    id: json['id'],
    name: json['name'],
    price: (json['price'] as num).toDouble(),
    quantity: json['quantity'] as int,
    iconId: json['iconId'] ?? 'category',
  );
}