import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../storage/book_provider.dart';
import '../../utility/converter.dart';
import '../../utility/static_data.dart';

void showFilterBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: hexToColor(colorSurface),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    builder: (context) {
      return const FilterBottomSheetBody();
    },
  );
}

class FilterBottomSheetBody extends StatelessWidget {
  const FilterBottomSheetBody({super.key});

  @override
  Widget build(BuildContext context) {
    final bp = Provider.of<BookProvider>(context);
    final bottom = MediaQuery.paddingOf(context).bottom;
    final maxH = MediaQuery.sizeOf(context).height * 0.82;

    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: maxH),
      child: Padding(
        padding: EdgeInsets.fromLTRB(20, 10, 20, 16 + bottom),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 36,
                height: 4,
                decoration: BoxDecoration(
                  color: hexToColor(colorDivider),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Filters',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                ),
                TextButton(
                  onPressed: bp.clearFilters,
                  child: Text(
                    'Reset',
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Flexible(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _section(
                      context,
                      title: 'Category',
                      options: [
                        'All',
                        ...bp.categories.map((e) => e.toString()),
                      ],
                      selected: bp.category,
                      onSelected: (v) => bp.category = v,
                    ),
                    _section(
                      context,
                      title: 'Genre',
                      options: [
                        'All',
                        ...bp.genres.map((e) => e.toString()),
                      ],
                      selected: bp.genre,
                      onSelected: (v) => bp.genre = v,
                    ),
                    _section(
                      context,
                      title: 'Author',
                      options: [
                        'All',
                        ...bp.authors.map((e) => e.toString()),
                      ],
                      selected: bp.author,
                      onSelected: (v) => bp.author = v,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: FilledButton(
                onPressed: () => Navigator.pop(context),
                style: FilledButton.styleFrom(
                  backgroundColor: hexToColor(colorAccent),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: Text(
                  'Show ${bp.filteredBooks.length} books',
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _section(
    BuildContext context, {
    required String title,
    required List<String> options,
    required String selected,
    required ValueChanged<String> onSelected,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: options.map((value) {
              final active = value == selected;
              return GestureDetector(
                onTap: () => onSelected(value),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 160),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 9,
                  ),
                  decoration: BoxDecoration(
                    color: active
                        ? hexToColor(colorInk)
                        : hexToColor(colorCanvas),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: active
                          ? hexToColor(colorInk)
                          : hexToColor(colorDivider),
                    ),
                  ),
                  child: Text(
                    value,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: active ? Colors.white : hexToColor(colorInk),
                        ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

int activeFilterCount(BookProvider bp) {
  var n = 0;
  if (bp.category != 'All') n++;
  if (bp.genre != 'All') n++;
  if (bp.author != 'All') n++;
  return n;
}
