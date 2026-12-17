// ignore: deprecated_member_use
import 'package:flutter/material.dart';

/// A 0–10 slider with labels for both ends.
///
/// Screen readers hear one control: "[semanticLabel]. 0 is [low], 10 is
/// [high]", with the value read as "4 out of 10". Without this, VoiceOver
/// read the value as a percentage ("40%") and gave no hint of what the
/// slider measured.
class SeveritySlider extends StatelessWidget {
  final int value;
  final ValueChanged<int> onChanged;
  final String? lowLabel;
  final String? highLabel;

  /// What the slider measures, for screen readers (for example "Pain score").
  final String? semanticLabel;

  /// Spoken names for the ends when [lowLabel] or [highLabel] don't read
  /// well aloud (for example emoji). Defaults to [lowLabel] and [highLabel].
  final String? lowSemanticLabel;
  final String? highSemanticLabel;

  const SeveritySlider({
    super.key,
    required this.value,
    required this.onChanged,
    this.lowLabel,
    this.highLabel,
    this.semanticLabel,
    this.lowSemanticLabel,
    this.highSemanticLabel,
  });

  /// The spoken value, for example "4 out of 10".
  static String describeValue(num v) => '${v.round()} out of 10';

  /// The spoken label: what is measured, and what each end means.
  String get spokenLabel {
    final low = lowSemanticLabel ?? lowLabel;
    final high = highSemanticLabel ?? highLabel;
    return [
      if (semanticLabel != null && semanticLabel!.isNotEmpty) semanticLabel!,
      if (low != null && high != null) '0 is $low, 10 is $high',
    ].join('. ');
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // The slider announces the value and the ends itself, so the visual
        // labels are hidden from screen readers to avoid reading them twice.
        ExcludeSemantics(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(lowLabel ?? '0', style: Theme.of(context).textTheme.labelMedium),
              Text('$value', style: Theme.of(context).textTheme.titleLarge),
              Text(highLabel ?? '10', style: Theme.of(context).textTheme.labelMedium),
            ],
          ),
        ),
        MergeSemantics(
          child: Semantics(
            label: spokenLabel,
            child: Slider(
              value: value.toDouble(),
              min: 0, max: 10, divisions: 10,
              semanticFormatterCallback: describeValue,
              onChanged: (v) => onChanged(v.round()),
            ),
          ),
        ),
      ],
    );
  }
}
