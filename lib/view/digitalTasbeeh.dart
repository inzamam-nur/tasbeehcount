import 'dart:math';
import 'package:flutter/material.dart';
import 'package:vibration/vibration.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'home.dart';
import 'settings.dart';

class DigitalTasbeehScreen extends StatefulWidget {
  const DigitalTasbeehScreen({super.key});

  @override
  State<DigitalTasbeehScreen> createState() => _DigitalTasbeehScreenState();
}

class _DigitalTasbeehScreenState extends State<DigitalTasbeehScreen>
    with SingleTickerProviderStateMixin {
  int _currentIndex = 1; // Start at Tasbeeh tab

  final List<Widget> _pages = [
    const HomeScreen(),
    const TasbeehContent(), // Tasbeeh counting content
    const SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: Stack(
        children: [
          _pages[_currentIndex],
          Positioned(
            left: 16,
            right: 16,
            bottom: 40,
            child: _buildBottomNavigationBar(),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavigationBar() {
    return Semantics(
      container: true,
      child: Container(
        height: 65,
        decoration: BoxDecoration(
          color: const Color(0xFF0E2F25),
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 4),
              spreadRadius: 2,
            ),
          ],
        ),
        child: Row(
          children: [
            _buildNavItem('Home', Icons.home_outlined, 0),
            _buildNavItem('Tasbeeh', Icons.circle_outlined, 1),
            _buildNavItem('Settings', Icons.settings, 2),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(String title, IconData icon, int index) {
    bool isSelected = _currentIndex == index;

    return Expanded(
      child: Semantics(
        button: true,
        label: title,
        selected: isSelected,
        child: GestureDetector(
          onTap: () {
            setState(() {
              _currentIndex = index;
            });
          },
          child: Container(
            margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon,
                    size: 20, color: isSelected ? Colors.white : const Color(0xFF6E977B)),
                const SizedBox(height: 2),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                    color: isSelected ? Colors.white : Colors.grey[700],
                    decoration: TextDecoration.none,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Tasbeeh content widget with SharedPreferences
class TasbeehContent extends StatefulWidget {
  const TasbeehContent({super.key});

  @override
  State<TasbeehContent> createState() => _TasbeehContentState();
}

class _TasbeehContentState extends State<TasbeehContent>
    with SingleTickerProviderStateMixin {
  int count = 0; // default 0
  bool vibrationOn = true;

  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 120),
      lowerBound: 0.0,
      upperBound: 0.15,
    );

    _scaleAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );

    _loadCount(); // load saved count from SharedPreferences
  }

  Future<void> _loadCount() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      setState(() {
        count = prefs.getInt('tasbeeh_count') ?? 0;
      });
    } catch (e) {
      debugPrint('Error loading saved count: $e');
    }
  }

  Future<void> _saveCount() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      prefs.setInt('tasbeeh_count', count);
    } catch (e) {
      debugPrint('Error saving count: $e');
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _onTap() async {
    if (vibrationOn) {
      try {
        if (await Vibration.hasVibrator() ?? false) {
          Vibration.vibrate(duration: 50);
        }
      } catch (_) {}
    }

    setState(() => count++);
    _saveCount(); // save updated count
    _controller.forward().then((_) => _controller.reverse());
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFEFF7E5), Color(0xFFF5E6D0)],
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            // HEADER
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Row(
                children: [
                  Semantics(
                    button: true,
                    label: 'Go back',
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Icon(Icons.arrow_back_ios, color: Color(0xFF6E816F)),
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    "Digital Tasbeeh",
                    style: TextStyle(
                      fontSize: 18,
                      color: Color(0xFF6E816F),
                      fontWeight: FontWeight.w600,
                      decoration: TextDecoration.none,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "Current Count",
              style: TextStyle(
                fontSize: 16,
                color: Color(0xFF6E816F),
                decoration: TextDecoration.none,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "$count",
              style: const TextStyle(
                  fontSize: 62,
                  color: Color(0xFF23412D),
                  fontWeight: FontWeight.bold,
                  decoration: TextDecoration.none),
            ),
            const SizedBox(height: 30),
            AnimatedBuilder(
              animation: _scaleAnimation,
              builder: (context, child) {
                double scale = 1 - (_scaleAnimation.value * 0.3);
                return Transform.scale(
                  scale: scale,
                  child: child,
                );
              },
              child: _tasbeehButton(),
            ),
            const SizedBox(height: 34),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _actionButton(
                  icon: Icons.refresh,
                  label: "Reset",
                  onTap: () {
                    setState(() => count = 0);
                    _saveCount();
                  },
                ),
                const SizedBox(width: 18),
                _actionButton(
                  icon: Icons.vibration,
                  label: vibrationOn ? "Vibration On" : "Vibration Off",
                  onTap: () => setState(() => vibrationOn = !vibrationOn),
                ),
              ],
            ),
            const SizedBox(height: 18),
            const Text(
              "Tap the circle to count dhikr",
              style: TextStyle(
                  color: Color(0xFF899C89),
                  fontSize: 14,
                  decoration: TextDecoration.none),
            ),
            const Spacer(),
          ],
        ),
      ),
    );
  }

  Widget _tasbeehButton() {
    return Semantics(
      button: true,
      label: 'Count tasbeeh. Current count is $count',
      child: GestureDetector(
        onTap: _onTap,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Semantics(
              excludeSemantics: true,
              child: SizedBox(
                width: 260,
                height: 260,
                child: Stack(
                  children: List.generate(12, (index) {
                    final angle = (index * 30) * pi / 180;
                    const radius = 110.0;

                    return Positioned(
                      left: 130 + radius * cos(angle) - 6,
                      top: 130 + radius * sin(angle) - 6,
                      child: Container(
                        width: 11,
                        height: 11,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withOpacity(0.85),
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ),
            Container(
              width: 180,
              height: 180,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const RadialGradient(
                    colors: [Color(0xFF0D3325), Color(0xFF174C38)]),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withOpacity(0.20),
                      blurRadius: 25,
                      spreadRadius: 3,
                      offset: const Offset(0, 10)),
                ],
              ),
              child: Center(
                child: Container(
                  width: 26,
                  height: 26,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.white.withOpacity(0.9),
                      width: 3.2,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _actionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return Semantics(
      button: true,
      label: label,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          decoration: BoxDecoration(
            color: const Color(0xFF123C2C),
            borderRadius: BorderRadius.circular(40),
          ),
          child: Row(
            children: [
              Icon(icon, color: Colors.white, size: 18),
              const SizedBox(width: 10),
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  decoration: TextDecoration.none,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
