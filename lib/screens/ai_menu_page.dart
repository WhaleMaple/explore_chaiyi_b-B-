import 'package:flutter/material.dart';
import 'ai_helper_page.dart';

class AiMenuPage extends StatelessWidget {
  const AiMenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      ['AI旅遊助手', Icons.chat],
      ['AI行程規劃', Icons.route],
      ['AI景點辨識', Icons.camera_alt],
      ['AI語音導覽', Icons.volume_up],
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('AI 旅遊功能')),
      body: GridView.count(
        padding: const EdgeInsets.all(16),
        crossAxisCount: 2,
        mainAxisSpacing: 14,
        crossAxisSpacing: 14,
        children: items.map((item) {
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AiHelperPage(title: item[0] as String),
                ),
              );
            },
            child: Card(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(item[1] as IconData, size: 52),
                  const SizedBox(height: 12),
                  Text(item[0] as String,
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}