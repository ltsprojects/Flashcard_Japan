import 'package:flutter/material.dart';
import '../../data/kotoba_list.dart';
import '../../models/kotoba.dart';

class FlashcardScreen extends StatefulWidget {

  final int bab;

  const FlashcardScreen({super.key, required this.bab});

  @override
  State<FlashcardScreen> createState() => _FlashcardScreenState();
}

class _FlashcardScreenState extends State<FlashcardScreen> {

  int index = 0;
  bool showMeaning = false;

  late List<Kotoba> words;

  @override
  void initState() {
    super.initState();

    words =
        kotobaList.where((k) => k.bab == widget.bab).toList();
  }

  @override
  Widget build(BuildContext context) {

    Kotoba word = words[index];

    return Scaffold(
      appBar: AppBar(
        title: Text("Bab ${widget.bab}"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            GestureDetector(
              onTap: () {
                setState(() {
                  showMeaning = !showMeaning;
                });
              },

              child: Card(
                child: SizedBox(
                  height: 200,
                  width: double.infinity,

                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [

                      Text(
                        word.japanese,
                        style: const TextStyle(fontSize: 32),
                      ),

                      Text(word.reading),

                      if (showMeaning)
                        Text(word.meaning)

                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            IconButton(
              icon: Icon(
                word.isStarred
                    ? Icons.star
                    : Icons.star_border,
              ),

              onPressed: () {
                setState(() {
                  word.isStarred = !word.isStarred;
                });
              },
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {

                if (index < words.length - 1) {

                  setState(() {
                    index++;
                    showMeaning = false;
                  });

                }
              },

              child: const Text("Next"),
            )

          ],
        ),
      ),
    );
  }
}