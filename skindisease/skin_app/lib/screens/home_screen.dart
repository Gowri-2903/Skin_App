import 'package:flutter/material.dart';
import '../colors.dart';
import '../session.dart';
import 'upload_screen.dart';
import 'history_screen.dart';
import 'profile_screen.dart';
import 'admin_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int index = 0;

  @override
  Widget build(BuildContext context) {

    final screens = [
      const UploadScreen(),
      const HistoryScreen(),
      ProfileScreen(
        username: UserSession.username,
        role: UserSession.role,
      ),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        title: const Text("DERMASENSE"),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: AppColors.aquaGradient,
          ),
        ),
      ),

      body: screens[index],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        selectedItemColor: AppColors.primary,
        onTap: (i) => setState(() => index = i),
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.camera_alt), label: "Scan"),
          BottomNavigationBarItem(
              icon: Icon(Icons.history), label: "History"),
          BottomNavigationBarItem(
              icon: Icon(Icons.person), label: "Profile"),
        ],
      ),

      floatingActionButton: UserSession.role == "admin"
          ? FloatingActionButton(
              backgroundColor: AppColors.primary,
              child: const Icon(Icons.admin_panel_settings),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const AdminScreen()),
                );
              },
            )
          : null,
    );
  }
}