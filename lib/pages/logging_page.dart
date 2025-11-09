import 'package:flutter/material.dart';

class LoggingPage extends StatelessWidget {
  const LoggingPage({super.key});

  void generateLogs() {
    debugPrint('🟢 Info: App started');
    debugPrint('🟡 Warning: This is a test warning');
    debugPrint('🔴 Error: Something went wrong');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Logging View')),
      body: Center(
        child: ElevatedButton(
          onPressed: generateLogs,
          child: const Text('Generate Logs'),
        ),
      ),
    );
  }
}
