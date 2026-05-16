import 'package:flutter/foundation.dart';

class FavoriteItem {
  final String name;
  final String category;
  final String description;
  final String imageUrl;
  final double rating;

  const FavoriteItem({
    required this.name,
    required this.category,
    required this.description,
    required this.imageUrl,
    required this.rating,
  });

  factory FavoriteItem.fromPlace(dynamic place) {
    return FavoriteItem(
      name: place.name,
      category: place.category,
      description: place.description,
      imageUrl: place.imageUrl,
      rating: place.rating,
    );
  }
}

final ValueNotifier<List<FavoriteItem>> favoriteStore =
    ValueNotifier<List<FavoriteItem>>([]);

bool isFavorite(String name) {
  return favoriteStore.value.any((item) => item.name == name);
}

void toggleFavorite(FavoriteItem item) {
  if (isFavorite(item.name)) {
    favoriteStore.value = favoriteStore.value
        .where((favorite) => favorite.name != item.name)
        .toList();
  } else {
    favoriteStore.value = [...favoriteStore.value, item];
  }
}

void removeFavorite(String name) {
  favoriteStore.value = favoriteStore.value
      .where((favorite) => favorite.name != name)
      .toList();
}
