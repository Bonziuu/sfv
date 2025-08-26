import 'package:flutter/material.dart';


class PaywallScreen extends StatelessWidget {
const PaywallScreen({super.key});


@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(title: const Text('SFV PRO')),
body: Padding(
padding: const EdgeInsets.all(24.0),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text('Odblokuj PRO', style: Theme.of(context).textTheme.headlineSmall),
const SizedBox(height: 12),
const Text('• Bez limitu długości\n• 1080p eksport\n• Bez znaku wodnego'),
const Spacer(),
FilledButton(
onPressed: () {},
child: const Text('Rozpocznij 3‑dniowy trial'),
)
],
),
),
);
}
}