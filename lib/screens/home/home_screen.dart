import 'package:flutter/material.dart';
import '../../data/kotoba_list.dart';
import '../flashcard/flashcard_screen.dart';
import '../starred/starred_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    int starredCount = kotobaList.where((k) => k.isStarred).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Kotoba"),
        actions: [
          /// shortcut kata sulit
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const StarredScreen()),
              );
            },

            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [const Icon(Icons.star), Text("$starredCount")],
              ),
            ),
          ),
        ],
      ),

      body: ListView(
        children: [
          ListTile(
            title: const Text("Bab 1"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const FlashcardScreen(bab: 1),
                ),
              );
            },
          ),

          ListTile(
            title: const Text("Bab 2"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const FlashcardScreen(bab: 2),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
