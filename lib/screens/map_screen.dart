import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  /// 🐾 Animal Data (Same as Dashboard)
  static final List<Map<String, dynamic>> animals = [
    {
      "name": "Leopard",
      "scientific": "Panthera pardus kotiya",
      "image": "assets/images/Leopard.jpg",
      "emoji": "🐆",
      "distance": "1.2km away",
      "heading": "North-West",
      "position": const Offset(80, 160),
    },
    {
      "name": "Sri Lankan Elephant",
      "scientific": "Elephas maximus maximus",
      "image": "assets/images/Sri-Lankan-Elephant.jpg",
      "emoji": "🐘",
      "distance": "2.5km away",
      "heading": "East",
      "position": const Offset(250, 250),
    },
    {
      "name": "Slender Loris",
      "scientific": "Loris tardigradus",
      "image": "assets/images/Slender Loris.jpg",
      "emoji": "🐒",
      "distance": "3.1km away",
      "heading": "South",
      "position": const Offset(140, 340),
    },
    {
      "name": "Bird Sighting",
      "scientific": "Ceylon Junglefowl",
      "image": "assets/images/bird.jpg",
      "emoji": "🐦",
      "distance": "900m away",
      "heading": "North",
      "position": const Offset(50, 520),
    },
    {
      "name": "Sloth Bear",
      "scientific": "Melursus ursinus",
      "image": "assets/images/Sri-Lankan-sloth-bear.jpg",
      "emoji": "🐻",
      "distance": "4.8km away",
      "heading": "West",
      "position": const Offset(200, 430),
    },
  ];

  @override
  Widget build(BuildContext context) {
    const green = Color(0xFF19D34A);

    return Scaffold(
      body: Stack(
        children: [
          /// 🌿 MAP BACKGROUND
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

          /// 🐾 DYNAMIC MARKERS
          ...animals.map((animal) {
            final Offset pos = animal["position"];
            return Positioned(
              top: pos.dy,
              left: pos.dx,
              child: _AnimalMarker(
                emoji: animal["emoji"],
                onTap: () => _showAnimalPopup(context, animal),
              ),
            );
          }).toList(),

          /// 🐾 CENTER PAW BUTTON
          // Center(
          //   child: Container(
          //     height: 70,
          //     width: 70,
          //     decoration: BoxDecoration(
          //       color: green.withOpacity(0.15),
          //       shape: BoxShape.circle,
          //     ),
          //     child: Center(
          //       child: Container(
          //         height: 50,
          //         width: 50,
          //         decoration: BoxDecoration(
          //           color: Colors.white,
          //           shape: BoxShape.circle,
          //           border: Border.all(color: green),
          //         ),
          //         child: const Icon(Icons.pets, color: Colors.green),
          //       ),
          //     ),
          //   ),
          // ),

          /// 🔝 TOP MAP UI
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  /// LIVE TRACKING + SETTINGS
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(28),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.08),
                                blurRadius: 20,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              /// Green Dot
                              const Icon(
                                Icons.circle,
                                size: 10,
                                color: Colors.green,
                              ),
                              const SizedBox(width: 8),

                              /// LIVE TRACKING
                              Text(
                                "LIVE\nTRACKING",
                                style: GoogleFonts.poppins(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),

                              const SizedBox(width: 16),

                              /// Divider Line
                              Container(
                                height: 32,
                                width: 1,
                                color: Colors.grey.shade300,
                              ),

                              const SizedBox(width: 16),

                              /// Sector
                              Expanded(
                                child: Text(
                                  "Ranthambore Sector 4",
                                  style: GoogleFonts.poppins(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.black87,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(width: 12),

                      /// SETTINGS BUTTON
                      Container(
                        height: 60,
                        width: 60,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.08),
                              blurRadius: 20,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: const Icon(Icons.settings),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  /// SEARCH BAR
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.08),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: TextField(
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: "Search species or landmarks...",
                        hintStyle: GoogleFonts.poppins(
                          fontSize: 13,
                          color: Colors.black54,
                        ),
                        icon: const Icon(Icons.search),
                      ),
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

  /// 🔥 POPUP WITH DYNAMIC DATA
  void _showAnimalPopup(BuildContext context, Map<String, dynamic> animal) {
    const green = Color(0xFF19D34A);

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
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
                  animal["image"],
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 14),

              /// HOT TAG
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: green.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      "HOT SIGHTING",
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: Colors.green,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text("10m ago", style: TextStyle(fontSize: 12)),
                ],
              ),

              const SizedBox(height: 8),

              /// NAME
              Text(
                animal["name"],
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),

              Text(
                animal["scientific"],
                style: GoogleFonts.poppins(fontSize: 12, color: Colors.black54),
              ),

              const SizedBox(height: 16),

              /// DETAILS
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "HEADING",
                        style: TextStyle(fontSize: 10, color: Colors.black54),
                      ),
                      Text(
                        animal["heading"],
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "DISTANCE",
                        style: TextStyle(fontSize: 10, color: Colors.black54),
                      ),
                      Text(
                        animal["distance"],
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 16),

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

/// 🐾 MARKER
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
