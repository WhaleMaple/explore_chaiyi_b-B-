import 'package:flutter/material.dart';

class TrafficPage extends StatelessWidget {
  const TrafficPage({super.key});

  final List<Map<String, dynamic>> trafficItems = const [
    {
      'title': '嘉義火車站',
      'subtitle': '查詢火車轉乘、市區交通與附近景點',
      'icon': Icons.train,
      'color': Colors.blue,
      'content': '嘉義火車站是市區重要交通節點，可轉乘公車、計程車或步行前往文化路夜市。'
    },
    {
      'title': '市區公車',
      'subtitle': '查詢前往景點、美食與活動地點的公車資訊',
      'icon': Icons.directions_bus,
      'color': Colors.green,
      'content': '嘉義市區公車可前往檜意森活村、文化路夜市、嘉義公園等地。'
    },
    {
      'title': 'YouBike / UBike',
      'subtitle': '適合短距離移動與市區慢遊',
      'icon': Icons.pedal_bike,
      'color': Colors.orange,
      'content': '使用 YouBike 可在嘉義市區進行短距離旅遊，適合搭配地圖導覽功能。'
    },
    {
      'title': '步行導覽',
      'subtitle': '適合文化路夜市與市中心景點散步探索',
      'icon': Icons.directions_walk,
      'color': Colors.purple,
      'content': '嘉義市中心景點距離較近，可透過步行方式探索在地街區與美食。'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          '交通資訊',
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),

        ...trafficItems.map(
              (item) => Card(
                color: item['color'].withOpacity(0.12),
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: item['color'],
                child: Icon(item['icon'], color: Colors.white),
              ),
              title: Text(
                item['title'],
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(item['subtitle']),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(24),
                    ),
                  ),
                  builder: (_) => Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(item['icon'], size: 48, color: item['color']),
                        const SizedBox(height: 12),
                        Text(
                          item['title'],
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(item['content']),
                        const SizedBox(height: 20),
                        FilledButton.icon(
                          icon: const Icon(Icons.check),
                          label: const Text('知道了'),
                          onPressed: () => Navigator.pop(context),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}