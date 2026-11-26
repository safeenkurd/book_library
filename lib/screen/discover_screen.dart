import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../storage/book_provider.dart';
import '../utility/converter.dart';
import '../utility/static_data.dart';
import '../widget/app/empty_state_widget.dart';
import '../widget/book/book_cover_widget.dart';
import '../widget/book/book_open_route.dart';
import '../widget/discover/filter_bottom_sheet_widget.dart';
import '../widget/discover/search_bar_widget.dart';

class DiscoverScreen extends StatefulWidget {
  static const routeName = '/discover-screen';
  const DiscoverScreen({super.key});

  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final pos = _scrollController.position;
    if (pos.pixels >= pos.maxScrollExtent - 240) {
      Provider.of<BookProvider>(context, listen: false).loadMoreDiscover();
    }
  }

  @override
  Widget build(BuildContext context) {
    final bp = Provider.of<BookProvider>(context);
    final paged = bp.pagedDiscoverBooks;
    final total = bp.filteredBooks.length;
    final filtersOn = activeFilterCount(bp);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Discover'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: IconButton(
              tooltip: 'Filters',
              onPressed: () => showFilterBottomSheet(context),
              icon: Badge(
                isLabelVisible: filtersOn > 0,
                label: Text('$filtersOn'),
                backgroundColor: hexToColor(colorAccent),
                child: Icon(
                  Icons.tune_rounded,
                  color: hexToColor(colorInk),
                ),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          const SearchBarWidget(),
          if (filtersOn > 0)
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 4),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    if (bp.category != 'All')
                      _ActiveFilterChip(
                        label: bp.category,
                        onClear: () => bp.category = 'All',
                      ),
                    if (bp.genre != 'All')
                      _ActiveFilterChip(
                        label: bp.genre,
                        onClear: () => bp.genre = 'All',
                      ),
                    if (bp.author != 'All')
                      _ActiveFilterChip(
                        label: bp.author,
                        onClear: () => bp.author = 'All',
                      ),
                    GestureDetector(
                      onTap: bp.clearFilters,
                      child: Text(
                        'Clear all',
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Showing ${paged.length} of $total titles',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: hexToColor(colorTertiary),
                    ),
              ),
            ),
          ),
          Expanded(
            child: !bp.hasBooks
                ? EmptyStateWidget(
                    title: 'No books yet',
                    message: bp.hasLoadError
                        ? bp.loadError
                        : 'Your library is empty.',
                    onRetry: () => bp.loadBooks(),
                  )
                : total == 0
                    ? EmptyStateWidget(
                        title: 'No matches',
                        message: 'Try another search or clear filters.',
                        icon: Icons.search_off_rounded,
                        retryLabel: 'Clear filters',
                        onRetry: bp.clearFilters,
                      )
                    : GridView.builder(
                        controller: _scrollController,
                        padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 20,
                          crossAxisSpacing: 16,
                          childAspectRatio: 0.58,
                        ),
                        itemCount:
                            paged.length + (bp.discoverHasMore ? 1 : 0),
                        itemBuilder: (context, index) {
                          if (index >= paged.length) {
                            return Center(
                              child: bp.discoverLoadingMore
                                  ? SizedBox(
                                      width: 22,
                                      height: 22,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: hexToColor(colorAccent),
                                      ),
                                    )
                                  : TextButton(
                                      onPressed: bp.loadMoreDiscover,
                                      child: Text(
                                        'More',
                                        style: Theme.of(context)
                                            .textTheme
                                            .labelLarge,
                                      ),
                                    ),
                            );
                          }

                          final book =
                              Map<String, dynamic>.from(paged[index] as Map);
                          final tag =
                              bookHeroTag(book, scope: 'discover-$index');
                          return GestureDetector(
                            onTap: () => openBookWithAnimation(
                              context,
                              book,
                              heroTag: tag,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: LayoutBuilder(
                                    builder: (context, constraints) {
                                      return BookCoverWidget(
                                        book: book,
                                        width: constraints.maxWidth,
                                        height: constraints.maxWidth * 1.5,
                                        heroTag: tag,
                                      );
                                    },
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  book['title']?.toString() ?? '',
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(fontSize: 14, height: 1.2),
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  book['author']?.toString() ?? '',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style:
                                      Theme.of(context).textTheme.bodyMedium,
                                ),
                              ],
                            ),
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }
}

class _ActiveFilterChip extends StatelessWidget {
  final String label;
  final VoidCallback onClear;

  const _ActiveFilterChip({required this.label, required this.onClear});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(left: 12, right: 6, top: 6, bottom: 6),
      decoration: BoxDecoration(
        color: hexToColor(colorShelf),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: hexToColor(colorInk),
                ),
          ),
          const SizedBox(width: 2),
          InkWell(
            onTap: onClear,
            borderRadius: BorderRadius.circular(12),
            child: Icon(
              Icons.close_rounded,
              size: 16,
              color: hexToColor(colorSecondary),
            ),
          ),
        ],
      ),
    );
  }
}
