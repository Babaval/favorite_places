import 'dart:io';
import 'dart:typed_data';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:favorite_places/models/place.dart';
import 'package:latlong2/latlong.dart';

class UserPlacesNotifier extends StateNotifier<List<Place>> {
  UserPlacesNotifier() : super([]);

  void addPlace(
    String title,
    File? imageFile,
    Uint8List? imageBytes,
    LatLng? location,
  ) {
    final newPlace = Place(
      title: title,
      imageFile: imageFile,
      imageBytes: imageBytes,
      location: location,
    );
    state = [...state, newPlace];
  }
}

final userPlacesProvider =
    StateNotifierProvider<UserPlacesNotifier, List<Place>>(
  (ref) => UserPlacesNotifier(),
);