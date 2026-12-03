import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/categories.dart';
import '../../../core/services/translation_service.dart';

class CategoryBar extends StatelessWidget {
  const CategoryBar({super.key, required this.selected});

  final RxString selected;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 48,
    child: Obx(() {
      final current = selected.value;
      final all = {...languages, ...frameworks};
      final label = all.entries.where((e) => e.value == current).firstOrNull?.key;
      return ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: ActionChip(
              avatar: const Icon(Icons.grid_view_rounded),
              label: Text('Semua kategori'.t),
              onPressed: _openSheet,
            ),
          ),
          _chip('Semua'.t, ''),
          if (label != null) _chip(label, current),
          for (final entry in all.entries)
            if (entry.value != current) _chip(entry.key, entry.value),
        ],
      );
    }),
  );

  Widget _chip(String label, String tag) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 4),
    child: ChoiceChip(
      label: Text(label),
      selected: selected.value == tag,
      onSelected: (_) => selected.value = tag,
    ),
  );

  void _openSheet() => Get.bottomSheet(
    isScrollControlled: true,
    Builder(
      builder: (context) => Container(
        constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.75),
        color: Theme.of(context).colorScheme.surface,
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.all(20),
          children: [
            for (final (title, items) in [('Bahasa'.t, languages), ('Framework'.t, frameworks)]) ...[
              Text(title, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: [
                  for (final entry in items.entries)
                    ChoiceChip(
                      label: Text(entry.key),
                      selected: selected.value == entry.value,
                      onSelected: (_) {
                        Get.back<void>();
                        selected.value = entry.value;
                      },
                    ),
                ],
              ),
              const SizedBox(height: 20),
            ],
          ],
        ),
      ),
    ),
  );
}
