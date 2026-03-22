import 'package:flutter/material.dart';
import 'package:news/screens/category_screen.dart';
import 'package:news/screens/details_screen.dart';
import 'package:news/screens/homePage.dart';
import 'package:liquid_glass_navbar/liquid_glass_navbar.dart';
import 'package:news/screens/news_screen.dart';

void main() {
  runApp(const news());
}

class news extends StatefulWidget {
  const news({super.key});

  @override
  State<news> createState() => _newsState();
}

class _newsState extends State<news> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    Homepage(),
    NewsScreen(),
    Center(child: Text("⚙️ Settings", style: TextStyle(fontSize: 22))),
  ];
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LiquidGlassNavBar(
        currentIndex: _currentIndex,
        onPageChanged: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        pages: _pages,
        items: [
          const LiquidGlassNavItem(icon: Icons.home, label: "Home"),
          const LiquidGlassNavItem(icon: Icons.newspaper, label: "News"),
          const LiquidGlassNavItem(icon: Icons.settings, label: "Settings"),
        ],
        backgroundColor: Colors.white,
        itemColor: Colors.black,
        bubbleColor: Colors.blueAccent,
        blurStrength: 10,
        showBubble: true,
        enableDragging: true,
      ),
      routes: {
        'category_screen': (context) => CategoryScreen(),
        'details_screen': (context) => DetailsScreen(),
      },
    );
  }
}
