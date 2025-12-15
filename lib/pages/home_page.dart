import 'package:flutter/material.dart';
import '../widgets/news_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            RichText(
              text: const TextSpan(
                children: [
                  TextSpan(
                    text: "Latest ",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  TextSpan(
                    text: "Information",
                    style: TextStyle(
                      color: Color(0xFF210097),
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // News cards
            const NewsCard(
              date: "October 23, 2024",
              title: "Comprehensive Geriatric Training",
              description:
                  "A lecture on GERIATRIC SYNDROME was conducted by Dr. Cathy Usman during the Comprehensive Geriatric Training among health care providers from different municipalities held last October 10, 2024 at City Inn Hotel.",
              views: 102100210,
            ),
            const NewsCard(
              date: "October 20, 2024",
              title: "Health Awareness Seminar",
              description:
                  "A seminar on preventive healthcare was conducted at City Health Center with all participants receiving free health kits.",
              views: 55000,
              height: 200,
            ),
            const NewsCard(
              date: "October 18, 2024",
              title: "Community Nutrition Program",
              description:
                  "The Nutrition Program provided health check-ups and nutritional advice for senior citizens in the local community.",
              views: 32000,
              height: 200,
            ),
            const NewsCard(
              date: "October 15, 2024",
              title: "Vaccination Drive",
              description:
                  "A vaccination drive was held at the City Hall to ensure proper immunization of all residents.",
              views: 48000,
              height: 200,
            ),

            const SizedBox(height: 20),

            // Read more
            const Center(
              child: Text(
                "Click here to read more news items...",
                style: TextStyle(color: Color(0xFFFF0000)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
