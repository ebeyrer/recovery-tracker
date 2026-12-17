// ignore: deprecated_member_use
import 'package:flutter/material.dart';

class SingleChipPicker<T> extends StatelessWidget {
  final List<T> values;
  final String Function(T) labelOf;
  final T? selected;
  final ValueChanged<T> onChanged;
  const SingleChipPicker({
    super.key, required this.values, required this.labelOf,
    required this.selected, required this.onChanged,
  });
  @override
  Widget build(BuildContext context) => Wrap(
    spacing: 8, runSpacing: 8,
    children: [
      for (final v in values)
        ChoiceChip(
          label: Text(labelOf(v)),
          selected: v == selected,
          onSelected: (_) => onChanged(v),
        ),
    ],
  );
}

class MultiChipPicker<T> extends StatelessWidget {
  final List<T> values;
  final String Function(T) labelOf;
  final Set<T> selected;
  final void Function(bool selectedNow) onChanged;
  final bool Function(T) isSelected;
  const MultiChipPicker({
    super.key, required this.values, required this.labelOf,
    required this.selected, required this.onChanged, required this.isSelected,
  });
  @override
  Widget build(BuildContext context) => Wrap(
    spacing: 8, runSpacing: 8,
    children: [
      for (final v in values)
        FilterChip(
          label: Text(labelOf(v)),
          selected: isSelected(v),
          onSelected: onChanged,
        ),
    ],
  );
}
