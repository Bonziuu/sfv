import 'package:flutter/material.dart';
class EditScreen extends StatelessWidget {
  const EditScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edycja napisów')),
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
