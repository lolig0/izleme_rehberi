import 'package:flutter/material.dart';
import '../models/media_item.dart';

// Geçici bellek içi depo. Sonraki aşamada Provider + SQLite olacak.
class Store extends ChangeNotifier {
  final favorites = <int>{};
  final entries = <int, WatchEntry>{};
  bool dark = false;

  void toggleFavorite(int id) {
    if (!favorites.remove(id)) favorites.add(id);
    notifyListeners();
  }

  void setStatus(int id, WatchStatus s) {
    entries.putIfAbsent(id, () => WatchEntry(s)).status = s;
    notifyListeners();
  }

  void remove(int id) {
    entries.remove(id);
    notifyListeners();
  }

  void setDark(bool value) {
    dark = value;
    notifyListeners();
  }
}

final store = Store();
