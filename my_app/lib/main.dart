import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Homepage',
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatelessWidget {
  final List<Map<String, dynamic>> items = [
    {'label': 'CCS', 'icon': Icons.computer, 'color': Colors.blueAccent},
    {'label': 'COA', 'icon': Icons.school, 'color': Colors.purpleAccent},
    {'label': 'CBAE', 'icon': Icons.business_center, 'color': Colors.orangeAccent},
    {'label': 'EDUC', 'icon': Icons.menu_book, 'color': Colors.tealAccent},
    {'label': 'OSA', 'icon': Icons.people, 'color': Colors.greenAccent},
    {'label': 'Library', 'icon': Icons.local_library, 'color': Colors.pinkAccent},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.grey[100],

        appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        elevation: 0,
        centerTitle: true,
        title: const Text(
        'University Portal',
        style: TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 22,
        color: Colors.white,
    ),
    ),
    ),

    body: Column(
    children: [
    const SizedBox(height: 30),

    // LOGO
    Center(
    child: Container(
    width: 130,
    height: 130,
    decoration: BoxDecoration(
    shape: BoxShape.circle,
    gradient: LinearGradient(
    colors: [Colors.deepPurple, Colors.purpleAccent],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    ),
    boxShadow: [
    BoxShadow(
    color: Colors.purple.withOpacity(0.3),
    blurRadius: 10,
    offset: const Offset(0, 6),
    )
    ],
    ),
    child: ClipOval(
    child: Image.network(
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQtwXNMuk0CMZQpVbXdg-7jx9Oo4_VOXnI5LA&s',
    fit: BoxFit.cover,
    ),
    ),
    ),
    ),

    const SizedBox(height: 25),

    const Text(
    'Welcome to the Homepage',
    style: TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: Colors.black87,
    ),
    ),

    const SizedBox(height: 30),

    // GRID MENU
    Expanded(
    child: Padding(
    padding: const EdgeInsets.symmetric(horizontal: 20.0),
    child: GridView.builder(
    itemCount: items.length,
    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 2,
    mainAxisSpacing: 20,
    crossAxisSpacing: 20,
    ),
    itemBuilder: (context, index) {
    final item = items[index];
    return GestureDetector(
    onTap: () {
    print("Tapped on ${item['label']}");
    },
    child: Container(
    decoration: BoxDecoration(
    borderRadius: BorderRadius.circular(20),
    gradient: LinearGradient(
    colors: [item['color'], Colors.white],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    ),
    boxShadow: [
    BoxShadow(
    color: item['color'].withOpacity(0.3),
    blurRadius: 10,
    offset: const Offset(0, 6),
    )
    ],
    ),
    child: Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
    Icon(
    ite
