import 'package:flutter/material.dart';
import 'package:flutter_exam/screens/home_content.dart';
import 'package:flutter_exam/screens/home_page.dart';
import 'package:flutter_exam/screens/profile_page.dart';
 // Import ProductsPage

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;

  final List<Widget> screens = const [
    HomeContentPage(),
    HomePage(),
    // Added ProductsPage
    ProfilePage(),
  ];

  void _onTap(int index) {
    setState(() {
      currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: currentIndex,
        children: screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: _onTap,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          // BottomNavigationBarItem(
          //   icon: Icon(Icons.hourglass_empty_sharp),
          //   label: 'Posts',
          // ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Products', // New Products tab
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

    
  
