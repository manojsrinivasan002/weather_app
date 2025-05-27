import 'package:flutter/foundation.dart';

class News {
  final String title;
  final String description;
  final String imageUrl;
  final String publishedDate;
  final String source;

  News({
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.publishedDate,
    required this.source,
  });

  factory News.fromJson(Map<String, dynamic> json) {
    return News(
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      imageUrl: json['urlToImage'] ?? '',
      publishedDate: json['publishedAt'] ?? '',
      source: json['source']['name'] ?? '',
    );
  }
}
