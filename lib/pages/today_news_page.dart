import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:weather_app/components/news_tile.dart';
import 'package:weather_app/models/news.dart';
import 'package:weather_app/services/news_service.dart';
import '../components/card_view.dart';

class TodayNewsPage extends StatefulWidget {
  const TodayNewsPage({super.key});

  @override
  State<TodayNewsPage> createState() => _TodayNewsPageState();
}

class _TodayNewsPageState extends State<TodayNewsPage> {
  final NewsService _newsService = NewsService();

  late Future<List<News>> _todayNews;

  @override
  void initState() {
    super.initState();
    _todayNews = _newsService.fetchUpdatedNews('us');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.primary,
        // iconTheme: IconThemeData(
        //   color: Theme.of(context).colorScheme.secondary,
        // ),
        centerTitle: true,
        title: Text(
          "Today's news",
          style: GoogleFonts.cutiveMono(
            fontSize: 20,
            // color: Theme.of(context).colorScheme.secondary,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: FutureBuilder(
        future: _todayNews,
        builder: (context, snapshot) {
          final todayNewsArticles = snapshot.data;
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
          } else if (todayNewsArticles == null || todayNewsArticles.isEmpty) {
            return Center(child: Text("No news available!"));
          } else {
            return ListView.builder(
              itemCount: todayNewsArticles.length,
              itemBuilder: (context, index) {
                final todayNews = todayNewsArticles[index];
                return CardView(
                  shadowColor: Theme.of(context).colorScheme.inversePrimary,
                  color: Theme.of(context).colorScheme.primary,
                  shape: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                  margin: EdgeInsets.all(10),
                  elevation: 4,
                  child: NewsTile(news: todayNews),
                );
              },
            );
          }
        },
      ),
    );
  }
}
