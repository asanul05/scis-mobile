import 'package:flutter/material.dart';
import '../widgets/news_card.dart';

class LoggedInHomePage extends StatelessWidget {
  const LoggedInHomePage({super.key});

  // OSCA Update container
  Widget oscaUpdateCard() {
    return Container(
      padding: const EdgeInsets.all(12),
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF4ED),
        border: Border.all(color: const Color(0xFFFFA68F)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          // Icon
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFFFA68F),
              borderRadius: BorderRadius.circular(6),
            ),
            child: const Icon(Icons.warning, color: Colors.white),
          ),
          const SizedBox(width: 12),

          // Texts and button
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "OSCA Update Required",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFC2410C),
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  "Your next revalidation is on January 2026",
                  style: TextStyle(color: Colors.black87),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE74C3C),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Text(
                    "Find OSCA Office",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Reusable news card is provided by widgets/NewsCard

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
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
            const SizedBox(height: 12),
            oscaUpdateCard(),
            const SizedBox(height: 20),

            // News cards (use shared NewsCard widget)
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
