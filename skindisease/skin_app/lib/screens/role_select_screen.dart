import 'package:flutter/material.dart';
import '../colors.dart';
import '../widgets.dart';
import 'login_screen.dart';

class RoleSelectScreen extends StatelessWidget {
  const RoleSelectScreen({super.key});

  Widget button(
      BuildContext context, String title, IconData icon, String role) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: AppWidgets.button(
        text: title,
        icon: icon,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => LoginScreen(role: role),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      body: Column(
        children: [

          // 🔥 TOP GRADIENT HEADER
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(top: 80, bottom: 40),
            decoration: const BoxDecoration(
              gradient: AppColors.aquaGradient,
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(30),
              ),
            ),
            child: Column(
              children: const [
                Icon(Icons.health_and_safety,
                    size: 60, color: Colors.white),
                SizedBox(height: 10),
                Text(
                  "DERMASENSE",
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),

          const SizedBox(height: 40),

          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                button(context, "Continue as User", Icons.person, "user"),
                button(context, "Continue as Admin",
                    Icons.admin_panel_settings, "admin"),
              ],
            ),
          )
        ],
      ),
    );
  }
}