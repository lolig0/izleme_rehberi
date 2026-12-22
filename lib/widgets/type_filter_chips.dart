import 'package:flutter/material.dart';
import '../models/media_item.dart';

class TypeFilterChips extends StatelessWidget {
  final MediaType? selected;
  final ValueChanged<MediaType?> onChanged;
  const TypeFilterChips({super.key, required this.selected, required this.onChanged});

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.all(8),
        child: Wrap(spacing: 6, children: [
          for (final t in [null, ...MediaType.values])
            ChoiceChip(
              label: Text(t?.label ?? 'Tümü'),
              selected: selected == t,
              onSelected: (_) => onChanged(t),
            ),
        ]),
      );
}
