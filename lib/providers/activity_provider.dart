import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/activity.dart';
import '../repository/local_storage.dart';

class ActivityProvider extends ChangeNotifier {
  List<Activity> recentLocal = [];
  final LocalStorage storage = LocalStorage();

  void loadLocal() {
    recentLocal = storage.getActivities();
    notifyListeners();
  }

  Future<void> addActivity(double lat, double lng, String image) async {
    final act = Activity(
      id: const Uuid().v4(),
      latitude: lat,
      longitude: lng,
      imagePath: image,
      timestamp: DateTime.now(),
    );

    recentLocal.insert(0, act);
    if (recentLocal.length > 5) {
      recentLocal = recentLocal.sublist(0, 5);
    }

    await storage.saveActivities(recentLocal);
    notifyListeners();
  }

  void deleteActivity(String id) async {
    recentLocal.removeWhere((a) => a.id == id);
    await storage.saveActivities(recentLocal);
    notifyListeners();
  }
}
