import 'package:flutter/material.dart';
class StylesScreen extends StatelessWidget {
  const StylesScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Style napisów')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.construction, size: 48),
            SizedBox(height: 12),
            Text('Ekran w budowie — placeholder UI'),
          ],
        ),
      ),
    );
  }
}
