import 'package:flutter/material.dart';
import '../widgets/ai_floating_button.dart';
import 'home_page.dart';
import 'map_page.dart';
import 'place_list_page.dart';
import 'food_page.dart';
import 'traffic_page.dart';
import 'profile_page.dart';

class MainScaffold extends StatefulWidget {
  const MainScaffold({super.key});

  @override
  State<MainScaffold> createState() => _MainScaffoldState();
}

class _MainScaffoldState extends State<MainScaffold> {
  int index = 0;
  void changeIndex(int newIndex) {
    setState(() {
      index = newIndex;
    });
  }
  List<Widget> get pages => [
    HomePage(onQuickJump: changeIndex),
    const MapPage(),
    const PlaceListPage(),
    const FoodPage(),
    const TrafficPage(),
    const ProfilePage(),
  ];


  final titles = const [
    '探索諸羅',
    '地圖導覽',
    '景點資訊',
    '美食資訊',
    '交通資訊',
    '個人資訊',
  ];

  void changePage(int value) {
    setState(() => index = value);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFFFF3E0), Color(0xFFE8F5E9)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: ListView(
            children: [
              const DrawerHeader(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFFFF9800), Color(0xFF4CAF50)],
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.travel_explore, color: Colors.white, size: 46),
                    SizedBox(height: 12),
                    Text(
                      'Explore Chiayi',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '探索諸羅・嘉義小旅行',
                      style: TextStyle(color: Colors.white),
                    ),
                  ],
                ),
              ),
              _drawerItem(Icons.home, '首頁最新消息', 0),
              _drawerItem(Icons.map, '地圖導覽', 1),
              _drawerItem(Icons.place, '景點資訊', 2),
              _drawerItem(Icons.restaurant, '美食資訊', 3),
              _drawerItem(Icons.directions_bus, '交通資訊', 4),
              _drawerItem(Icons.person, '個人資訊', 5),
            ],
          ),
        ),
      ),
      appBar: AppBar(
        title: Text(titles[index]),
        centerTitle: true,
        backgroundColor: const Color(0xFFFF9800),
        foregroundColor: Colors.white,
        elevation: 3,
      ),
      body: Stack(
        children: [
          pages[index],
          const AiFloatingButton(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        backgroundColor: const Color(0xFFFFF8E1),
        indicatorColor: const Color(0xFFFFCC80),
        onDestinationSelected: (value) {
          setState(() => index = value);
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: '首頁'),
          NavigationDestination(icon: Icon(Icons.map), label: '地圖'),
          NavigationDestination(icon: Icon(Icons.place), label: '景點'),
          NavigationDestination(icon: Icon(Icons.restaurant), label: '美食'),
          NavigationDestination(icon: Icon(Icons.directions_bus), label: '交通'),
          NavigationDestination(icon: Icon(Icons.person), label: '個人'),
        ],
      ),
    );
  }

  Widget _drawerItem(IconData icon, String title, int pageIndex) {
    return ListTile(
      leading: Icon(icon, color: Colors.green),
      title: Text(title),
      onTap: () => changePage(pageIndex),
    );
  }
}