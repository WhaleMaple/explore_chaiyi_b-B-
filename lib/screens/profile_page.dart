import 'package:flutter/material.dart';
import '../data/favorite_store.dart';
import 'itinerary_page.dart';
import 'shake_page.dart';
import 'stamp_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const CircleAvatar(
            radius: 48,
            child: Icon(Icons.person, size: 50),
          ),
          const SizedBox(height: 12),
          const Center(
            child: Text('旅人使用者',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          ),
          const Center(child: Text('嘉義探索等級 Lv.1')),

          const SizedBox(height: 24),

          _menu(context, Icons.calendar_month, '我的行程表', const ItineraryPage()),
          _menu(context, Icons.casino, '搖一搖推薦', const ShakePage()),
          _menu(context, Icons.card_membership, '集章挑戰', const StampPage()),

          const SizedBox(height: 24),
          Row(
            children: const [
              Icon(Icons.favorite, color: Colors.redAccent),
              SizedBox(width: 8),
              Text(
                '我的收藏',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 12),

          ValueListenableBuilder<List<FavoriteItem>>(
            valueListenable: favoriteStore,
            builder: (context, favorites, _) {
              if (favorites.isEmpty) {
                return Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.orange.shade50,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Center(
                    child: Text(
                      '目前還沒有收藏景點或美食',
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                );
              }

              return Column(
                children: favorites.map((item) {
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.network(
                          item.imageUrl,
                          width: 60,
                          height: 60,
                          fit: BoxFit.cover,
                        ),
                      ),
                      title: Text(
                        item.name,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text('${item.category}・評分 ${item.rating}'),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                        onPressed: () {
                          removeFavorite(item.name);

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('${item.name} 已從收藏移除'),
                              duration: const Duration(seconds: 1),
                            ),
                          );
                        },
                      ),
                    ),
                  );
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _menu(BuildContext context, IconData icon, String title, Widget page) {
    return Card(
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => page));
        },
      ),
    );
  }
}
