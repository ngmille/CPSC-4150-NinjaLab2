import 'package:flutter/material.dart';
import 'quote.dart';
import 'package:intl/intl.dart';

class QuoteCard extends StatelessWidget {
  final Quote quote;
  final VoidCallback onLike;

  QuoteCard({required this.quote, required this.onLike});

  Color? cardColor(String category) {
    switch (category) {
      case "Motivation":
        return Colors.red[200];
      case "Humor":
        return Colors.yellow[200];
      case "Wisdom":
        return Colors.blue[200];
      default:
        return Colors.white;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 0),
      color: cardColor(quote.category),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    quote.text,
                    style: TextStyle(
                      fontSize: 18.0,
                      color: Colors.black,
                    ),
                  ),
                  Row(
                    children: [
                      IconButton(icon: Icon(Icons.thumb_up), onPressed: onLike),
                      Text(
                        "${quote.likes}",
                      )
                    ],
                  )
                ],
              ),
              SizedBox(height: 6.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    quote.author,
                    style: TextStyle(
                      fontSize: 14.0,
                      color: Colors.black,
                    ),
                  ),
                  Text(DateFormat('MMM d, yyyy').format(quote.createdAt),
                      style: TextStyle(
                        fontSize: 14.0,
                        color: Colors.black,
                      )),
                  Chip(
                    label: Text(quote.category,
                        style: TextStyle(
                            fontSize: 14.0,
                            color: Color.fromARGB(255, 246, 241, 241))),
                    backgroundColor: Colors.blueAccent,
                  ),
                ],
              )
            ]),
      ),
    );
  }
}
