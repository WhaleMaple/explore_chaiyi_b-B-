import 'package:flutter/material.dart';
import '../data/favorite_store.dart';
import '../data/mock_data.dart';
import 'detail_page.dart';

class FoodPage extends StatefulWidget {
  const FoodPage({super.key});

  @override
  State<FoodPage> createState() => _FoodPageState();
}

class _FoodPageState extends State<FoodPage> {
  String keyword = '';

  @override
  Widget build(BuildContext context) {
    final foods = mockPlaces.where((p) {
      final isFood = p.category == '美食';
      final match = p.name.contains(keyword) ||
          p.description.contains(keyword) ||
          p.tags.any((tag) => tag.contains(keyword));
      return isFood && match;
    }).toList();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('嘉義美食探索',
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),

        TextField(
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.search),
            hintText: '搜尋火雞肉飯、夜市、小吃...',
            filled: true,
            fillColor: Colors.orange.shade50,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
            ),
          ),
          onChanged: (value) {
            setState(() => keyword = value);
          },
        ),

        const SizedBox(height: 16),

        ...foods.map(
              (food) {
            final favorite = isFavorite(food.name);

            return Card(
              color: const Color(0xFFFFF8E1),
              elevation: 4,
              child: ListTile(
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(food.imageUrl, width: 75, fit: BoxFit.cover),
                ),
                title: Text(food.name,
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text('${food.tags.join('、')}・評分 ${food.rating}'),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: Icon(
                        favorite ? Icons.favorite : Icons.favorite_border,
                        color: favorite ? Colors.redAccent : Colors.grey,
                      ),
                      onPressed: () {
                        setState(() {
                          toggleFavorite(FavoriteItem.fromPlace(food));
                        });

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              favorite ? '${food.name} 已取消收藏' : '${food.name} 已加入收藏',
                            ),
                            duration: const Duration(seconds: 1),
                          ),
                        );
                      },
                    ),
                    const Icon(Icons.chevron_right),
                  ],
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => DetailPage(place: food)),
                  );
                },
              ),
            );
          },
        ),
      ],
    );
  }
}
