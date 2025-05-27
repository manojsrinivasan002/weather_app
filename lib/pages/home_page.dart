import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/models/news.dart';
import 'package:weather_app/pages/bbc_news_page.dart';
import 'package:weather_app/pages/bitcoin_page.dart';
import 'package:weather_app/pages/today_news_page.dart';
import 'package:weather_app/services/news_service.dart';
import 'package:weather_app/themes/theme_provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final NewsService _newsService = NewsService();
  late Future<List<News>> _newsList;

  @override
  void initState() {
    super.initState();
    _newsList = _newsService.fetchUpdatedNews("us");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                Provider.of<ThemeProvider>(
                  context,
                  listen: false,
                ).toggleTheme();
              });
            },
            icon:
                context.read<ThemeProvider>().isDarkMode
                    ? Icon(
                      Icons.dark_mode,
                      color: Theme.of(context).colorScheme.inversePrimary,
                    )
                    : Icon(
                      Icons.sunny,
                      color: Theme.of(context).colorScheme.inversePrimary,
                    ),
          ),
        ],
        // iconTheme: IconThemeData(
        //   color: Theme.of(context).colorScheme.secondary,
        // ),
        scrolledUnderElevation: 0,
        backgroundColor: Theme.of(context).colorScheme.primary,
        title: Text(
          "Welcome",
          style: GoogleFonts.cutiveMono(
            fontSize: 20,
            // color: Theme.of(context).colorScheme.secondary,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      drawer: Drawer(
        shape: OutlineInputBorder(
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(20),
            bottomRight: Radius.circular(20),
          ),
          borderSide: BorderSide.none,
        ),
        backgroundColor: Theme.of(context).colorScheme.surface,
        child: Column(
          children: [
            DrawerHeader(
              padding: EdgeInsets.only(bottom: 10),
              margin: EdgeInsets.only(bottom: 50),
              child: CircleAvatar(
                radius: 70,
                backgroundColor: Theme.of(context).colorScheme.primary,
                child: Icon(
                  Icons.person,
                  size: 80,
                  color: Theme.of(context).colorScheme.secondary,
                ),
              ),
            ),
            ListTile(
              leading: Icon(
                Icons.mail,
                color: Theme.of(context).colorScheme.tertiary,
              ),
              title: Text("Today's news"),
              onTap: () {
                Navigator.push(
                  context,
                  PageRouteBuilder(
                    pageBuilder:
                        (context, animation, secondaryAnimation) =>
                            TodayNewsPage(),
                    transitionsBuilder: (
                      context,
                      animation,
                      secondaryAnimation,
                      child,
                    ) {
                      const begin = Offset(1.0, 0.0);
                      const end = Offset.zero;
                      const curve = Curves.ease;
                      var tween = Tween(
                        begin: begin,
                        end: end,
                      ).chain(CurveTween(curve: curve));
                      var offsetAnimation = animation.drive(tween);
                      return SlideTransition(
                        position: offsetAnimation,
                        child: child,
                      );
                    },
                  ),
                );
              },
            ),
            ListTile(
              leading: Icon(
                Icons.currency_bitcoin,
                color: Theme.of(context).colorScheme.tertiary,
              ),
              title: Text("Bitcoin News"),
              onTap: () {
                Navigator.push(
                  context,
                  PageRouteBuilder(
                    pageBuilder:
                        (context, animation, secondaryAnimation) =>
                            BitcoinPage(),
                    transitionsBuilder: (
                      context,
                      animation,
                      secondaryAnimation,
                      child,
                    ) {
                      const begin = Offset(1.0, 0.0);
                      const end = Offset.zero;
                      const curve = Curves.ease;
                      var tween = Tween(
                        begin: begin,
                        end: end,
                      ).chain(CurveTween(curve: curve));
                      var offsetAnimation = animation.drive(tween);
                      return SlideTransition(
                        position: offsetAnimation,
                        child: child,
                      );
                    },
                  ),
                );
              },
            ),
            ListTile(
              leading: Icon(
                Icons.newspaper,
                color: Theme.of(context).colorScheme.tertiary,
              ),
              title: Text("BBC News"),
              onTap: () {
                Navigator.push(
                  context,
                  PageRouteBuilder(
                    pageBuilder:
                        (context, animation, secondaryAnimation) =>
                            BbcNewsPage(),
                    transitionsBuilder: (
                      context,
                      animation,
                      secondaryAnimation,
                      child,
                    ) {
                      const begin = Offset(1.0, 0.0);
                      const end = Offset.zero;
                      const curve = Curves.ease;
                      var tween = Tween(
                        begin: begin,
                        end: end,
                      ).chain(CurveTween(curve: curve));
                      var offsetAnimation = animation.drive(tween);
                      return SlideTransition(
                        position: offsetAnimation,
                        child: child,
                      );
                    },
                  ),
                );
              },
            ),
          ],
        ),
      ),
      body: Center(child: Text("Nothing to show here!")),
    );
  }
}
