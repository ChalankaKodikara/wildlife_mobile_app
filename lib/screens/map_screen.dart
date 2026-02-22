import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const green = Color(0xFF19D34A);

    return Scaffold(
      body: Stack(
        children: [
          /// 🌿 FAKE MAP BACKGROUND
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFFBFE5C8),
                  Color(0xFFA5D7B3),
                  Color(0xFF8FCC9F),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          /// 🐾 CLICKABLE ANIMAL MARKERS
          Positioned(
            top: 160,
            left: 80,
            child: _AnimalMarker(
              emoji: "🐆",
              onTap: () => _showAnimalPopup(context),
            ),
          ),
          Positioned(
            top: 250,
            right: 60,
            child: _AnimalMarker(
              emoji: "🐘",
              onTap: () => _showAnimalPopup(context),
            ),
          ),
          Positioned(
            top: 340,
            left: 140,
            child: _AnimalMarker(
              emoji: "🐻",
              onTap: () => _showAnimalPopup(context),
            ),
          ),
          Positioned(
            top: 430,
            right: 110,
            child: _AnimalMarker(
              emoji: "🐒",
              onTap: () => _showAnimalPopup(context),
            ),
          ),
          Positioned(
            top: 520,
            left: 50,
            child: _AnimalMarker(
              emoji: "🐦",
              onTap: () => _showAnimalPopup(context),
            ),
          ),

          /// 🔝 TOP UI (Live Tracking + Search)
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  /// Live Tracking Row
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.08),
                                blurRadius: 18,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.circle,
                                size: 10,
                                color: Colors.green,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                "LIVE TRACKING",
                                style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const Spacer(),
                              Text(
                                "Sector 4",
                                style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  color: Colors.black54,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Container(
                        height: 50,
                        width: 50,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.08),
                              blurRadius: 18,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: const Icon(Icons.settings),
                      ),
                    ],
                  ),

                  const SizedBox(height: 14),

                  /// Search Bar
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.08),
                          blurRadius: 18,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: TextField(
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: "Search species or landmarks...",
                        hintStyle: GoogleFonts.poppins(fontSize: 12),
                        icon: const Icon(Icons.search),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          /// 🐾 CENTER PAW BUTTON
          Center(
            child: Container(
              height: 70,
              width: 70,
              decoration: BoxDecoration(
                color: green.withOpacity(0.15),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Container(
                  height: 50,
                  width: 50,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(color: green),
                  ),
                  child: const Icon(Icons.pets, color: Colors.green),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 🔥 POPUP FUNCTION
  void _showAnimalPopup(BuildContext context) {
    const green = Color(0xFF19D34A);

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(28),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.15),
                blurRadius: 24,
                offset: const Offset(0, 12),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// IMAGE
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.asset(
                  "assets/images/Leopard.jpg",
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 12),

              /// TITLE
              Text(
                "Bengal Tiger",
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),

              Text(
                "Panthera tigris tigris",
                style: GoogleFonts.poppins(fontSize: 12, color: Colors.black54),
              ),

              const SizedBox(height: 14),

              /// NAVIGATE BUTTON
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(
                  color: green,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Center(
                  child: Text(
                    "Navigate",
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

/// 🐾 MARKER WIDGET
class _AnimalMarker extends StatelessWidget {
  final String emoji;
  final VoidCallback onTap;

  const _AnimalMarker({required this.emoji, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 44,
        width: 44,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Center(child: Text(emoji, style: const TextStyle(fontSize: 20))),
      ),
    );
  }
}
