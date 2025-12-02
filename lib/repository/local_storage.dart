import 'package:hive/hive.dart';
import '../models/activity.dart';
import 'dart:convert';

class LocalStorage {
  final Box box = Hive.box('activitiesBox');
  static const String key = 'recent_activities';

  List<Activity> getActivities() {
    final raw = box.get(key);
    if (raw == null) return [];
    final List decoded = jsonDecode(raw);
    return decoded.map((e) => Activity.fromJson(e)).toList();
  }

  Future<void> saveActivities(List<Activity> acts) async {
    final trimmed = acts.take(5).toList();
    final json = jsonEncode(trimmed.map((e) => e.toJson()).toList());
    await box.put(key, json);
  }
}
