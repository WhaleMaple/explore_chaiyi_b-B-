import 'package:flutter/material.dart';

class AiHelperPage extends StatelessWidget {
  final String title;

  const AiHelperPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    String content;

    if (title == 'AI行程規劃') {
      content = '請輸入想去的地點、時間與偏好，系統會推薦嘉義一日遊行程。';
    } else if (title == 'AI景點辨識') {
      content = '使用相機拍攝景點後，AI 將辨識景點並提供介紹。本版本先以 mock 方式展示。';
    } else if (title == 'AI語音導覽') {
      content = '提供景點語音導覽，讓使用者以聆聽方式探索嘉義文化。';
    } else {
      content = '你可以詢問嘉義景點、美食、交通與行程建議。';
    }

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Text(content),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            maxLines: 4,
            decoration: InputDecoration(
              hintText: '輸入你的需求...',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
              ),
            ),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            icon: const Icon(Icons.send),
            label: const Text('產生 mock 回覆'),
            onPressed: () {
              showDialog(
                context: context,
                builder: (_) => const AlertDialog(
                  title: Text('AI 回覆'),
                  content: Text('推薦你從檜意森活村開始，再前往文化路夜市品嘗嘉義美食。'),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}