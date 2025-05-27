import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:weather_app/models/news.dart';

class NewsPage extends StatelessWidget {
  final News news;
  const NewsPage({super.key, required this.news});

  String _covertToDate(String dateTimeString) {
    DateTime parsed = DateTime.parse(dateTimeString).toLocal();
    return DateFormat('yyyy-MM-dd').format(parsed);
  }

  String _covertToTime(String dateTimeString) {
    DateTime parsed = DateTime.parse(dateTimeString).toLocal();
    return DateFormat('hh:mm a').format(parsed);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.primary,
        // iconTheme: IconThemeData(
        //   color: Theme.of(context).colorScheme.secondary,
        // ),
        title: Text(
          news.title,
          style: TextStyle(
            fontSize: 18,
            // color: Theme.of(context).colorScheme.secondary,
          ),
        ),
      ),
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      news.source,
                      style: TextStyle(
                        fontSize: 16,
                        color: Theme.of(context).colorScheme.tertiary,
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _covertToDate(news.publishedDate),
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.secondary,
                            fontSize: 13,
                          ),
                        ),
                        Text(
                          _covertToTime(news.publishedDate),
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.secondary,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 10),
                Text(
                  news.title,
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                _buildNewsImage(),
                SizedBox(height: 10),
                Text(news.description, style: TextStyle(fontSize: 17)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNewsImage() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Image.network(
        news.imageUrl,
        height: 400,
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            height: 200,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.secondary,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              Icons.broken_image,
              color: Theme.of(context).colorScheme.surface,
              size: 190,
            ),
          );
        },
      ),
    );
  }
}
