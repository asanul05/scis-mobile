import 'package:flutter/material.dart';
import '../widgets/benefits_card.dart';
import '../widgets/history_card.dart';

class LoggedInBenefitsPage extends StatefulWidget {
  const LoggedInBenefitsPage({super.key});

  @override
  State<LoggedInBenefitsPage> createState() => _LoggedInBenefitsPageState();
}

class _LoggedInBenefitsPageState extends State<LoggedInBenefitsPage> {
  bool showHistory = false;

  // basoic benefits
  final List<Map<String, dynamic>> basicBenefits = [
    {
      "title": "Free Medical/Dental Services",
      "description": "Diagnostic & laboratory service in all government",
      "icon": Icons.favorite,
    },
    {
      "title": "20% Discount - Medicines",
      "description": "All pharmacies",
      "icon": Icons.medical_services,
    },
    {
      "title": "20% Discount - Hotels & Restaurants",
      "description": "Recreation centers",
      "icon": Icons.local_hospital,
    },
    {
      "title": "20% Discount - Entertainment",
      "description": "Theatres, cinema houses, & concert halls",
      "icon": Icons.discount,
    },
    {
      "title": "20% Discount - Private Healthcare",
      "description": "Medical/dental services, diagnostics & lab fees",
      "icon": Icons.attach_money,
    },
    {
      "title": "20% Discount - Transportation",
      "description": "Domestic air, sea travel, & public land transport",
      "icon": Icons.directions_bus,
    },
    {
      "title": "20% Discount - Funeral Services",
      "description": "Funeral & burial services",
      "icon": Icons.fastfood,
    },
    {
      "title": "5% Discount - Basic Necessities",
      "description": "Basic necessities & prime commodities",
      "icon": Icons.home,
    },
    {
      "title": "12% Value Added Tax (VAT) Exemption",
      "description": "On goods & services with 20% discount",
      "icon": Icons.warning,
    },
    {
      "title": "5% Discount - Utilities",
      "description": "Monthly water & electric (meter under SC name)",
      "icon": Icons.self_improvement,
    },
    {
      "title": "Loniel Benefits",
      "description": "Loniel Beneficiary",
      "icon": Icons.people,
    },
  ];

  // benefits history
  final List<Map<String, String>> benefitsHistory = [
    {
      "title": "SSS Monthly Pension",
      "desc": "SSS - Direct Deposit",
      "date": "Oct 21, 2025",
      "time": "12:00 am",
      "amount": "₱5,500.00",
    },
    {
      "title": "Octogenarian Cash Incentive(Ages 80-89)",
      "desc": "OSCA - Zamboanga City",
      "date": "Oct 21, 2025",
      "time": "09:00 am",
      "amount": "₱5,000.00",
    },
    {
      "title": "Medical Assistance",
      "desc": "Hospital reimbursement",
      "date": "Nov 05, 2024",
      "time": "10:30 am",
      "amount": "₱3,000.00",
    },
    {
      "title": "SSS Bonus",
      "desc": "Year-end bonus",
      "date": "Dec 20, 2024",
      "time": "11:00 am",
      "amount": "₱8,000.00",
    },
    {
      "title": "Funeral Benefit",
      "desc": "Claim approved",
      "date": "Aug 12, 2024",
      "time": "02:00 pm",
      "amount": "₱5,000.00",
    },
    {
      "title": "Medicine Consultation",
      "desc": "Zamboanga City Medical Center",
      "date": "Oct 18, 2025",
      "time": "10:00 am",
      "amount": "₱1,500.00",
    },
    {
      "title": "Loniel Support",
      "desc": "Direct deposit",
      "date": "Jul 01, 2024",
      "time": "01:00 pm",
      "amount": "₱4,500.00",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Tabs
            Row(
              children: [
                GestureDetector(
                  onTap: () {
                    setState(() {
                      showHistory = false;
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: showHistory
                          ? Colors.white
                          : const Color(0xFF000082),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      "Basic Benefits",
                      style: TextStyle(
                        color: showHistory ? Colors.black : Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      showHistory = true;
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: showHistory
                          ? const Color(0xFF000082)
                          : Colors.white,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      "Benefits History",
                      style: TextStyle(
                        color: showHistory ? Colors.white : Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),
            if (showHistory)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Recent Benefits",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF000082),
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...benefitsHistory.map(
                    (e) => HistoryCard(
                      title: e['title']!,
                      desc: e['desc']!,
                      date: e['date']!,
                      time: e['time']!,
                      amount: e['amount']!,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Center(
                    child: Text(
                      "Showing last 30 days of activity",
                      style: TextStyle(color: Color(0xFF98A2B3)),
                    ),
                  ),
                ],
              )
            else
              Column(
                children: basicBenefits
                    .map(
                      (e) => BenefitsCard(
                        title: e['title']!,
                        description: e['description']!,
                        icon: e['icon'] as IconData,
                      ),
                    )
                    .toList(),
              ),
          ],
        ),
      ),
    );
  }
}
