import 'package:flutter/material.dart';
import '../navigation/main_navigation.dart';

class QRScannerPage extends StatelessWidget {
  const QRScannerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // HEADER
          Container(
            padding: const EdgeInsets.all(16),
            color: const Color(0xFF210097),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.qr_code, color: Color(0xFF210097)),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "QR Scanner",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "Ready to scan",
                        style: TextStyle(color: Colors.white70),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.close, color: Colors.white),
              ],
            ),
          ),

          const SizedBox(height: 40),

          Expanded(
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    width: 250,
                    height: 250,
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: Container(color: Colors.transparent),
                        ),
                        // top-left horizontal
                        Positioned(
                          left: 0,
                          top: 0,
                          child: Container(
                            width: 48,
                            height: 6,
                            color: Colors.black,
                          ),
                        ),
                        // top-left vertical
                        Positioned(
                          left: 0,
                          top: 0,
                          child: Container(
                            width: 6,
                            height: 48,
                            color: Colors.black,
                          ),
                        ),
                        // top-right horizontal
                        Positioned(
                          right: 0,
                          top: 0,
                          child: Container(
                            width: 48,
                            height: 6,
                            color: Colors.black,
                          ),
                        ),
                        // top-right vertical
                        Positioned(
                          right: 0,
                          top: 0,
                          child: Container(
                            width: 6,
                            height: 48,
                            color: Colors.black,
                          ),
                        ),
                        // bottom-left horizontal
                        Positioned(
                          left: 0,
                          bottom: 0,
                          child: Container(
                            width: 48,
                            height: 6,
                            color: Colors.black,
                          ),
                        ),
                        // bottom-left vertical
                        Positioned(
                          left: 0,
                          bottom: 0,
                          child: Container(
                            width: 6,
                            height: 48,
                            color: Colors.black,
                          ),
                        ),
                        // bottom-right horizontal
                        Positioned(
                          right: 0,
                          bottom: 0,
                          child: Container(
                            width: 48,
                            height: 6,
                            color: Colors.black,
                          ),
                        ),
                        // bottom-right vertical
                        Positioned(
                          right: 0,
                          bottom: 0,
                          child: Container(
                            width: 6,
                            height: 48,
                            color: Colors.black,
                          ),
                        ),
                        // Center label inside scanner
                        Positioned.fill(
                          child: Center(
                            child: GestureDetector(
                              onTap: () {
                                final navState = context
                                    .findAncestorStateOfType<
                                      MainNavigationState
                                    >();
                                navState?.fakeLogin();
                              },
                              child: const Text(
                                "Position QR Code",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24),
                    child: Text(
                      "Align the QR code or barcode within the frame to scan automatically",
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
