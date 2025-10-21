import 'dart:convert';
import 'package:flutter/material.dart';
import 'pizza.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter JSON Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});
  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // Not strictly needed here, but kept for compatibility with workshop
  String pizzaString = '';

  @override
  void initState() {
    super.initState();
    // readJsonFile(); // FutureBuilder will call it
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('JSON Pizzas')),
      body: Container(
        padding: const EdgeInsets.all(8.0),
        child: FutureBuilder<List<Pizza>>(
          future: readJsonFile(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return Center(child: Text('Error: ${snapshot.error}'));
            }
            final pizzas = snapshot.data ?? [];
            return ListView.builder(
              itemCount: pizzas.length,
              itemBuilder: (context, index) {
                final p = pizzas[index];
                return Card(
                  child: ListTile(
                    title: Text(p.pizzaName),
                    subtitle: Text('${p.description}  - € ${p.price}'),
                    leading: p.imageUrl.isEmpty
                        ? CircleAvatar(child: Text(p.pizzaName.isNotEmpty ? p.pizzaName[0] : '?'))
                        : CircleAvatar(backgroundImage: NetworkImage(p.imageUrl)),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }

  Future<List<Pizza>> readJsonFile() async {
    final myString =
        await DefaultAssetBundle.of(context).loadString('assets/pizzalist.json');
    final List<dynamic> myMap = jsonDecode(myString) as List<dynamic>;
    final List<Pizza> myPizzas = myMap
        .map((e) => Pizza.fromJson(e as Map<String, dynamic>))
        .toList(growable: false);
    // optional: setState(() { pizzaString = myString; });
    return myPizzas;
  }
}
