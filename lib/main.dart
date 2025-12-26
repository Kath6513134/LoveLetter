import 'package:flutter/material.dart';
import 'package:love_letter/Packages/LoveLetter.dart';

//Ignore this part: NEVER CHANGE IT!!
void main() {
  runApp(const MyApp());
}

//Widget yang passive, gk perlu ganti2
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Karina',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.white),
      ),
      home: const MyHomePage(title: 'Santa Laurensia'),
    );
  }
}

//Stateful = akan ganti2 angkanya. Counternya kan ++
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Center(child: Text(widget.title)),
      ),
      body: AlphabetChainGame(),
    );

  }
}

