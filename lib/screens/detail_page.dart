import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/place.dart';
import '../providers/app_provider.dart';

class DetailPage extends ConsumerWidget {
  final Place place;

  const DetailPage({super.key, required this.place});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favorites = ref.watch(favoriteProvider);
    final isFavorite = favorites.any((p) => p.id == place.id);

    return Scaffold(
      appBar: AppBar(title: Text(place.name)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: Image.network(place.imageUrl, height: 220, fit: BoxFit.cover),
          ),
          const SizedBox(height: 16),

          Text(place.name, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
          Text('${place.category}・評分 ${place.rating}'),
          const SizedBox(height: 12),
          Text(place.description),
          const SizedBox(height: 12),
          Text('營業時間：${place.openTime}'),
          Text('位置：${place.lat}, ${place.lng}'),

          const SizedBox(height: 20),
          Wrap(
            spacing: 8,
            children: place.tags.map((t) => Chip(label: Text(t))).toList(),
          ),

          const SizedBox(height: 20),
          FilledButton.icon(
            icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
            label: Text(isFavorite ? '取消收藏' : '加入收藏'),
            onPressed: () {
              ref.read(favoriteProvider.notifier).toggle(place);
            },
          ),

          FilledButton.icon(
            icon: const Icon(Icons.calendar_month),
            label: const Text('加入行程'),
            onPressed: () {
              ref.read(itineraryProvider.notifier).addPlace(place);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('${place.name} 已加入行程表')),
              );
            },
          ),
        ],
      ),
    );
  }
}