import 'package:flutter/material.dart';
import '../pages/home_page.dart';
import '../pages/qr_scanner_page.dart';
import '../pages/benefits_page.dart';
import '../pages/logged_in_home.dart';
import '../pages/logged_in_benefits.dart';
import '../pages/logged_in_profile_page.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => MainNavigationState();
}

class MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  // 🔹 Temporary login state
  bool isLoggedIn = false;

  // 🔹 Pages mag show depending sa login state
  List<Widget> get _pages {
    if (isLoggedIn) {
      return const [
        LoggedInHomePage(),
        LoggedInProfilePage(),
        LoggedInBenefitsPage(),
      ];
    } else {
      return const [HomePage(), QRScannerPage(), BenefitsPage()];
    }
  }

  // 🔹 Called from QR scanner - if mag scan then mag login
  void fakeLogin() {
    setState(() {
      isLoggedIn = true;
      _currentIndex = 0; // go to logged-in-home after "login"
    });
  }

  // 🔹 Called to logout and return to non-logged-in state
  void logout() {
    setState(() {
      isLoggedIn = false;
      _currentIndex = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _pages),
      bottomNavigationBar: BottomAppBar(
        child: SizedBox(
          height: 60,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _navItem(Icons.home, 'Home', 0),
              _scanButton(),
              _navItem(Icons.card_giftcard, 'Benefits', 2),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navItem(IconData icon, String label, int index) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _currentIndex = index;
        });
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: _currentIndex == index ? Colors.blue : Colors.grey),
          Text(
            label,
            style: TextStyle(
              color: _currentIndex == index ? Colors.blue : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _scanButton() {
    return GestureDetector(
      onTap: () {
        setState(() {
          _currentIndex = 1;
        });
      },
      child: Container(
        transform: Matrix4.translationValues(0, -10, 0),
        padding: const EdgeInsets.all(12),
        decoration: const BoxDecoration(
          color: Color(0xFF210097),
          shape: BoxShape.circle,
        ),
        child: Icon(
          isLoggedIn ? Icons.person : Icons.qr_code_scanner,
          color: Colors.white,
        ),
      ),
    );
  }
}
