import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/activity_provider.dart';

class ActivityListScreen extends StatelessWidget {
  const ActivityListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final prov = Provider.of<ActivityProvider>(context);

    return ListView.builder(
      itemCount: prov.recentLocal.length,
      itemBuilder: (context, i) {
        final a = prov.recentLocal[i];
        return ListTile(
          leading: Image.file(File(a.imagePath), width: 60, height: 60),
          title: Text(a.timestamp.toString()),
          subtitle: Text("Lat: ${a.latitude}, Lng: ${a.longitude}"),
          trailing: IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () => prov.deleteActivity(a.id),
          ),
        );
      },
    );
  }
}
