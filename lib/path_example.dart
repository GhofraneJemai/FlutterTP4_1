import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';

class PathExample extends StatefulWidget {
  const PathExample({super.key});
  @override
  _PathExampleState createState() => _PathExampleState();
}

class _PathExampleState extends State<PathExample> {
  String documentsPath = '';
  String tempPath = '';

  @override
  void initState() {
    super.initState();
    getPaths();
  }

  Future<void> getPaths() async {
    final docDir = await getApplicationDocumentsDirectory();
    final tempDir = await getTemporaryDirectory();
    setState(() {
      documentsPath = docDir.path;
      tempPath = tempDir.path;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Path Provider')),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [
            Text('Doc path: $documentsPath', style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 8),
            Text('Temp path: $tempPath', style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
