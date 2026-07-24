import 'item.dart';

class Category {
  final String id;
  String name;
  String iconId; // references IconRegistry
  List<Item> items;

  Category({
    required this.id,
    required this.name,
    this.iconId = 'category',
    List<Item>? items,
  }) : items = items ?? [];

  int get totalQuantity => items.fold(0, (s, i) => s + i.quantity);
  double get totalValue => items.fold(0.0, (s, i) => s + i.price * i.quantity);

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'iconId': iconId,
    'items': items.map((i) => i.toJson()).toList(),
  };

  factory Category.fromJson(Map<String, dynamic> json) => Category(
    id: json['id'],
    name: json['name'],
    iconId: json['iconId'] ?? 'category',
    items: (json['items'] as List<dynamic>)
        .map((i) => Item.fromJson(i as Map<String, dynamic>))
        .toList(),
  );
}