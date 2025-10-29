import 'package:flutter/material.dart';

import '../screens/add_section.dart';
import '../screens/homepage_section.dart';
import '../screens/profile_section.dart';
import '../widgets/load_screen.dart';

class NavigationPage extends StatefulWidget {
  const NavigationPage({super.key});

  @override
  State<NavigationPage> createState() => _NavigationPageState();
}

class _NavigationPageState extends State<NavigationPage> {
  int currentIndex = 0;

  final List<Widget> screens = [
    const HomepageSection(),
    const AddSection(),
    const ProfileSection(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentIndex,
        onDestinationSelected: (index) async {
          if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const LoadingPage(),
              ),
            );
            await Future.delayed(const Duration(seconds: 3));
            if (context.mounted) {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => const AddSection(),
                ),
              );
            }
          } else {
            setState(() {
              currentIndex = index;
            });
          }
        },
        backgroundColor: Colors.transparent,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysHide,
        height: 70,
        indicatorColor: Colors.transparent,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined, size: 26),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(
              Icons.add_circle,
              size: 40,
              color: Colors.amber,
            ),
            label: 'Add',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_3_rounded, size: 26),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}