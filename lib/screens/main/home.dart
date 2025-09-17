import 'package:flutter/material.dart';
import '../../core/constants.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.appTitle)),
      body: Center(
        child: SizedBox(
          width: 220,
          height: 220,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.dangerRed,
              shape: const CircleBorder(),
            ),
            onPressed: () {
              // TODO: Hook to trigger distress flow
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Distress trigger pressed')),
              );
            },
            child: const Text(
              'SOS',
              style: TextStyle(
                color: Colors.white,
                fontSize: 56,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
