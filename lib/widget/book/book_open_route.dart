import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../screen/book/book_detail_screen.dart';
import '../../storage/app_provider.dart';

/// Unique per on-screen instance so shelves can show the same book twice.
String bookHeroTag(Map book, {required String scope}) =>
    'book-cover-${book['id']}-$scope';

/// Opens book detail with a smooth Hero cover flight + soft fade.
void openBookWithAnimation(
  BuildContext context,
  Map book, {
  required String heroTag,
}) {
  Provider.of<AppProvider>(context, listen: false)
      .markRecent(book['id'].toString());

  Navigator.of(context).push(
    PageRouteBuilder(
      transitionDuration: const Duration(milliseconds: 480),
      reverseTransitionDuration: const Duration(milliseconds: 380),
      pageBuilder: (context, animation, secondaryAnimation) {
        return BookDetailScreen(book: book, heroTag: heroTag);
      },
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final fade = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
          reverseCurve: Curves.easeInCubic,
        );
        final slide = Tween<Offset>(
          begin: const Offset(0, 0.04),
          end: Offset.zero,
        ).animate(fade);

        return FadeTransition(
          opacity: fade,
          child: SlideTransition(position: slide, child: child),
        );
      },
    ),
  );
}
