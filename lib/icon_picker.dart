// lib/widgets/icon_picker.dart
import 'package:flutter/material.dart';
import 'icon_registry.dart';

/// A scrollable grid of hardware icons.
/// [selectedId] is the currently-picked icon id.
/// [onSelected] fires when user taps a new icon.
class IconPickerGrid extends StatelessWidget {
  final String selectedId;
  final ValueChanged<String> onSelected;

  const IconPickerGrid({
    super.key,
    required this.selectedId,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 220,
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 5,
          mainAxisSpacing: 6,
          crossAxisSpacing: 6,
          childAspectRatio: 1,
        ),
        itemCount: IconRegistry.all.length,
        itemBuilder: (_, i) {
          final hw = IconRegistry.all[i];
          final picked = hw.id == selectedId;
          return Tooltip(
            message: hw.label,
            child: GestureDetector(
              onTap: () => onSelected(hw.id),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                decoration: BoxDecoration(
                  color: picked ? hw.color : hw.color.withOpacity(0.10),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: picked ? hw.color : Colors.transparent,
                    width: 2,
                  ),
                ),
                child: Icon(
                  hw.icon,
                  size: 22,
                  color: picked ? Colors.white : hw.color,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

/// A single compact icon bubble (used on cards)
class HwIconBubble extends StatelessWidget {
  final String iconId;
  final double size;

  const HwIconBubble({super.key, required this.iconId, this.size = 48});

  @override
  Widget build(BuildContext context) {
    final hw = IconRegistry.byId(iconId);
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: hw.color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(size * 0.22),
      ),
      child: Icon(hw.icon, color: hw.color, size: size * 0.5),
    );
  }
}