import 'package:flutter/foundation.dart';

enum ChairStatus { available, booked }

class Wheelchair {
  final int id;
  ChairStatus status;
  Wheelchair(this.id, this.status);
}

class AppState extends ChangeNotifier {
  static final AppState I = AppState._();
  AppState._();

  final List<Wheelchair> chairs = [
    for (int i = 1; i <= 5; i++) Wheelchair(i, ChairStatus.available),
    for (int i = 6; i <= 8; i++) Wheelchair(i, ChairStatus.booked),
  ];
  final List<int> basket = [];

  String? userName;
  String accountType = 'pilgrim';

  bool get loggedIn => userName != null;
  int get availableCount =>
      chairs.where((c) => c.status == ChairStatus.available).length;

  void login(String name, String type) {
    userName = name;
    accountType = type;
    notifyListeners();
  }

  void logout() {
    userName = null;
    basket.clear();
    notifyListeners();
  }

  void addToBasket(int id) {
    if (!basket.contains(id)) basket.add(id);
    notifyListeners();
  }

  void removeFromBasket(int id) {
    basket.remove(id);
    notifyListeners();
  }

  void clearBasket() {
    basket.clear();
    notifyListeners();
  }

  void confirmBooking() {
    for (final c in chairs) {
      if (basket.contains(c.id)) c.status = ChairStatus.booked;
    }
    basket.clear();
    notifyListeners();
  }
}