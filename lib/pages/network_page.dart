import 'package:flutter/material.dart';
import '../utils/api_service.dart';

class NetworkPage extends StatefulWidget {
  const NetworkPage({super.key});

  @override
  State<NetworkPage> createState() => _NetworkPageState();
}

class _NetworkPageState extends State<NetworkPage> {
  List<dynamic>? posts;
  bool isLoading = false;

  void loadData() async {
    setState(() => isLoading = true);
    posts = await ApiService.fetchPosts();
    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Network View')),
      body: Center(
        child: isLoading
            ? const CircularProgressIndicator()
            : posts == null
                ? ElevatedButton(
                    onPressed: loadData, child: const Text('Fetch Posts'))
                : ListView.builder(
                    itemCount: posts!.length,
                    itemBuilder: (_, i) => ListTile(
                      title: Text(posts![i]['title']),
                    ),
                  ),
      ),
    );
  }
}
