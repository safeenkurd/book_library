import 'package:flutter/material.dart';
import 'book_card_widget.dart';
import 'book_open_route.dart';

class BookShelfWidget extends StatelessWidget {
  final String title;
  final List books;
  final String? subtitle;

  const BookShelfWidget({
    super.key,
    required this.title,
    required this.books,
    this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    if (books.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: Theme.of(context).textTheme.headlineMedium),
              if (subtitle != null) ...[
                const SizedBox(height: 4),
                Text(
                  subtitle!,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 250,
          child: Stack(
            children: [
              // Soft shelf strip
              Positioned(
                left: 0,
                right: 0,
                bottom: 42,
                child: Container(
                  height: 14,
                  margin: const EdgeInsets.symmetric(horizontal: 12),
                  // decoration: BoxDecoration(
                  //   borderRadius: BorderRadius.circular(8),
                  //   gradient: LinearGradient(
                  //     begin: Alignment.topCenter,
                  //     end: Alignment.bottomCenter,
                  //     colors: [
                  //       hexToColor(colorShelf),
                  //       hexToColor(colorDivider),
                  //     ],
                  //   ),
                  //   boxShadow: [
                  //     BoxShadow(
                  //       color: Colors.black.withValues(alpha: 0.06),
                  //       blurRadius: 8,
                  //       offset: const Offset(0, 3),
                  //     ),
                  //   ],
                  // ),
                ),
              ),
              ListView.separated(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
                scrollDirection: Axis.horizontal,
                itemCount: books.length,
                separatorBuilder: (context, index) => const SizedBox(width: 14),
                itemBuilder: (context, index) {
                  final book =
                      Map<String, dynamic>.from(books[index] as Map);
                  final tag = bookHeroTag(
                    book,
                    scope: 'shelf-$title-$index',
                  );
                  return BookCardWidget(book: book, heroTag: tag);
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}
