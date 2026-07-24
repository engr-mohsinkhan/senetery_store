// lib/screens/category_items_screen.dart
import 'package:flutter/material.dart';
import 'category.dart';
import 'item.dart';
import 'icon_picker.dart';
import 'icon_registry.dart';

class CategoryItemsScreen extends StatefulWidget {
  final Category category;
  final VoidCallback onChanged;

  const CategoryItemsScreen({
    super.key,
    required this.category,
    required this.onChanged,
  });

  @override
  State<CategoryItemsScreen> createState() => _CategoryItemsScreenState();
}

class _CategoryItemsScreenState extends State<CategoryItemsScreen> {
  Category get cat => widget.category;

  void _notify() {
    setState(() {});
    widget.onChanged();
  }

  // ── Add / Edit Item ────────────────────────────
  void _showItemDialog({Item? editing}) {
    final nameCtrl = TextEditingController(text: editing?.name ?? '');
    final priceCtrl = TextEditingController(
        text: editing != null ? editing.price.toStringAsFixed(0) : '');
    final qtyCtrl = TextEditingController(
        text: editing != null ? editing.quantity.toString() : '1');
    String pickedIcon = editing?.iconId ?? cat.iconId;
    final formKey = GlobalKey<FormState>();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheet) => Padding(
          padding: EdgeInsets.fromLTRB(
              20, 20, 20, MediaQuery.of(ctx).viewInsets.bottom + 20),
          child: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Handle
                  Center(
                    child: Container(
                      width: 40, height: 4,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    editing == null ? 'Add Item' : 'Edit Item',
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 14),
                  // Name
                  TextFormField(
                    controller: nameCtrl,
                    autofocus: true,
                    decoration: _inputDecor('Item name (e.g. Ball Valve ¾")'),
                    validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Required' : null,
                  ),
                  const SizedBox(height: 10),
                  Row(children: [
                    Expanded(
                      child: TextFormField(
                        controller: priceCtrl,
                        keyboardType: TextInputType.number,
                        decoration: _inputDecor('Price (PKR)'),
                        validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Required' : null,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextFormField(
                        controller: qtyCtrl,
                        keyboardType: TextInputType.number,
                        decoration: _inputDecor('Quantity'),
                        validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Required' : null,
                      ),
                    ),
                  ]),
                  const SizedBox(height: 14),
                  const Text('Choose icon',
                      style: TextStyle(
                          fontWeight: FontWeight.w600, color: Colors.black54)),
                  const SizedBox(height: 10),
                  // ── FIX: bounded height so GridView works inside ScrollView ──
                  SizedBox(
                    height: 160,
                    child: IconPickerGrid(
                      selectedId: pickedIcon,
                      onSelected: (id) => setSheet(() => pickedIcon = id),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(ctx),
                        child: const Text('Cancel'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FilledButton(
                        style: FilledButton.styleFrom(
                            backgroundColor: const Color(0xFF1A3C5E)),
                        onPressed: () {
                          if (!formKey.currentState!.validate()) return;
                          if (editing == null) {
                            cat.items.add(Item(
                              id: 'i_${DateTime.now().millisecondsSinceEpoch}',
                              name: nameCtrl.text.trim(),
                              price: double.tryParse(priceCtrl.text.trim()) ?? 0,
                              quantity: int.tryParse(qtyCtrl.text.trim()) ?? 1,
                              iconId: pickedIcon,
                            ));
                          } else {
                            editing.name = nameCtrl.text.trim();
                            editing.price =
                                double.tryParse(priceCtrl.text.trim()) ??
                                    editing.price;
                            editing.quantity =
                                int.tryParse(qtyCtrl.text.trim()) ??
                                    editing.quantity;
                            editing.iconId = pickedIcon;
                          }
                          _notify();
                          Navigator.pop(ctx);
                        },
                        child: Text(editing == null ? 'Add Item' : 'Save'),
                      ),
                    ),
                  ]),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ── Quick Price Edit ────────────────────────────
  void _showPriceDialog(Item item) {
    final ctrl = TextEditingController(text: item.price.toStringAsFixed(0));
    final formKey = GlobalKey<FormState>();
    showDialog(
      context: context,
      builder: (ctx) =>
          AlertDialog(
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16)),
            title: const Text('Edit Price',
                style: TextStyle(fontWeight: FontWeight.bold)),
            content: Form(
              key: formKey,
              child: TextFormField(
                controller: ctrl,
                keyboardType: TextInputType.number,
                autofocus: true,
                decoration: _inputDecor('New price (PKR)'),
                validator: (v) =>
                (v == null || v
                    .trim()
                    .isEmpty) ? 'Required' : null,
              ),
            ),
            actions: [
              TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text('Cancel')),
              FilledButton(
                style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF1A3C5E)),
                onPressed: () {
                  if (!formKey.currentState!.validate()) return;
                  item.price =
                      double.tryParse(ctrl.text.trim()) ?? item.price;
                  _notify();
                  Navigator.pop(ctx);
                },
                child: const Text('Update'),
              ),
            ],
          ),
    );
  }

  void _deleteItem(Item item) {
    setState(() => cat.items.removeWhere((i) => i.id == item.id));
    widget.onChanged();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${item.name} removed'),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () {
            setState(() => cat.items.add(item));
            widget.onChanged();
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hw = IconRegistry.byId(cat.iconId);
    return Scaffold(
      backgroundColor: const Color(0xFFF2F4F7),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A3C5E),
        foregroundColor: Colors.white,
        title: Row(children: [
          Container(
            width: 30, height: 30,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(hw.icon, color: Colors.white, size: 18),
          ),
          const SizedBox(width: 10),
          Expanded(child: Text(cat.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
                fontWeight: FontWeight.w700, fontSize: 17),))
        ]),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 14),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text('${cat.items.length} items',
                    style: const TextStyle(
                        fontSize: 11, color: Color(0xFFADD8F7))),
                Text('PKR ${cat.totalValue.toStringAsFixed(0)}',
                    style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: Colors.white)),
              ],
            ),
          ),
        ],
      ),
      body: cat.items.isEmpty
          ? _emptyItems()
          : ListView.builder(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 100),
        itemCount: cat.items.length,
        itemBuilder: (_, i) {
          final item = cat.items[i];
          return _ItemCard(
            item: item,
            onIncrement: () {
              item.quantity++;
              _notify();
            },
            onDecrement: () {
              if (item.quantity > 0) {
                item.quantity--;
                _notify();
              }
            },
            onEdit: () => _showItemDialog(editing: item),
            onEditPrice: () => _showPriceDialog(item),
            onDelete: () => _deleteItem(item),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
          onPressed: () => _showItemDialog(),
          backgroundColor: const Color(0xFF1A3C5E),
          foregroundColor: Colors.white,
          icon: const Icon(Icons.add_box_outlined),
          label: const Text('Add Item'),
        ),



    );
  

  }

  Widget _emptyItems() {
    final hw = IconRegistry.byId(cat.iconId);
    return Center(
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Container(
          width: 80, height: 80,
          decoration: BoxDecoration(
            color: hw.color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Icon(hw.icon, color: hw.color, size: 40),
        ),
        const SizedBox(height: 14),
        const Text('No items yet',
            style:
            TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
        const SizedBox(height: 6),
        const Text('Tap the button below to add your first item.',
            style: TextStyle(color: Colors.grey)),
        const SizedBox(height: 20),
        FilledButton.icon(
          onPressed: () => _showItemDialog(),
          style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFF1A3C5E)),
          icon: const Icon(Icons.add),
          label: const Text('Add Item'),
        ),
      ]),
    );
  }
}

