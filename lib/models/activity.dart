class Activity {
  final String id;
  final double latitude;
  final double longitude;
  final String imagePath;
  final DateTime timestamp;

  Activity({
    required this.id,
    required this.latitude,
    required this.longitude,
    required this.imagePath,
    required this.timestamp,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'latitude': latitude,
    'longitude': longitude,
    'imagePath': imagePath,
    'timestamp': timestamp.toIso8601String(),
  };

  factory Activity.fromJson(Map<String, dynamic> json) => Activity(
    id: json['id'],
    latitude: (json['latitude']).toDouble(),
    longitude: (json['longitude']).toDouble(),
    imagePath: json['imagePath'],
    timestamp: DateTime.parse(json['timestamp']),
  );
}
