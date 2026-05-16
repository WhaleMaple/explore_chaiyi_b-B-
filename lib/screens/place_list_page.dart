import 'package:flutter/material.dart';
import '../data/favorite_store.dart';
import '../data/mock_data.dart';
import 'detail_page.dart';

class PlaceListPage extends StatefulWidget {
  const PlaceListPage({super.key});

  @override
  State<PlaceListPage> createState() => _PlaceListPageState();
}

class _PlaceListPageState extends State<PlaceListPage> {
  String keyword = '';
  String selectedTag = '全部';

  @override
  Widget build(BuildContext context) {
    final tags = ['全部', '文化', '拍照', '親子', '鐵道'];
    final places = mockPlaces.where((p) {
      final isPlace = p.category == '景點';
      final matchKeyword = p.name.contains(keyword) || p.description.contains(keyword);
      final matchTag = selectedTag == '全部' || p.tags.contains(selectedTag);
      return isPlace && matchKeyword && matchTag;
    }).toList();

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('景點資訊', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),

          TextField(
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.search),
              hintText: '搜尋景點',
              border: OutlineInputBorder(),
            ),
            onChanged: (value) => setState(() => keyword = value),
          ),

          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            children: tags.map((tag) {
              return ChoiceChip(
                label: Text(tag),
                selected: selectedTag == tag,
                onSelected: (_) => setState(() => selectedTag = tag),
              );
            }).toList(),
          ),

          const SizedBox(height: 12),
          ...places.map(
                (place) {
              final favorite = isFavorite(place.name);

              return Card(
                child: ListTile(
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.network(place.imageUrl, width: 70, fit: BoxFit.cover),
                  ),
                  title: Text(place.name),
                  subtitle: Text('${place.openTime}・${place.rating} 分'),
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
                            toggleFavorite(FavoriteItem.fromPlace(place));
                          });

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                favorite ? '${place.name} 已取消收藏' : '${place.name} 已加入收藏',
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
                      MaterialPageRoute(builder: (_) => DetailPage(place: place)),
                    );
                  },
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
