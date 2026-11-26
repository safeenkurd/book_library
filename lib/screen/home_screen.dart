import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../storage/app_provider.dart';
import '../storage/book_provider.dart';
import '../utility/converter.dart';
import '../utility/static_data.dart';
import '../widget/app/empty_state_widget.dart';
import '../widget/book/book_shelf_widget.dart';
import '../widget/home/featured_header_widget.dart';

class HomeScreen extends StatelessWidget {
  static const routeName = '/home-screen';
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bookProvider = Provider.of<BookProvider>(context);
    final appProvider = Provider.of<AppProvider>(context);
    final opened = bookProvider.recentlyOpenedBooks(appProvider);

    if (!bookProvider.hasBooks) {
      return Scaffold(
        appBar: AppBar(title: const Text('Home')),
        body: EmptyStateWidget(
          title: 'No books yet',
          message: bookProvider.hasLoadError
              ? bookProvider.loadError
              : 'Your library is empty.',
          onRetry: () => bookProvider.loadBooks(),
        ),
      );
    }

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            floating: false,
            title: const Text('Home'),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 16),
                child: Center(
                  child: Text(
                    '${bookProvider.books.length} books',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: hexToColor(colorTertiary),
                        ),
                  ),
                ),
              ),
            ],
          ),
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 8),
                FeaturedHeaderWidget(books: bookProvider.featuredBooks),
                const SizedBox(height: 22),
                BookShelfWidget(
                  title: 'Categories',
                  subtitle: 'Browse by collection',
                  books: _categoryPreviewBooks(bookProvider),
                ),
                if (opened.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  BookShelfWidget(
                    title: 'Continue',
                    subtitle: 'Recently opened',
                    books: opened,
                  ),
                ],
                const SizedBox(height: 8),
                BookShelfWidget(
                  title: 'Recently Added',
                  subtitle: 'Fresh on your shelves',
                  books: bookProvider.recentlyAddedBooks(),
                ),
                BookShelfWidget(
                  title: 'Classics',
                  books: bookProvider.books
                      .where((b) => b['category'] == 'Classics')
                      .take(16)
                      .toList(),
                ),
                BookShelfWidget(
                  title: 'Fantasy & Sci‑Fi',
                  books: bookProvider.books
                      .where(
                        (b) =>
                            b['category'] == 'Fantasy' ||
                            b['category'] == 'Sci-Fi',
                      )
                      .take(16)
                      .toList(),
                ),
                const SizedBox(height: 28),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// One representative book per category for a “categories” shelf.
  List _categoryPreviewBooks(BookProvider bp) {
    final seen = <String>{};
    final out = <Map>[];
    for (final b in bp.books) {
      final cat = b['category']?.toString() ?? '';
      if (cat.isEmpty || seen.contains(cat)) continue;
      seen.add(cat);
      out.add(Map<String, dynamic>.from(b as Map));
    }
    return out;
  }
}
