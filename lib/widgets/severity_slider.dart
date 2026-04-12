import 'package:flutter/material.dart';

class SeveritySlider extends StatelessWidget {
  final int value;
  final ValueChanged<int> onChanged;
  final String? lowLabel;
  final String? highLabel;

  const SeveritySlider({
    super.key,
    required this.value,
    required this.onChanged,
    this.lowLabel,
    this.highLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(lowLabel ?? '0', style: Theme.of(context).textTheme.labelMedium),
            Text('$value', style: Theme.of(context).textTheme.titleLarge),
            Text(highLabel ?? '10', style: Theme.of(context).textTheme.labelMedium),
          ],
        ),
        Slider(
          value: value.toDouble(),
          min: 0, max: 10, divisions: 10,
          onChanged: (v) => onChanged(v.round()),
        ),
      ],
    );
  }
}
