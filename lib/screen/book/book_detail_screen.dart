import 'package:flutter/material.dart';

import '../../utility/converter.dart';
import '../../utility/static_data.dart';
import '../../widget/book/book_cover_widget.dart';

class BookDetailScreen extends StatelessWidget {
  static const routeName = '/book-detail-screen';
  final Map book;
  final String heroTag;

  const BookDetailScreen({
    super.key,
    required this.book,
    required this.heroTag,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: hexToColor(colorCanvas),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            leading: IconButton(
              icon: const Icon(Icons.close_rounded),
              onPressed: () => Navigator.of(context).maybePop(),
            ),
            title: Text(
              book['category']?.toString() ?? 'Book',
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 40),
              child: Column(
                children: [
                  BookCoverWidget(
                    book: book,
                    width: 180,
                    height: 270,
                    heroTag: heroTag,
                  ),
                  const SizedBox(height: 28),
                  Text(
                    book['title']?.toString() ?? '',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.displayLarge?.copyWith(
                          fontSize: 30,
                          height: 1.15,
                        ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    book['author']?.toString() ?? '',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: hexToColor(colorAccent),
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                  const SizedBox(height: 18),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    alignment: WrapAlignment.center,
                    children: [
                      _metaChip(context, book['genre']?.toString() ?? ''),
                      _metaChip(context, book['category']?.toString() ?? ''),
                      _metaChip(context, yearLabel(book)),
                      _metaChip(
                        context,
                        '${formatRating(book['rating'] ?? 0)} ★',
                      ),
                    ],
                  ),
                  const SizedBox(height: 28),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: hexToColor(colorSurface),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'About',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          book['description']?.toString() ?? '',
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                color: hexToColor(colorSecondary),
                                height: 1.55,
                              ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: hexToColor(colorSurface),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: [
                        _infoRow(context, 'Pages', '${book['pages']}'),
                        _divider(),
                        _infoRow(context, 'Language', '${book['language']}'),
                        _divider(),
                        _infoRow(context, 'ISBN', '${book['isbn']}'),
                        _divider(),
                        _infoRow(context, 'Published', yearLabel(book)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: FilledButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            behavior: SnackBarBehavior.floating,
                            backgroundColor: hexToColor(colorInk),
                            content: const Text(
                              'Reading view can be added next — cover is ready.',
                            ),
                          ),
                        );
                      },
                      style: FilledButton.styleFrom(
                        backgroundColor: hexToColor(colorAccent),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: const Text(
                        'Open Book',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _metaChip(BuildContext context, String label) {
    if (label.isEmpty) return const SizedBox.shrink();
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: hexToColor(colorShelf),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: hexToColor(colorInk),
            ),
      ),
    );
  }

  Widget _infoRow(BuildContext context, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: hexToColor(colorTertiary),
                  ),
            ),
          ),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _divider() =>
      Divider(height: 1, color: hexToColor(colorDivider).withValues(alpha: 0.7));
}
