import 'package:flutter/material.dart';
import 'quote.dart';
import 'quote_card.dart';

void main() => runApp(MaterialApp(home: QuoteList()));

class QuoteList extends StatefulWidget {
  @override
  _QuoteListState createState() => _QuoteListState();
}

class _QuoteListState extends State<QuoteList> {
  List<Quote> quotes = [
    Quote(
        author: 'Oscar Wilde',
        text: 'Be yourself; everyone else is already taken',
        category: 'Motivation',
        createdAt: DateTime(1967)),
    Quote(
        author: 'Oscar Wilde',
        text: 'I have nothing to declare except my genius',
        category: 'Humor',
        createdAt: DateTime(2025, 8, 29)),
    Quote(
        author: 'Oscar Wilde',
        text: 'The truth is rarely pure and never simple',
        category: 'Wisdom',
        createdAt: DateTime(1895, 2, 14))
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: Text('Awesome Quotes'),
        centerTitle: true,
        backgroundColor: Colors.redAccent,
      ),
      body: Column(
        children: quotes
            .map((quote) => QuoteCard(
                quote: quote,
                onLike: () {
                  setState(() {
                    quote.likes++;
                  });
                }))
            .toList(),
      ),
    );
  }
}
