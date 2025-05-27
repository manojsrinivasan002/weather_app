import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:weather_app/components/news_tile.dart';
import 'package:weather_app/services/news_service.dart';

import '../components/card_view.dart';
import '../models/news.dart';

class BbcNewsPage extends StatefulWidget {
  const BbcNewsPage({super.key});

  @override
  State<BbcNewsPage> createState() => _BbcNewsPageState();
}

class _BbcNewsPageState extends State<BbcNewsPage> {
  final NewsService _newsService = NewsService();

  late Future<List<News>> _bbcNewsList;

  @override
  void initState() {
    super.initState();
    _bbcNewsList = _newsService.fetchUpdatedBbcNews("bbc-news");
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
          "BBC News",
          style: GoogleFonts.cutiveMono(
            fontSize: 20,
            // color: Theme.of(context).colorScheme.secondary,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: FutureBuilder(
        future: _bbcNewsList,
        builder: (context, snapshot) {
          final bbcNewsArticles = snapshot.data;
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
          }
          if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }
          if (bbcNewsArticles == null || bbcNewsArticles.isEmpty) {
            return Center(child: Text("No news available!"));
          } else {
            return ListView.builder(
              itemCount: bbcNewsArticles.length,
              itemBuilder: (context, index) {
                final bbcNews = bbcNewsArticles[index];
                return CardView(
                  shadowColor: Theme.of(context).colorScheme.inversePrimary,
                  color: Theme.of(context).colorScheme.primary,
                  shape: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                  margin: EdgeInsets.all(10),
                  elevation: 4,
                  child: NewsTile(news: bbcNews),
                );
              },
            );
          }
        },
      ),
    );
  }
}
