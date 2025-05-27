import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:weather_app/components/card_view.dart';
import 'package:weather_app/components/news_tile.dart';
import 'package:weather_app/services/news_service.dart';
import '../models/news.dart';

class BitcoinPage extends StatefulWidget {
  const BitcoinPage({super.key});

  @override
  State<BitcoinPage> createState() => _BitcoinPageState();
}

class _BitcoinPageState extends State<BitcoinPage> {
  final NewsService _newsService = NewsService();
  late Future<List<News>> _bitCoinNewsList;

  @override
  void initState() {
    super.initState();
    _bitCoinNewsList = _newsService.fetchUpdatedBitCoinNews("bitcoin");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        // iconTheme: IconThemeData(
        //   color: Theme.of(context).colorScheme.secondary,
        // ),
        scrolledUnderElevation: 0,
        backgroundColor: Theme.of(context).colorScheme.primary,
        title: Text(
          "Bitcoin News",
          style: GoogleFonts.cutiveMono(
            fontSize: 20,
            // color: Theme.of(context).colorScheme.secondary,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: FutureBuilder(
        future: _bitCoinNewsList,
        builder: (context, snapshot) {
          final bitCoinArticles = snapshot.data;
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: SizedBox(
                height: 25,
                width: 25,
                child: CircularProgressIndicator(
                  color: Theme.of(context).colorScheme.tertiary,
                  strokeWidth: 3,
                ),
              ),
            );
          } else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          } else if (bitCoinArticles == null || bitCoinArticles.isEmpty) {
            return Center(child: Text("No news Available!"));
          } else {
            return ListView.builder(
              itemCount: bitCoinArticles.length,
              itemBuilder: (context, index) {
                final bitCoinNews = bitCoinArticles[index];
                return CardView(
                  shadowColor: Theme.of(context).colorScheme.inversePrimary,
                  color: Theme.of(context).colorScheme.primary,
                  shape: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                  margin: EdgeInsets.all(10),
                  elevation: 4,
                  child: NewsTile(news: bitCoinNews),
                );
              },
            );
          }
        },
      ),
    );
  }
}
