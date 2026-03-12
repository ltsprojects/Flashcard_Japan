import 'package:flutter/material.dart';
import '../../data/kotoba_list.dart';

class StarredScreen extends StatelessWidget {
  const StarredScreen({super.key});

  @override
  Widget build(BuildContext context) {

    var starred =
        kotobaList.where((k) => k.isStarred).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text("Kata Sulit (${starred.length})"),
      ),

      body: starred.isEmpty

          ? const Center(
              child: Text("Belum ada kata berbintang"),
            )

          : ListView.builder(

              itemCount: starred.length,

              itemBuilder: (context, index) {

                var word = starred[index];

                return ListTile(
                  title: Text(word.japanese),
                  subtitle: Text(word.meaning),
                );
              },
            ),
    );
  }
}