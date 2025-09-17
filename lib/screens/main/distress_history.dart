import 'package:flutter/material.dart';

class DistressHistoryScreen extends StatelessWidget {
  const DistressHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Distress History')),
      body: ListView.separated(
        itemCount: 5,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, index) {
          return ListTile(
            title: Text('Alert #${index + 1}'),
            subtitle: const Text('Location: 00.0000, 00.0000'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {},
          );
        },
      ),
    );
  }
}
