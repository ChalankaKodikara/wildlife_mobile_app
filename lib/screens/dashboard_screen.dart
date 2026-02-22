import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _tabIndex = 0;

  final List<Map<String, dynamic>> recentSightings = [
    {
      "title": "Leopard",
      "time": "10 mins ago",
      "location": "Northern Sector",
      "status": "Verified",
      "image": "assets/images/Leopard.jpg",
      "statusColor": const Color(0xFFDFF6E6),
      "statusTextColor": const Color(0xFF1B7A3A),
    },
    {
      "title": "Sri Lankan Elephant",
      "time": "45 mins ago",
      "location": "River Basin Area",
      "status": "Pending",
      "image": "assets/images/Sri-Lankan-Elephant.jpg",
      "statusColor": const Color(0xFFE9EDF3),
      "statusTextColor": const Color(0xFF5B6573),
    },
    {
      "title": "Slender Loris",
      "time": "2 hours ago",
      "location": "East Ridge Pass",
      "status": "Verified",
      "image": "assets/images/Slender Loris.jpg",
      "statusColor": const Color(0xFFDFF6E6),
      "statusTextColor": const Color(0xFF1B7A3A),
    },
    {
      "title": "Bird Sighting",
      "time": "4 hours ago",
      "location": "Wetland Trail",
      "status": "Verified",
      "image": "assets/images/bird.jpg",
      "statusColor": const Color(0xFFDFF6E6),
      "statusTextColor": const Color(0xFF1B7A3A),
    },
    {
      "title": "Sloth Bear",
      "time": "Yesterday",
      "location": "Rocky Clearing",
      "status": "Pending",
      "image": "assets/images/Sri-Lankan-sloth-bear.jpg",
      "statusColor": const Color(0xFFE9EDF3),
      "statusTextColor": const Color(0xFF5B6573),
    },
  ];

  @override
  Widget build(BuildContext context) {
    final bg = const Color(0xFFF3F6F5);
    final green = const Color(0xFF19D34A);

    return Scaffold(
      backgroundColor: bg,

      // Center Add button like the reference
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: SizedBox(
        height: 64,
        width: 64,
        child: FloatingActionButton(
          backgroundColor: green,
          elevation: 8,
          onPressed: () {
            // UI only
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(const SnackBar(content: Text("Add (UI only)")));
          },
          child: const Icon(Icons.add, size: 30, color: Colors.white),
        ),
      ),

      bottomNavigationBar: _BottomNav(
        currentIndex: _tabIndex,
        onTap: (i) => setState(() => _tabIndex = i),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(18, 14, 18, 110),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Dashboard Overview",
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: Colors.black54,
                ),
              ),
              const SizedBox(height: 10),

              // Header Card (Welcome + avatar + bell)
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.06),
                      blurRadius: 16,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    // avatar
                    Container(
                      height: 46,
                      width: 46,
                      decoration: BoxDecoration(
                        color: const Color(0xFFE7F7EE),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(Icons.person, color: Color(0xFF1B7A3A)),
                    ),
                    const SizedBox(width: 12),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "WELCOME BACK",
                            style: GoogleFonts.poppins(
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                              color: Colors.black45,
                              letterSpacing: 0.4,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            "Good morning, Officer.",
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // bell icon
                    Container(
                      height: 40,
                      width: 40,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF1F3F6),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(
                        Icons.notifications_none,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 14),

              // Stats row
              Row(
                children: [
                  Expanded(
                    child: _StatCard(
                      title: "Sightings",
                      value: "12",
                      note: "+2 from yesterday",
                      icon: Icons.circle,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _StatCard(
                      title: "Missions",
                      value: "04",
                      note: "2 pending review",
                      icon: Icons.assignment_turned_in_outlined,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 14),

              // Quick Sighting banner
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 16,
                ),
                decoration: BoxDecoration(
                  color: green,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: green.withOpacity(0.25),
                      blurRadius: 18,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      height: 44,
                      width: 44,
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.10),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(
                        Icons.camera_alt_outlined,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Quick Sighting",
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            "Log wildlife activity instantly",
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: Colors.black.withOpacity(0.7),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 18,
                      color: Colors.black87,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              // Recent Sightings header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Recent Sightings",
                    style: GoogleFonts.poppins(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: Colors.black87,
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      "View All",
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: green,
                      ),
                    ),
                  ),
                ],
              ),

              // Recent list (scrolls with page)
              ListView.separated(
                itemCount: recentSightings.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, i) {
                  final item = recentSightings[i];
                  return _RecentCard(item: item);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final String note;
  final IconData icon;

  const _StatCard({
    required this.title,
    required this.value,
    required this.note,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final greenTint = const Color(0xFFE7F7EE);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: greenTint,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 16, color: const Color(0xFF1B7A3A)),
              const SizedBox(width: 8),
              Text(
                title,
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: 26,
              fontWeight: FontWeight.w800,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            note,
            style: GoogleFonts.poppins(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: const Color(0xFF1B7A3A),
            ),
          ),
        ],
      ),
    );
  }
}

class _RecentCard extends StatelessWidget {
  final Map<String, dynamic> item;
  const _RecentCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Image.asset(
              item["image"],
              width: 56,
              height: 56,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item["title"],
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(
                      Icons.access_time,
                      size: 14,
                      color: Colors.black45,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      item["time"],
                      style: GoogleFonts.poppins(
                        fontSize: 11,
                        fontWeight: FontWeight.w400,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(
                      Icons.location_on_outlined,
                      size: 14,
                      color: Colors.black45,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      item["location"],
                      style: GoogleFonts.poppins(
                        fontSize: 11,
                        fontWeight: FontWeight.w400,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Status badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: item["statusColor"],
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              item["status"],
              style: GoogleFonts.poppins(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                color: item["statusTextColor"],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const _BottomNav({required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final green = const Color(0xFF19D34A);
    final inactive = Colors.black38;

    Widget item({
      required int index,
      required IconData icon,
      required String label,
    }) {
      final active = currentIndex == index;
      return Expanded(
        child: InkWell(
          onTap: () => onTap(index),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 22, color: active ? green : inactive),
                const SizedBox(height: 4),
                Text(
                  label,
                  style: GoogleFonts.poppins(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: active ? green : inactive,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Container(
      height: 78,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 18,
            offset: const Offset(0, -6),
          ),
        ],
      ),
      child: Row(
        children: [
          item(index: 0, icon: Icons.grid_view_rounded, label: "Dashboard"),
          item(index: 1, icon: Icons.map_outlined, label: "Map"),
          const SizedBox(width: 66), // space for the floating add button
          item(index: 2, icon: Icons.chat_bubble_outline, label: "Messages"),
          item(index: 3, icon: Icons.person_outline, label: "Profile"),
        ],
      ),
    );
  }
}
