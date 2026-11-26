import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../storage/book_provider.dart';
import '../../utility/converter.dart';
import '../../utility/static_data.dart';

class SearchBarWidget extends StatelessWidget {
  const SearchBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final bookProvider = Provider.of<BookProvider>(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 8),
      child: Container(
        decoration: BoxDecoration(
          color: hexToColor(colorShelf),
          borderRadius: BorderRadius.circular(12),
        ),
        child: TextField(
          onChanged: (v) => bookProvider.query = v,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontSize: 15),
          cursorColor: hexToColor(colorAccent),
          decoration: InputDecoration(
            hintText: 'Search titles, authors, genres',
            hintStyle: TextStyle(color: hexToColor(colorTertiary)),
            prefixIcon: Icon(Icons.search, color: hexToColor(colorSecondary)),
            suffixIcon: bookProvider.query.isEmpty
                ? null
                : IconButton(
                    icon: Icon(Icons.close, color: hexToColor(colorSecondary)),
                    onPressed: () => bookProvider.query = '',
                  ),
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(vertical: 14),
          ),
        ),
      ),
    );
  }
}
