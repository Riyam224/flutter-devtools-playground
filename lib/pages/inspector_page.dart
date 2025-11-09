import 'package:flutter/material.dart';

class InspectorPage extends StatelessWidget {
  const InspectorPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter Inspector')),
      body: ListView.builder(
        itemCount: 50,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(Icons.star),
            title: Text('Item #$index'),
            subtitle: const Text('Tap to inspect widget tree in DevTools'),
          );
        },
      ),
    );
  }
}
