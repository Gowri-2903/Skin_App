import 'package:flutter/material.dart';
import '../session.dart';
import '../colors.dart';
import '../widgets.dart';
import '../services/api_service.dart';
import 'role_select_screen.dart';

class ProfileScreen extends StatelessWidget {
  final String username;
  final String role;

  const ProfileScreen({
    super.key,
    required this.username,
    required this.role,
  });

  void logout(BuildContext context) {
    UserSession.username = "";
    UserSession.role = "";

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const RoleSelectScreen()),
      (route) => false,
    );
  }

  void changePassword(BuildContext context) {
    TextEditingController controller = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Change Password"),
        content: TextField(
          controller: controller,
          obscureText: true,
          decoration: const InputDecoration(labelText: "New Password"),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel")),
          ElevatedButton(
            onPressed: () async {
              if (controller.text.isEmpty) return;

              var res = await ApiService.changePassword(
                  username, controller.text);

              Navigator.pop(context);

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    res["message"] ?? res["error"] ?? "Updated",
                  ),
                ),
              );
            },
            child: const Text("Update"),
          )
        ],
      ),
    );
  }

  Widget tile(IconData icon, String title, VoidCallback onTap) {
    return AppWidgets.card(
      child: ListTile(
        leading: Icon(icon, color: AppColors.primary),
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppWidgets.appBar(context, "Profile"),

      body: Column(
        children: [

          // 🔥 GRADIENT HEADER
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(25),
            decoration: const BoxDecoration(
              gradient: AppColors.aquaGradient,
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(30),
              ),
            ),
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 35,
                  child: Icon(Icons.person, size: 30),
                ),
                const SizedBox(height: 10),
                Text(username,
                    style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16)),
                Text("Role: $role",
                    style: const TextStyle(color: Colors.white70)),
              ],
            ),
          ),

          const SizedBox(height: 20),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [

                tile(Icons.lock, "Change Password",
                    () => changePassword(context)),

                const SizedBox(height: 10),

                AppWidgets.button(
                  text: "Logout",
                  icon: Icons.logout,
                  onPressed: () => logout(context),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}