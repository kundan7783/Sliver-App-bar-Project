import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:sliver_app_baar_demo/screens/booking_screen.dart';
import 'package:sliver_app_baar_demo/screens/favorite_screen.dart';
import 'package:sliver_app_baar_demo/screens/home_screen.dart';
import 'package:sliver_app_baar_demo/screens/profile_screen.dart';
import 'package:sliver_app_baar_demo/screens/search_screen.dart';

class BottomNavigationBarScreen extends StatefulWidget {
  const BottomNavigationBarScreen({super.key});

  @override
  State<BottomNavigationBarScreen> createState() => _BottomNavigationBarScreenState();
}

class _BottomNavigationBarScreenState extends State<BottomNavigationBarScreen> {

  int currentIndex = 0;
  bool isVisible = true;

  /// 🔥 SCREENS
  final List<Widget> _screens = const [
    HomeScreen(),
    BookingScreen(),
    SizedBox(),
    FavoriteScreen(),
    ProfileScreen(),
  ];

  /// 🔥 NAV BAR CONTROL
  void toggleNavbar(bool visible) {
    if (isVisible != visible) {
      setState(() {
        isVisible = visible;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0f172a),
      body: Stack(
        children: [

          /// 🔥 SCREEN
          NotificationListener<UserScrollNotification>(
            onNotification: (notification) {
              if (notification.direction == ScrollDirection.reverse) {
                toggleNavbar(false);
              } else if (notification.direction == ScrollDirection.forward) {
                toggleNavbar(true);
              }
              return true;
            },
            child: _screens[currentIndex],
          ),

          /// 🔥 BOTTOM NAV
          AnimatedPositioned(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeOut,
            bottom: isVisible ? 0 : -90,
            left: 0,
            right: 0,
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
              decoration: BoxDecoration(
                color: const Color(0xff334155).withOpacity(0.95),
                borderRadius: BorderRadius.circular(20),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 5.0),
                  child: BottomNavigationBar(
                    type: BottomNavigationBarType.fixed,
                    backgroundColor: Colors.transparent,
                    elevation: 0,
                    currentIndex: currentIndex,
                    selectedItemColor: const Color(0xff60a5fa),
                    unselectedItemColor: const Color(0xff94a3b8),

                    onTap: (index) {
                      if (index == 2) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const SearchScreen()),
                        );
                      } else {
                        setState(() {
                          currentIndex = index;
                        });
                      }
                    },
                    items: const [
                      BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
                      BottomNavigationBarItem(icon: Icon(CupertinoIcons.book_circle), label: "Booking"),
                      BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
                      BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: "Favorite"),
                      BottomNavigationBarItem(icon: Icon(Icons.account_circle_outlined), label: "Profile"),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}