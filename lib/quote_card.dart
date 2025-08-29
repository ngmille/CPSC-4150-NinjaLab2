import 'package:flutter/material.dart';
import 'quote.dart';
import 'package:intl/intl.dart';


class QuoteCard extends StatelessWidget {

  final Quote quote;

  QuoteCard({ required this.quote});

  @override
  Widget build(BuildContext context) {
    return Card(
        margin: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 0),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Text(
                quote.text,
                style: TextStyle(
                  fontSize: 18.0,
                  color: Colors.grey[600],
                ),
              ),
              SizedBox(height: 6.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    quote.author,
                    style: TextStyle(
                      fontSize: 14.0,
                      color: Colors.grey[800],
                    ),
                  ),
                  Text(
                    DateFormat('MMM d, yyyy').format(quote.createdAt),
                    style: TextStyle(
                      fontSize: 14.0,
                      color: Colors.grey[800],
                    )
                  ),
                  Chip(
                    label: 
                    Text(
                      quote.category,
                      style: TextStyle(
                          fontSize: 14.0, 
                          color:Color.fromARGB(255, 246, 241, 241)
                        )
                    ),
                    backgroundColor: Colors.blueAccent,
                  ),
                  ],)
                ]
              ),
          ),
        );
  }
}