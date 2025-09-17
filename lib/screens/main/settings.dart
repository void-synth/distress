import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: const [
          _SettingsTile(title: 'Silent mode'),
          _SettingsTile(title: 'Require PIN before open'),
          _SettingsTile(title: 'Use shake trigger'),
          _SettingsTile(title: 'Use power button trigger'),
          _SettingsTile(title: 'Use screen tap trigger'),
        ],
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final String title;
  const _SettingsTile({required this.title});

  @override
  Widget build(BuildContext context) {
    return SwitchListTile(
      title: Text(title),
      value: false,
      onChanged: (_) {},
    );
  }
}
