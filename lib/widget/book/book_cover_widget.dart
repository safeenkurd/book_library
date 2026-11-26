import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../utility/converter.dart';
import '../../utility/static_data.dart';

class BookCoverWidget extends StatelessWidget {
  final Map book;
  final double width;
  final double height;
  final bool showShadow;
  /// Must be unique in the current route. Pass the same tag on detail.
  final String? heroTag;

  const BookCoverWidget({
    super.key,
    required this.book,
    this.width = 120,
    this.height = 180,
    this.showShadow = true,
    this.heroTag,
  });

  @override
  Widget build(BuildContext context) {
    final cover = Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6),
        boxShadow: showShadow
            ? [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.18),
                  blurRadius: 18,
                  offset: const Offset(0, 10),
                ),
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.06),
                  blurRadius: 4,
                  offset: const Offset(0, 1),
                ),
              ]
            : null,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(6),
        child: Stack(
          fit: StackFit.expand,
          children: [
            CachedNetworkImage(
              imageUrl: book['cover']?.toString() ?? '',
              fit: BoxFit.cover,
              placeholder: (context, url) => _fallbackCover(book),
              errorWidget: (context, url, error) => _fallbackCover(book),
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: Container(
                width: 3,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: [
                      Colors.black.withValues(alpha: 0.22),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );

    if (heroTag == null) return cover;

    return Hero(
      tag: heroTag!,
      createRectTween: (begin, end) {
        return MaterialRectArcTween(begin: begin, end: end);
      },
      child: Material(
        type: MaterialType.transparency,
        child: cover,
      ),
    );
  }

  Widget _fallbackCover(Map book) {
    return Container(
      color: hexToColor(colorShelf),
      padding: const EdgeInsets.all(12),
      alignment: Alignment.bottomLeft,
      child: Text(
        book['title']?.toString() ?? '',
        maxLines: 4,
        overflow: TextOverflow.ellipsis,
        style: GoogleFonts.literata(
          fontSize: width * 0.12,
          fontWeight: FontWeight.w600,
          color: hexToColor(colorInk),
          height: 1.15,
        ),
      ),
    );
  }
}
