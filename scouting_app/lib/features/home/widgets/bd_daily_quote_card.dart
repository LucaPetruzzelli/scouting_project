// Package imports:
import 'package:flutter/material.dart';

/// A card widget that displays a daily quote with its author.
class BDDailyQuoteCard extends StatelessWidget {
  /// Creates a [BDDailyQuoteCard] widget.
  const BDDailyQuoteCard({
    required this.quote,
    required this.author,
    super.key,
  });

  /// The quote text to display.
  final String quote;

  /// The author of the quote.
  final String author;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(quote),
        subtitle: Text('- $author'),
      ),
    );
  }
}
