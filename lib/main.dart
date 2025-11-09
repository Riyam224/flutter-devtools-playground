import 'package:flutter/material.dart';
import 'pages/inspector_page.dart';
import 'pages/network_page.dart';
import 'pages/logging_page.dart';
import 'pages/cpu_page.dart';
import 'pages/memory_page.dart';
import 'pages/performance_page.dart';

void main() {
  runApp(const DevToolsPlayground());
}

class DevToolsPlayground extends StatelessWidget {
  const DevToolsPlayground({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter DevTools Playground',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        brightness: Brightness.dark,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final pages = {
      '🧱 Flutter Inspector': const InspectorPage(),
      '🌐 Network View': const NetworkPage(),
      '🪵 Logging View': const LoggingPage(),
      '🧠 CPU Profiler': const CpuPage(),
      '💾 Memory View': const MemoryPage(),
      '🎨 Performance View': const PerformancePage(),
    };

    return Scaffold(
      appBar: AppBar(title: const Text('DevTools Playground')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: pages.entries.map((entry) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => entry.value),
              ),
              child: Text(entry.key),
            ),
          );
        }).toList(),
      ),
    );
  }
}
