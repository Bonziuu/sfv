import 'package:flutter/material.dart';
class PaywallScreen extends StatelessWidget {
  const PaywallScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Paywall — SFV Pro')),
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
