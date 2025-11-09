import 'package:flutter/material.dart';

class MemoryPage extends StatefulWidget {
  const MemoryPage({super.key});

  @override
  State<MemoryPage> createState() => _MemoryPageState();
}

class _MemoryPageState extends State<MemoryPage> {
  // قائمة لتخزين بيانات ضخمة في الذاكرة
  final List<List<int>> bigData = [];

  void addMemoryLoad() {
    // إنشاء بيانات وهمية (مليون عنصر)
    List<int> data = List.generate(1000000, (i) => i);
    bigData.add(data);
    setState(() {});
  }

  void clearMemory() {
    bigData.clear();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Memory View')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '🧠 Lists stored in memory: ${bigData.length}',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: addMemoryLoad,
              child: const Text('Add 1M Data'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: clearMemory,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: const Text('Clear Memory'),
            ),
          ],
        ),
      ),
    );
  }
}
