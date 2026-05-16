import 'package:flutter/material.dart';
import '../data/mock_data.dart';

class StampPage extends StatelessWidget {
  const StampPage({super.key});

  @override
  Widget build(BuildContext context) {
    final stamps = mockPlaces;

    return Scaffold(
      appBar: AppBar(title: const Text('集章挑戰')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          itemCount: stamps.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 14,
            crossAxisSpacing: 14,
          ),
          itemBuilder: (_, index) {
            final unlocked = index < 2;
            return Container(
              decoration: BoxDecoration(
                color: unlocked ? Colors.green.shade100 : Colors.grey.shade200,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: unlocked ? Colors.green : Colors.grey),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    unlocked ? Icons.verified : Icons.lock,
                    size: 48,
                    color: unlocked ? Colors.green : Colors.grey,
                  ),
                  const SizedBox(height: 8),
                  Text(stamps[index].name, textAlign: TextAlign.center),
                  Text(unlocked ? '已獲得郵戳' : '尚未解鎖'),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}