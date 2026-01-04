// names_of_allah_page.dart
import 'package:flutter/material.dart';
import 'package:muslim_data_flutter/muslim_data_flutter.dart';
import 'home.dart';
import 'settings.dart';

class NamesOfAllahPage extends StatefulWidget {
  const NamesOfAllahPage({Key? key}) : super(key: key);

  @override
  State<NamesOfAllahPage> createState() => _NamesOfAllahPageState();
}

class _NamesOfAllahPageState extends State<NamesOfAllahPage> {
  int _currentIndex = 1; // default = Names

  final List<Widget> _pages = [
    const HomeScreen(),
    const NamesListUI(),
    const SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F3E8),
      body: _pages[_currentIndex],
    );
  }
}

// -----------------------------------------------------------
// MAIN NAMES LIST UI
// -----------------------------------------------------------
class NamesListUI extends StatefulWidget {
  const NamesListUI({Key? key}) : super(key: key);

  @override
  State<NamesListUI> createState() => _NamesListUIState();
}

class _NamesListUIState extends State<NamesListUI> {
  late Future<List<NameOfAllah>> _namesFuture;

  @override
  void initState() {
    super.initState();
    _namesFuture = MuslimRepository().getNames(language: Language.en);
  }

  void _showNamePopup(NameOfAllah item) {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 12,
                offset: const Offset(0, 6),
              )
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Arabic Name
              Text(
                item.name,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                  decoration: TextDecoration.none,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),

              // English Transliteration
              Text(
                item.transliteration,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  color: Colors.black54,
                  decoration: TextDecoration.none,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),

              // Translation / Meaning
              Text(
                item.translation ?? '',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.normal,
                  color: Colors.black45,
                  decoration: TextDecoration.none,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),

              // Close Button
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0E3D2E),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: const Text(
                    "Close",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      decoration: TextDecoration.none,
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F3E8),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0E3D2E),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "99 Names of Allah",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.3,
            color: Colors.white,
            decoration: TextDecoration.none,
          ),
        ),
      ),
      body: FutureBuilder<List<NameOfAllah>>(
        future: _namesFuture,
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(
              child: CircularProgressIndicator(color: Color(0xFF0E3D2E)),
            );
          }

          final names = snapshot.data!;
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: names.length,
            itemBuilder: (_, index) {
              final item = names[index];

              return GestureDetector(
                onTap: () => _showNamePopup(item),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 14),
                  decoration: BoxDecoration(
                    color: Colors.white, // CARD COLOR WHITE
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: ListTile(
                    contentPadding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    leading: CircleAvatar(
                      radius: 30,
                      backgroundColor: const Color(0xFFE8F0E3),
                      child: Text(
                        item.name,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                          decoration: TextDecoration.none,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    title: Text(
                      item.transliteration,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                        decoration: TextDecoration.none,
                      ),
                    ),
                    subtitle: Row(
                      children: [
                        Expanded(
                          child: Text(
                            item.translation ?? '',
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.black54,
                              decoration: TextDecoration.none,
                            ),
                            maxLines: 1, // show only one line
                            overflow: TextOverflow.ellipsis, // truncate with ...
                          ),
                        ),
                        if ((item.translation?.length ?? 0) > 40) // approximate check
                          const Icon(
                            Icons.info_outline,
                            size: 18,
                            color: Colors.black45,
                          ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
