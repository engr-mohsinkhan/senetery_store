// lib/widgets/icon_registry.dart
import 'package:flutter/material.dart';

/// A single selectable icon entry
class HwIcon {
  final String id;
  final String label;
  final IconData icon;
  final Color color;

  const HwIcon({
    required this.id,
    required this.label,
    required this.icon,
    required this.color,
  });
}

/// All available hardware / plumbing icons
class IconRegistry {
  IconRegistry._();

  static const List<HwIcon> all = [
    // ── Plumbing ─────────────────────────────────
    HwIcon(id: 'pipe',         label: 'Pipe',          icon: Icons.water,                  color: Color(0xFF0077B6)),
    HwIcon(id: 'sink',         label: 'Sink',          icon: Icons.countertops,             color: Color(0xFF0096C7)),
    HwIcon(id: 'faucet',       label: 'Faucet',        icon: Icons.invert_colors,           color: Color(0xFF00B4D8)),
    HwIcon(id: 'valve',        label: 'Valve',         icon: Icons.settings_input_component,color: Color(0xFF0077B6)),
    HwIcon(id: 'shower',       label: 'Shower',        icon: Icons.shower,                  color: Color(0xFF48CAE4)),
    HwIcon(id: 'bathtub',      label: 'Bathtub',       icon: Icons.bathtub,                 color: Color(0xFF90E0EF)),
    HwIcon(id: 'water_drop',   label: 'Water Supply',  icon: Icons.water_drop,              color: Color(0xFF023E8A)),
    HwIcon(id: 'toilet',       label: 'Toilet',        icon: Icons.wc,                      color: Color(0xFF0096C7)),

    // ── Fasteners ────────────────────────────────
    HwIcon(id: 'bolt',         label: 'Bolt',          icon: Icons.bolt,                    color: Color(0xFFF77F00)),
    HwIcon(id: 'nut',          label: 'Nut / Screw',   icon: Icons.settings,                color: Color(0xFFD62828)),
    HwIcon(id: 'anchor',       label: 'Wall Anchor',   icon: Icons.anchor,                  color: Color(0xFF6D6875)),
    HwIcon(id: 'link',         label: 'Chain / Hook',  icon: Icons.link,                    color: Color(0xFF4A4E69)),

    // ── Tools ────────────────────────────────────
    HwIcon(id: 'wrench',       label: 'Wrench',        icon: Icons.build,                   color: Color(0xFF264653)),
    HwIcon(id: 'hammer',       label: 'Hammer',        icon: Icons.hardware,                color: Color(0xFF2A9D8F)),
    HwIcon(id: 'handyman',     label: 'Handyman',      icon: Icons.handyman,                color: Color(0xFF457B9D)),
    HwIcon(id: 'drill',        label: 'Drill / Power', icon: Icons.power_settings_new,      color: Color(0xFFE63946)),
    HwIcon(id: 'carpenter',    label: 'Carpenter',     icon: Icons.carpenter,               color: Color(0xFF6A4C93)),
    HwIcon(id: 'tape',         label: 'Tape Measure',  icon: Icons.straighten,              color: Color(0xFFF4A261)),
    HwIcon(id: 'square',       label: 'Set Square',    icon: Icons.square_foot,             color: Color(0xFF2D6A4F)),
    HwIcon(id: 'cut',          label: 'Cutter',        icon: Icons.content_cut,             color: Color(0xFFE9C46A)),

    // ── Electrical ───────────────────────────────
    HwIcon(id: 'electric',     label: 'Electrical',    icon: Icons.electrical_services,     color: Color(0xFFF4D35E)),
    HwIcon(id: 'cable',        label: 'Cable / Wire',  icon: Icons.cable,                   color: Color(0xFF8338EC)),
    HwIcon(id: 'switch_btn',   label: 'Switch',        icon: Icons.toggle_on,               color: Color(0xFF3A86FF)),
    HwIcon(id: 'lightbulb',    label: 'Lighting',      icon: Icons.lightbulb,               color: Color(0xFFFFBE0B)),

    // ── Building Materials ───────────────────────
    HwIcon(id: 'door',         label: 'Door / Lock',   icon: Icons.door_front_door,         color: Color(0xFF6D4C41)),
    HwIcon(id: 'window',       label: 'Window',        icon: Icons.window,                  color: Color(0xFF78909C)),
    HwIcon(id: 'roofing',      label: 'Roofing',       icon: Icons.roofing,                 color: Color(0xFF37474F)),
    HwIcon(id: 'wall',         label: 'Tiles / Wall',  icon: Icons.grid_view,               color: Color(0xFF795548)),
    HwIcon(id: 'garage',       label: 'Garage',        icon: Icons.garage,                  color: Color(0xFF546E7A)),
    HwIcon(id: 'stairs',       label: 'Stairs / Steel',icon: Icons.stairs,                  color: Color(0xFF607D8B)),

    // ── Safety & Misc ────────────────────────────
    HwIcon(id: 'helmet',       label: 'Safety Gear',   icon: Icons.safety_check,            color: Color(0xFFFF6B35)),
    HwIcon(id: 'fire',         label: 'Fire Safety',   icon: Icons.local_fire_department,   color: Color(0xFFD00000)),
    HwIcon(id: 'storage',      label: 'Storage',       icon: Icons.inventory_2,             color: Color(0xFF52796F)),
    HwIcon(id: 'paint',        label: 'Paint',         icon: Icons.format_paint,            color: Color(0xFF9B5DE5)),
    HwIcon(id: 'category',     label: 'General',       icon: Icons.category,                color: Color(0xFF718355)),

    // ── Electronics ──────────────────────────────
    HwIcon(id: 'plug',         label: 'Plug / Socket', icon: Icons.power,                   color: Color(0xFF3A86FF)),
    HwIcon(id: 'extension',    label: 'Extension Cord',icon: Icons.electrical_services,     color: Color(0xFFEF476F)),
    HwIcon(id: 'battery',      label: 'Battery',       icon: Icons.battery_full,             color: Color(0xFF06D6A0)),
    HwIcon(id: 'fan',          label: 'Fan / AC',      icon: Icons.ac_unit,                  color: Color(0xFF118AB2)),
    HwIcon(id: 'ceiling_fan',  label: 'Ceiling Fan',   icon: Icons.air,                       color: Color(0xFF073B4C)),
    HwIcon(id: 'tv',           label: 'Television',    icon: Icons.tv,                       color: Color(0xFF2B2D42)),
    HwIcon(id: 'radio',        label: 'Radio / Audio', icon: Icons.radio,                    color: Color(0xFF8D99AE)),
    HwIcon(id: 'speaker',      label: 'Speaker',       icon: Icons.speaker,                  color: Color(0xFF4A4E69)),
    HwIcon(id: 'router',       label: 'Router / WiFi', icon: Icons.router,                   color: Color(0xFF3D5A80)),
    HwIcon(id: 'phone',        label: 'Phone / Mobile',icon: Icons.smartphone,               color: Color(0xFF293241)),
    HwIcon(id: 'charger',      label: 'Charger',       icon: Icons.usb,                       color: Color(0xFFEE6C4D)),
    HwIcon(id: 'camera',       label: 'CCTV / Camera', icon: Icons.videocam,                  color: Color(0xFF1B263B)),
    HwIcon(id: 'iron',         label: 'Iron / Heater',  icon: Icons.iron,                     color: Color(0xFFC1121F)),
    HwIcon(id: 'microwave',    label: 'Kitchen Appliance', icon: Icons.microwave,             color: Color(0xFF6D6875)),
    HwIcon(id: 'fuse',         label: 'Fuse / MCB',    icon: Icons.flash_on,                  color: Color(0xFFFFB703)),
    HwIcon(id: 'circuit',      label: 'Circuit Board', icon: Icons.memory,




        color: Color(0xFF3A0CA3)),

    // ── Sanitary & Bath (extra) ──────────────────
    HwIcon(id: 'soap',         label: 'Soap Dispenser',icon: Icons.soap, color: Color(0xFF52B788)),
    HwIcon(id: 'water_filter', label: 'Water Filter',  icon: Icons.filter_alt,                color: Color(0xFF0096C7)),
    HwIcon(id: 'hose',         label: 'Hose / Sprayer',icon: Icons.water_damage,              color: Color(0xFF00B4D8)),
    HwIcon(id: 'towel',        label: 'Bath Fittings', icon: Icons.dry_cleaning,              color: Color(0xFF8ECAE6)),

    // ── Store & General ───────────────────────────
    HwIcon(id: 'cart',         label: 'New Arrival',   icon: Icons.shopping_cart,             color: Color(0xFFE76F51)),
    HwIcon(id: 'tag',          label: 'On Sale',       icon: Icons.sell,                       color: Color(0xFFF4A261)),
    HwIcon(id: 'barcode',      label: 'Barcode',       icon: Icons.qr_code_2,                  color: Color(0xFF264653)),
    HwIcon(id: 'star',         label: 'Best Seller',   icon: Icons.star,                       color: Color(0xFFFFD60A)),
    HwIcon(id: 'gift',         label: 'Bundle / Kit',  icon: Icons.card_giftcard,              color: Color(0xFFEF476F)),
    HwIcon(id: 'truck',        label: 'Delivery',      icon: Icons.local_shipping,             color: Color(0xFF2A9D8F)),
  ];

  static HwIcon byId(String id) =>
      all.firstWhere((e) => e.id == id, orElse: () => all.last);
}