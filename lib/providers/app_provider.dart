import 'dart:math';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/mock_data.dart';
import '../models/place.dart';

final favoriteProvider =
  StateNotifierProvider<FavoriteNotifier, List<Place>>((ref) {
  return FavoriteNotifier();
});

class FavoriteNotifier extends StateNotifier<List<Place>> {
  FavoriteNotifier() : super([]);

  void toggle(Place place) {
    final exists = state.any((p) => p.id == place.id);
    if (exists) {
      state = state.where((p) => p.id != place.id).toList();
    } else {
      state = [...state, place];
    }
  }

  bool isFavorite(Place place) {
    return state.any((p) => p.id == place.id);
  }
}

final itineraryProvider =
StateNotifierProvider<ItineraryNotifier, List<Place>>((ref) {
  return ItineraryNotifier();
});

class ItineraryNotifier extends StateNotifier<List<Place>> {
  ItineraryNotifier() : super([]);

  void addPlace(Place place) {
    if (!state.any((p) => p.id == place.id)) {
      state = [...state, place];
    }
  }

  void removePlace(Place place) {
    state = state.where((p) => p.id != place.id).toList();
  }
}

final randomRecommendProvider = Provider<Place>((ref) {
  final random = Random();
  return mockPlaces[random.nextInt(mockPlaces.length)];
});