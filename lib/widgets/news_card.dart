import 'package:flutter/material.dart';

class NewsCard extends StatelessWidget {
  final String date;
  final String title;
  final String description;
  final int views;
  final double height;

  const NewsCard({
    super.key,
    required this.date,
    required this.title,
    required this.description,
    required this.views,
    this.height = 280,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(12, 0, 12, 16),
      child: Material(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          side: const BorderSide(color: Colors.black, width: 1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image placeholderrr
              Container(
                height: height * 0.45,
                width: double.infinity,
                color: Colors.grey[300],
                child: const Center(child: Icon(Icons.image, size: 50)),
              ),

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(date, style: const TextStyle(fontSize: 12)),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(description, style: const TextStyle(fontSize: 13)),
              ),
              const Divider(thickness: 1),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    const Icon(Icons.remove_red_eye, size: 16),
                    const SizedBox(width: 6),
                    Text(views.toString()),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
