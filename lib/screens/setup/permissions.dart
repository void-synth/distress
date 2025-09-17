import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

class PermissionsScreen extends StatefulWidget {
  const PermissionsScreen({super.key});

  @override
  State<PermissionsScreen> createState() => _PermissionsScreenState();
}

class _PermissionsScreenState extends State<PermissionsScreen> {
  Future<void> _requestAll() async {
    await [
      Permission.locationWhenInUse,
      Permission.locationAlways,
      Permission.sms,
      Permission.notification,
      Permission.activityRecognition,
    ].request();

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Permissions requested')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Permissions')),
      body: Center(
        child: ElevatedButton(
          onPressed: _requestAll,
          child: const Text('Grant Permissions'),
        ),
      ),
    );
  }
}
