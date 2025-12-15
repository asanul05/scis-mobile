import 'package:flutter/material.dart';
import '../widgets/benefits_card.dart';

class BenefitsPage extends StatelessWidget {
  const BenefitsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Benefits Header
            Container(
              margin: const EdgeInsets.only(bottom: 20),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black),
                borderRadius: BorderRadius.circular(8),
                color: Colors.white,
              ),
              child: const Text(
                "Basic Benefits",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),

            // Benefits Cards
            const BenefitsCard(
              title: "Free Medical/Dental Services",
              description: "Diagnostic & laboratory service in all government",
              icon: Icons.favorite,
            ),
            const BenefitsCard(
              title: "20% Discount - Medicines",
              description: "All pharmacies",
              icon: Icons.medical_services,
            ),
            const BenefitsCard(
              title: "20% Discount - Hotels & Restaurants",
              description: "Recreation centers",
              icon: Icons.local_hotel,
            ),
            const BenefitsCard(
              title: "20% Discount - Entertainment",
              description: "Theatres, cinema houses, & concert halls",
              icon: Icons.movie,
            ),
            const BenefitsCard(
              title: "20% Discount - Private Healthcare",
              description: "Medical/dental services, diagnostics & lab fees",
              icon: Icons.health_and_safety,
            ),
            const BenefitsCard(
              title: "20% Discount - Transportation",
              description: "Domestic air, sea travel, & public land transport",
              icon: Icons.directions_bus,
            ),
            const BenefitsCard(
              title: "20% Discount - Funeral Services",
              description: "Funeral & burial services",
              icon: Icons.celebration,
            ),
            const BenefitsCard(
              title: "5% Discount - Basic Necessities",
              description: "Basic necessities & prime commodities",
              icon: Icons.shopping_bag,
            ),
            const BenefitsCard(
              title: "12% Value Added Tax (VAT) Exemption",
              description: "On goods & services with 20% discount",
              icon: Icons.percent,
            ),
            const BenefitsCard(
              title: "5% Discount - Utilities",
              description: "Monthly water & electric (meter under SC name)",
              icon: Icons.electrical_services,
            ),
            const BenefitsCard(
              title: "Loniel Benefits",
              description: "Loniel Beneficiary",
              icon: Icons.people,
            ),
          ],
        ),
      ),
    );
  }
}
