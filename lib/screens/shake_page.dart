import 'package:flutter/material.dart';
import 'dart:math';
import '../data/mock_data.dart';

class ShakePage extends StatefulWidget {
  const ShakePage({super.key});

  @override
  State<ShakePage> createState() => _ShakePageState();
}

class _ShakePageState extends State<ShakePage> {
  String result = '按下按鈕模擬搖一搖推薦';

  void recommend() {
    final foods = mockPlaces.where((p) => p.category == '美食').toList();
    final food = foods[Random().nextInt(foods.length)];
    setState(() {
      result = '今天推薦你吃：${food.name}\n${food.description}';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('搖一搖推薦'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.casino, size: 70),
                  const SizedBox(height: 16),
                  Text(result, textAlign: TextAlign.center),
                  const SizedBox(height: 20),
                  FilledButton(
                    onPressed: recommend,
                    child: const Text('搖一搖推薦美食'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}