import 'dart:math';
import 'package:flutter/material.dart';

class CpuPage extends StatefulWidget {
  const CpuPage({super.key});

  @override
  State<CpuPage> createState() => _CpuPageState();
}

class _CpuPageState extends State<CpuPage> {
  int result = 0;

  void heavyTask() {
    final random = Random();
    int sum = 0;
    for (int i = 0; i < 50000000; i++) {
      sum += random.nextInt(10);
    }
    setState(() => result = sum);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('CPU Profiler')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Result: $result'),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: heavyTask,
              child: const Text('Run Heavy Task'),
            ),
          ],
        ),
      ),
    );
  }
}
