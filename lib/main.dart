import 'package:flutter/material.dart';
import 'quote.dart';
import 'quote_card.dart';

void main() {
  runApp(MaterialApp(home: QuoteList()));
}

class QuoteList extends StatefulWidget {
  const QuoteList({super.key});

  @override
  State<QuoteList> createState() => _QuoteListState();
}

class _QuoteListState extends State<QuoteList> {

  List<Quote> quotes = [
    Quote(author: "Oscar Wilde", text: "Be yourself; everyone else is already taken", category: "philosophical"),
    Quote(author: "Oscar Wilde", text: "I have nothing to declare except my genius", category: "witty"),
    Quote(author: "Oscar Wilde", text: "The truth is rarely pure and never simple", category: "philosophical"),
    Quote(author: "Bob Ross", text: "We don't make mistakes, just happy little accidents", category: "motivational"),
    Quote(author: "John F. Kennedy", text: "We have nothing to fear but fear itself", category: "philosophical"),
    Quote(author: "Mahatma Gandhi", text: "Be the change that you wish to see in the world", category: "motivational"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: Text(
          "Awesome Quotes",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.redAccent,
      ),
      body: Column(
        children: quotes.map((quote) => QuoteCard(quote: quote)).toList(),
      ),
    );
  }
}