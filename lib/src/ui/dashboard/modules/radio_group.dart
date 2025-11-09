import 'package:flutter/material.dart';

class RadioGroup<T> extends StatelessWidget {
  final T? groupValue;
  final List<T> values;
  final List<String> labels;
  final ValueChanged<T?> onChanged;

  const RadioGroup({
    super.key,
    required this.groupValue,
    required this.values,
    required this.labels,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(values.length, (index) {
        final value = values[index];
        final label = labels[index];
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Radio<T>(
              value: value,
              groupValue: groupValue,
              onChanged: onChanged,
            ),
            Text(label),
          ],
        );
      }),
    );
  }
}
