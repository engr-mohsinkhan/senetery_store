// lib/screens/home_screen.dart
import 'package:flutter/material.dart';
import 'category.dart';
import 'store_service.dart';
import 'icon_picker.dart';
import 'icon_registry.dart';
import 'category_items_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _service = StoreService();
  List<Category> _categories = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    final cats = await _service.loadCategories();
    setState(() {
      _categories = cats;
      _loading = false;
    });
  }

  Future<void> _save() => _service.saveCategories(_categories);

  int get _totalProducts => _categories.fold(0, (s, c) => s + c.items.length);
  int get _totalUnits    => _categories.fold(0, (s, c) => s + c.totalQuantity);
  double get _totalValue => _categories.fold(0.0, (s, c) => s + c.totalValue);

  // ── Add / Edit Category ────────────────────────
  void _showCategoryDialog({Category? editing}) {
    final nameCtrl = TextEditingController(text: editing?.name ?? '');
    String pickedIcon = editing?.iconId ?? 'pipe';
    final formKey = GlobalKey<FormState>();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheet) => Padding(
          padding: EdgeInsets.fromLTRB(
              20, 20, 20, MediaQuery.of(ctx).viewInsets.bottom + 20),
          child: Form(
            key: formKey,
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
                  editing == null ? 'New Category' : 'Edit Category',
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: nameCtrl,
                  autofocus: true,
                  decoration: _inputDecor('Category name (e.g. Plumbing)'),
                  validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Required' : null,
                ),
                const SizedBox(height: 16),
                const Text('Choose icon',
                    style: TextStyle(
                        fontWeight: FontWeight.w600, color: Colors.black54)),
                const SizedBox(height: 10),
                IconPickerGrid(
                  selectedId: pickedIcon,
                  onSelected: (id) => setSheet(() => pickedIcon = id),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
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
                          setState(() {
                            if (editing == null) {
                              _categories.add(Category(
                                id: 'c_${DateTime.now().millisecondsSinceEpoch}',
                                name: nameCtrl.text.trim(),
                                iconId: pickedIcon,
                              ));
                            } else {
                              editing.name = nameCtrl.text.trim();
                              editing.iconId = pickedIcon;
                            }
                          });
                          _save();
                          Navigator.pop(ctx);
                        },
                        child: Text(editing == null ? 'Add' : 'Save'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _deleteCategory(Category cat) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Category?'),
        content: Text('Remove "${cat.name}" and all ${cat.items.length} items?'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel')),
          FilledButton(
            style:
            FilledButton.styleFrom(backgroundColor: Colors.redAccent),
            onPressed: () {
              setState(() => _categories.removeWhere((c) => c.id == cat.id));
              _save();
              Navigator.pop(ctx);
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F4F7),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A3C5E),
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Hardware & Plumbing',
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
            Text('Store Inventory',
                style: TextStyle(fontSize: 11, color: Color(0xFFADD8F7))),
          ],
        ),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
        children: [
          // Stats banner
          Container(
            color: const Color(0xFF1A3C5E),
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 18),
            child: Row(
              children: [
                _Stat('Categories', '${_categories.length}'),
                _Stat('Products', '$_totalProducts'),
                _Stat('Units', '$_totalUnits'),
                _Stat('Value', 'PKR ${_totalValue.toStringAsFixed(0)}'),
              ],
            ),
          ),

          // Category grid
          Expanded(
            child: _categories.isEmpty
                ? _EmptyState(onAdd: () => _showCategoryDialog())
                : ListView.builder(
              padding:
              const EdgeInsets.fromLTRB(16, 14, 16, 100),
              itemCount: _categories.length,
              itemBuilder: (_, i) {
                final cat = _categories[i];
                return _CategoryCard(
                  category: cat,
                  onTap: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => CategoryItemsScreen(
                          category: cat,
                          onChanged: () {
                            setState(() {});
                            _save();
                          },
                        ),
                      ),
                    );
                    setState(() {});
                  },
                  onEdit: () =>
                      _showCategoryDialog(editing: cat),
                  onDelete: () => _deleteCategory(cat),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showCategoryDialog(),
        backgroundColor: const Color(0xFF1A3C5E),
        foregroundColor: Colors.white,
        icon: const Icon(Icons.create_new_folder_outlined),
        label: const Text('Add Category'),
      ),
    );
  }
}

// ─── Stats bar ────────────────────────────────────
class _Stat extends StatelessWidget {
  final String label, value;
  const _Stat(this.label, this.value);
  @override
  Widget build(BuildContext context) => Expanded(
    child: Column(children: [
      Text(value,
          style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 14)),
      Text(label,
          style:
          const TextStyle(color: Color(0xFFADD8F7), fontSize: 10)),
    ]),
  );
}

// ─── Category Card ────────────────────────────────
class _CategoryCard extends StatelessWidget {
  final Category category;
  final VoidCallback onTap, onEdit, onDelete;
  const _CategoryCard(
      {required this.category,
        required this.onTap,
        required this.onEdit,
        required this.onDelete});

  @override
  Widget build(BuildContext context) {
    final hw = IconRegistry.byId(category.iconId);
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(children: [
            // Icon bubble
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: hw.color.withOpacity(0.12),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(hw.icon, color: hw.color, size: 28),
            ),
            const SizedBox(width: 14),
            // Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(category.name,
                      style: const TextStyle(
                          fontWeight: FontWeight.w700, fontSize: 16)),
                  const SizedBox(height: 3),
                  Text(
                    '${category.items.length} product${category.items.length == 1 ? '' : 's'}  •  ${category.totalQuantity} units',
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                  Text(
                    'Value: PKR ${category.totalValue.toStringAsFixed(0)}',
                    style: TextStyle(
                        color: hw.color,
                        fontSize: 12,
                        fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
            // Action icons
            Column(children: [
              IconButton(
                icon: const Icon(Icons.edit_outlined,
                    size: 20, color: Colors.blueGrey),
                onPressed: onEdit,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
              const SizedBox(height: 8),
              IconButton(
                icon: const Icon(Icons.delete_outline,
                    size: 20, color: Colors.redAccent),
                onPressed: onDelete,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
            ]),
            const SizedBox(width: 4),
            const Icon(Icons.chevron_right, color: Colors.grey),
          ]),
        ),
      ),
    );
  }
}

// ─── Empty State ──────────────────────────────────
class _EmptyState extends StatelessWidget {
  final VoidCallback onAdd;
  const _EmptyState({required this.onAdd});
  @override
  Widget build(BuildContext context) => Center(
    child: Column(mainAxisSize: MainAxisSize.min, children: [
      Icon(Icons.hardware, size: 72, color: Colors.grey.shade300),
      const SizedBox(height: 12),
      const Text('No categories yet',
          style:
          TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
      const SizedBox(height: 6),
      const Text('Add your first product category below.',
          style: TextStyle(color: Colors.grey)),
      const SizedBox(height: 20),
      FilledButton.icon(
        onPressed: onAdd,
        style: FilledButton.styleFrom(
            backgroundColor: const Color(0xFF1A3C5E)),
        icon: const Icon(Icons.add),
        label: const Text('Add Category'),
      ),
    ]),
  );
}

InputDecoration _inputDecor(String label) => InputDecoration(
  labelText: label,
  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
  contentPadding:
  const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
);