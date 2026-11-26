import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../utility/converter.dart';
import '../../utility/static_data.dart';
import 'book_cover_widget.dart';
import 'book_open_route.dart';

class BookCardWidget extends StatelessWidget {
  final Map book;
  final double coverWidth;
  final double coverHeight;
  final bool showMeta;
  final String heroTag;

  const BookCardWidget({
    super.key,
    required this.book,
    required this.heroTag,
    this.coverWidth = 118,
    this.coverHeight = 178,
    this.showMeta = true,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => HapticFeedback.selectionClick(),
      onTap: () => openBookWithAnimation(context, book, heroTag: heroTag),
      child: SizedBox(
        width: coverWidth + 8,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            BookCoverWidget(
              book: book,
              width: coverWidth,
              height: coverHeight,
              heroTag: heroTag,
            ),
            if (showMeta) ...[
              const SizedBox(height: 10),
              Text(
                book['title']?.toString() ?? '',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontSize: 13,
                      height: 1.2,
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(height: 3),
              Text(
                book['author']?.toString() ?? '',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontSize: 12,
                      color: hexToColor(colorSecondary),
                    ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
