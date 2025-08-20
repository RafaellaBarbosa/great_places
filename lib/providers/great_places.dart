import 'dart:io';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:great_places/models/place.dart';
import 'package:great_places/utils/db_util.dart';

class GreatPlaces with ChangeNotifier {
  List<Place> _items = [];

  List<Place> get items {
    return [..._items];
  }

  Future<void> loadPlaces() async {
    final dataList = await DbUtil.getData('places');
    _items = dataList
        .map(
          (item) => Place(
            id: item['id'],
            title: item['title'],
            image: File(item['image']),
            location: PlaceLocation(latitude: 1, longitude: 2),
          ),
        )
        .toList();
    notifyListeners();
  }

  int get itemsCount {
    return _items.length;
  }

  Place itemByIndex(int index) {
    return _items[index];
  }

  void addPlace(String title, File image, PlaceLocation location) {
    final newPlace = Place(
      id: Random().nextDouble().toString(),
      title: title,
      image: image,
      location: location,
    );

    _items.add(newPlace);
    DbUtil.insert('places', {
      'id': newPlace.id,
      'title': newPlace.title,
      'image': newPlace.image.path,
    });
    notifyListeners();
  }

  Place findById(String id) {
    return _items.firstWhere((place) => place.id == id);
  }

  void updatePlace(
    String id,
    String title,
    File image,
    PlaceLocation location,
  ) {
    final placeIndex = _items.indexWhere((place) => place.id == id);
    if (placeIndex >= 0) {
      _items[placeIndex] = Place(
        id: id,
        title: title,
        image: image,
        location: location,
      );
      notifyListeners();
    }
  }

  void deletePlace(String id) {
    _items.removeWhere((place) => place.id == id);
    notifyListeners();
  }
}
