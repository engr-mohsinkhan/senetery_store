// lib/services/store_service.dart
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'category.dart';
import 'item.dart';

class StoreService {
  static const _key = 'hardware_store_categories';

  Future<List<Category>> loadCategories() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw == null || raw.isEmpty) return _seed();
    try {
      final List decoded = jsonDecode(raw);
      return decoded
          .map((e) => Category.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return _seed();
    }
  }

  Future<void> saveCategories(List<Category> categories) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
        _key, jsonEncode(categories.map((c) => c.toJson()).toList()));
  }

  Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }

  List<Category> _seed() => [
    Category(
      id: 'c1',
      name: 'Plumbing',
      iconId: 'pipe',
      items: [
        Item(id: 'i1', name: '½" PVC Pipe (per ft)', price: 45, quantity: 200, iconId: 'pipe'),
        Item(id: 'i2', name: 'Ball Valve ¾"',        price: 180, quantity: 30,  iconId: 'valve'),
        Item(id: 'i3', name: 'Gate Valve 1"',        price: 320, quantity: 15,  iconId: 'valve'),
        Item(id: 'i4', name: 'Elbow Joint 90°',      price: 25,  quantity: 120, iconId: 'pipe'),
        Item(id: 'i5', name: 'Faucet (single-hole)', price: 850, quantity: 8,   iconId: 'faucet'),
      ],
    ),
    Category(
      id: 'c2',
      name: 'Fasteners',
      iconId: 'bolt',
      items: [
        Item(id: 'i6', name: 'Hex Bolt M10 (pk 50)',  price: 120, quantity: 40, iconId: 'bolt'),
        Item(id: 'i7', name: 'Hex Nut M10 (pk 100)',  price: 80,  quantity: 60, iconId: 'nut'),
        Item(id: 'i8', name: 'Wood Screw 2" (pk 100)',price: 95,  quantity: 55, iconId: 'nut'),
        Item(id: 'i9', name: 'Wall Anchor (pk 20)',   price: 60,  quantity: 80, iconId: 'anchor'),
        Item(id: 'i10',name: 'Washer M8 (pk 100)',   price: 50,  quantity: 90, iconId: 'bolt'),
      ],
    ),
    Category(
      id: 'c3',
      name: 'Tools',
      iconId: 'wrench',
      items: [
        Item(id: 'i11', name: 'Adjustable Wrench 12"', price: 650,  quantity: 10, iconId: 'wrench'),
        Item(id: 'i12', name: 'Claw Hammer 16oz',      price: 480,  quantity: 12, iconId: 'hammer'),
        Item(id: 'i13', name: 'Tape Measure 5m',       price: 250,  quantity: 20, iconId: 'tape'),
        Item(id: 'i14', name: 'Hand Drill',            price: 1200, quantity: 5,  iconId: 'drill'),
      ],
    ),
    Category(
      id: 'c4',
      name: 'Electrical',
      iconId: 'electric',
      items: [
        Item(id: 'i15', name: 'Wire 2.5mm (per m)',   price: 35,  quantity: 500, iconId: 'cable'),
        Item(id: 'i16', name: 'MCB Switch 20A',       price: 280, quantity: 25,  iconId: 'switch_btn'),
        Item(id: 'i17', name: 'LED Bulb 12W',         price: 120, quantity: 60,  iconId: 'lightbulb'),
        Item(id: 'i18', name: 'Junction Box',         price: 90,  quantity: 40,  iconId: 'electric'),
      ],
    ),
  ];
}