// ─── Item Card ────────────────────────────────────
class _ItemCard extends StatelessWidget {
  final Item item;
  final VoidCallback onIncrement, onDecrement, onEdit, onEditPrice, onDelete;

  const _ItemCard({
    required this.item,
    required this.onIncrement,
    required this.onDecrement,
    required this.onEdit,
    required this.onEditPrice,
    required this.onDelete,
  });

  Color get _qtyColor {
    if (item.quantity == 0) return Colors.red;
    if (item.quantity <= 5) return Colors.orange;
    return const Color(0xFF1A3C5E);
  }

  @override
  Widget build(BuildContext context) {
    final hw = IconRegistry.byId(item.iconId);
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Row(children: [
          // Item icon
          Container(
            width: 40, height: 45,
            decoration: BoxDecoration(
              color: hw.color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(hw.icon, color: hw.color, size: 16),
          ),
          const SizedBox(width: 12),

          // Name + price row
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        fontWeight: FontWeight.w700, fontSize: 14)),
                const SizedBox(height: 6),
                Row(children: [
                  // Tappable price chip
                  GestureDetector(
                    onTap: onEditPrice,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: hw.color.withOpacity(0.10),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('PKR ${item.price.toStringAsFixed(0)}',
                              style: TextStyle(
                                  color: hw.color,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 13)),
                          const SizedBox(width: 3),
                          Icon(Icons.edit, size: 11, color: hw.color),
                        ],
                      ),
                    ),
                  ),
                  if (item.quantity == 0) ...[
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 6, vertical: 3),
                      decoration: BoxDecoration(
                        color: Colors.red.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: const Text('Out of stock',
                          style: TextStyle(
                              color: Colors.red,
                              fontSize: 10,
                              fontWeight: FontWeight.w600)),
                    ),
                  ] else if (item.quantity <= 5) ...[
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 6, vertical: 3),
                      decoration: BoxDecoration(
                        color: Colors.orange.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: const Text('Low stock',
                          style: TextStyle(
                              color: Colors.orange,
                              fontSize: 10,
                              fontWeight: FontWeight.w600)),
                    ),
                  ],
                ]),
              ],
            ),
          ),

          // Action + Qty column
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              // Edit / Delete
              Row(children: [
                GestureDetector(
                  onTap: onEdit,
                  child: const Padding(
                    padding: EdgeInsets.all(4),
                    child: Icon(Icons.edit_outlined,
                        size: 15, color: Colors.blueGrey),
                  ),
                ),
                const SizedBox(width: 4),
                GestureDetector(
                  onTap: onDelete,
                  child: const Padding(
                    padding: EdgeInsets.all(4),
                    child: Icon(Icons.delete_outline,
                        size: 15, color: Colors.redAccent),
                  ),
                ),
              ]),
              const SizedBox(height: 6),
              // Qty stepper
              Row(children: [
                _QtyBtn(
                  icon: Icons.remove,
                  enabled: item.quantity > 0,
                  color: hw.color,
                  onTap: onDecrement,
                ),
                SizedBox(
                  width: 20,
                  child: Text('${item.quantity}',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                          color: _qtyColor)),
                ),
                _QtyBtn(
                  icon: Icons.add,

                  enabled: true,
                  color: hw.color,
                  onTap: onIncrement,
                ),
              ]),
            ],
          ),
        ]),
      ),
    );
  }
}

class _QtyBtn extends StatelessWidget {
  final IconData icon;
  final bool enabled;
  final Color color;
  final VoidCallback onTap;
  const _QtyBtn(
      {required this.icon,
        required this.enabled,
        required this.color,
        required this.onTap});

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: enabled ? onTap : null,
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 120),
      width: 30, height: 30,
      decoration: BoxDecoration(
        color: enabled ? color : Colors.grey.shade200,
        borderRadius: BorderRadius.circular(7),
      ),
      child: Icon(icon,
          size: 16, color: enabled ? Colors.white : Colors.grey),
    ),
  );
}

InputDecoration _inputDecor(String label) => InputDecoration(
  labelText: label,
  border:
  OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
  contentPadding:
  const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
);