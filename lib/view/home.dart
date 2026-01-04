import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'digitalTasbeeh.dart';
import 'nameOfAllah.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _dailyCount = 0;
  final int _dailyGoal = 300; // constant goal

  @override
  void initState() {
    super.initState();
    _loadDailyCount();
  }

  Future<void> _loadDailyCount() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _dailyCount = prefs.getInt('tasbeeh_count') ?? 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      // FULL SCREEN GRADIENT
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF6EA189),
            Color(0xFF204E3A),
          ],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Today",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 32),

                /// DAILY DHIKR CARD
                _buildDhikrProgressCard(),
                const SizedBox(height: 24),

                /// DIGITAL TASBEEH
                _buildFeatureCard(
                  icon: Icons.autorenew,
                  title: "Digital Tasbeeh",
                  subtitle: "Tap to start counting",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const TasbeehContent(),
                      ),
                    ).then((_) => _loadDailyCount()); // reload count after returning
                  },
                ),
                const SizedBox(height: 18),

                /// 99 NAMES OF ALLAH
                _buildFeatureCard(
                  icon: Icons.menu_book_outlined,
                  title: "99 Names of Allah",
                  subtitle: "Read • Reflect • Learn",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const NamesOfAllahPage(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // -------------------------------------------------------------------
  //  DAILY DHIKR CARD UI
  // -------------------------------------------------------------------
  Widget _buildDhikrProgressCard() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 24),
      decoration: _sharedCardDecoration(),
      child: Row(
        children: [
          // Circle icon
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white.withOpacity(0.35),
                width: 4,
              ),
            ),
            child: const Icon(
              Icons.circle,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 20),

          // Texts
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Daily dhikr count",
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: Colors.white70,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                "$_dailyCount  so far · goal $_dailyGoal",
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),

          const Spacer(),

          // Arrow button
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.arrow_forward_ios,
              color: Colors.white,
              size: 18,
            ),
          ),
        ],
      ),
    );
  }

  // -------------------------------------------------------------------
  //  FEATURE CARD UI (same background as dhikr)
  // -------------------------------------------------------------------
  Widget _buildFeatureCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 24),
        decoration: _sharedCardDecoration(),
        child: Row(
          children: [
            // Icon bubble
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white.withOpacity(0.3),
                ),
              ),
              child: Icon(icon, color: Colors.white, size: 24),
            ),

            const SizedBox(width: 18),

            // Texts
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white.withOpacity(0.85),
                  ),
                ),
              ],
            ),

            const Spacer(),

            const Icon(
              Icons.arrow_forward_ios,
              color: Colors.white,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

  // -------------------------------------------------------------------
  //  SHARED CARD BACKGROUND DECORATION
  // -------------------------------------------------------------------
  BoxDecoration _sharedCardDecoration() {
    return BoxDecoration(
      color: const Color(0xFF0D3325).withOpacity(0.35),
      borderRadius: BorderRadius.circular(28),
      border: Border.all(
        color: Colors.white.withOpacity(0.15),
        width: 1.2,
      ),
    );
  }
}
