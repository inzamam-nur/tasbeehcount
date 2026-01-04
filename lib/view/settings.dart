import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool isDark = false;
  bool vibration = true;
  bool isEnglish = true;

  @override
  Widget build(BuildContext context) {
    const backTop = Color(0xFF6EA189);
    const backBottom = Color(0xFF204E3A);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [backTop, backBottom],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 15),
              const Center(
                child: Text(
                  "Settings",
                  style: TextStyle(
                    fontSize: 26,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 25),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Text(
                  "Preferences",
                  style: TextStyle(
                    color: Colors.white30,
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    children: [
                      /// SINGLE SETTINGS CONTAINER
                      Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFF0D3B2E),
                          borderRadius: BorderRadius.circular(22),
                        ),
                        child: Column(
                          children: [
                            /// CHANGE THEME
                            _settingsRow(
                              title: "Change theme",
                              subtitle: "Light / Dark",
                              rightWidget: SizedBox(
                                width: 150,
                                child: _pillSelector(
                                  leftActive: !isDark,
                                  leftText: "Light",
                                  rightText: "Dark",
                                  onLeft: () => setState(() => isDark = false),
                                  onRight: () => setState(() => isDark = true),
                                ),
                              ),
                            ),

                            _divider(),

                            /// ENABLE VIBRATION
                            _settingsRow(
                              title: "Enable vibration",
                              subtitle: "Haptic feedback on tap",
                              rightWidget: Switch(
                                value: vibration,
                                activeColor: Colors.greenAccent,
                                onChanged: (v) =>
                                    setState(() => vibration = v),
                              ),
                            ),

                            _divider(),

                            /// LANGUAGE
                            _settingsRow(
                              title: "Language",
                              subtitle: "English / Arabic",
                              rightWidget: SizedBox(
                                width: 150,
                                child: _pillSelector(
                                  leftActive: isEnglish,
                                  leftText: "English",
                                  rightText: "Arabic",
                                  onLeft: () => setState(() => isEnglish = true),
                                  onRight: () => setState(() => isEnglish = false),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 25),

                      /// RESET COUNTER (Separate card)
                      _settingsCard(
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Reset counter",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 17,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  "Clear current tasbeeh count",
                                  style: TextStyle(
                                    color: Colors.white38,
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 22, vertical: 10),
                              decoration: BoxDecoration(
                                color: const Color(0xFFB03030),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Text(
                                "Reset",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 35),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// SETTINGS ROW WITH TITLE, SUBTITLE AND RIGHT WIDGET
  Widget _settingsRow({
    required String title,
    required String subtitle,
    required Widget rightWidget,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: const TextStyle(
                  color: Colors.white38,
                  fontSize: 13,
                ),
              ),
            ],
          ),
          rightWidget,
        ],
      ),
    );
  }

  /// WHITE DIVIDER
  Widget _divider() {
    return const Divider(
      color: Colors.white24,
      height: 0,
      thickness: 1,
      indent: 20,
      endIndent: 20,
    );
  }

  /// RESET CARD
  Widget _settingsCard(Widget child) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF0D3B2E),
        borderRadius: BorderRadius.circular(22),
      ),
      child: child,
    );
  }

  /// PILL SELECTOR
  Widget _pillSelector({
    required bool leftActive,
    required String leftText,
    required String rightText,
    required VoidCallback onLeft,
    required VoidCallback onRight,
  }) {
    return Container(
      height: 40,
      decoration: BoxDecoration(
        color: const Color(0xFF08261C),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: onLeft,
              child: Container(
                decoration: BoxDecoration(
                  color: leftActive ? const Color(0xFF2EA66F) : Colors.transparent,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(8),
                    bottomLeft: Radius.circular(8),
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  leftText,
                  style: TextStyle(
                    color: leftActive ? Colors.white : Colors.white70,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: onRight,
              child: Container(
                decoration: BoxDecoration(
                  color: leftActive ? Colors.transparent : const Color(0xFF2EA66F),
                  borderRadius: const BorderRadius.only(
                    topRight: Radius.circular(8),
                    bottomRight: Radius.circular(8),
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  rightText,
                  style: TextStyle(
                    color: leftActive ? Colors.white70 : Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
