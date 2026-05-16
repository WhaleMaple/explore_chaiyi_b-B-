import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/app_provider.dart';

class ItineraryPage extends ConsumerWidget {
  const ItineraryPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final itinerary = ref.watch(itineraryProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('我的行程表')),
      body: itinerary.isEmpty
          ? const Center(child: Text('尚未加入任何景點或美食'))
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: itinerary.length,
        itemBuilder: (_, index) {
          final place = itinerary[index];
          return Card(
            child: ListTile(
              leading: CircleAvatar(child: Text('${index + 1}')),
              title: Text(place.name),
              subtitle: Text(place.category),
              trailing: IconButton(
                icon: const Icon(Icons.delete),
                onPressed: () {
                  ref.read(itineraryProvider.notifier).removePlace(place);
                },
              ),
            ),
          );
        },
      ),
    );
  }
}