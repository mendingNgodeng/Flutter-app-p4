import 'package:flutter/material.dart';
import 'widget/button/bottomButton.dart';
import 'widget/sidebar.dart';
import 'page/media_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'New app',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  final String title;
  const MyHomePage({super.key, required this.title});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    // yes i didn't make the others, just media page here :V
    // Pages moves by indexes
    const Center(child: Text("Home Page")),
    const MediaPage(),
    const Center(child: Text("Pesan Page")),
    const Center(child: Text("Profile Page")),
  ];

  // yes disesuaikan
  final List<String> _titles = ["Fast App", "Media", "Pesan", "Profile"];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const Sidebar(),
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(_titles[_selectedIndex]), // dynamic title
      ),
      body: IndexedStack(index: _selectedIndex, children: _pages),
      bottomNavigationBar: Bottombutton(
        selectedIndex: _selectedIndex,
        onItemTapped: _onItemTapped,
      ),
    );
  }
}
