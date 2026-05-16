import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import 'detail_page.dart';
import 'map_page.dart';
import 'place_list_page.dart';
import 'food_page.dart';
import 'traffic_page.dart';
import 'profile_page.dart';
class HomePage extends StatelessWidget {
  final ValueChanged<int> onQuickJump;

  const HomePage({
    super.key,
    required this.onQuickJump,
  });

  @override
  Widget build(BuildContext context) {
    final places = mockPlaces.take(3).toList();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFFFFB74D), Color(0xFF81C784)],
            ),
            borderRadius: BorderRadius.circular(26),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Explore Chiayi',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                '用地圖、美食與 AI 規劃你的嘉義小旅行',
                style: TextStyle(color: Colors.white, fontSize: 15),
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),
        const Text('快速入口',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),

        const SizedBox(height: 10),
        SizedBox(
          height: 92,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _quickButton(Icons.map, '地圖', Colors.blue, 1),
              _quickButton(Icons.place, '景點', Colors.green, 2),
              _quickButton(Icons.restaurant, '美食', Colors.orange, 3),
              _quickButton(Icons.directions_bus, '交通', Colors.purple, 4),
              _quickButton(Icons.person, '個人', Colors.teal, 5),
            ],
          ),
        ),

        const SizedBox(height: 20),
        const Text('最新消息',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),

        ...mockNews.map(
              (news) => Card(
            color: const Color(0xFFFFF3E0),
            child: ListTile(
              leading: const Icon(Icons.campaign, color: Colors.orange),
              title: Text(news),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text('最新消息'),
                    content: Text(news),
                  ),
                );
              },
            ),
          ),
        ),

        const SizedBox(height: 20),
        const Text('推薦景點與活動',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),

        ...places.map(
              (place) => Card(
            elevation: 4,
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(place.imageUrl, width: 70, fit: BoxFit.cover),
              ),
              title: Text(place.name),
              subtitle: Text('${place.category}・評分 ${place.rating}'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => DetailPage(place: place)),
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _quickButton(
      IconData icon,
      String title,
      Color color,
      int pageIndex,
      ) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: () => onQuickJump(pageIndex),
      child: SizedBox(
        width: 62,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 20,
              backgroundColor: color.withOpacity(0.16),
              child: Icon(icon, color: color, size: 23),
            ),
            const SizedBox(height: 5),
            Text(
              title,
              style: const TextStyle(fontSize: 12),
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

}