import 'package:flutter/material.dart';
import 'package:social_media_app/screens/profile_screen.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          // 👤 USER PROFILE HEADER
          UserAccountsDrawerHeader(
            currentAccountPicture: const CircleAvatar(
              backgroundImage: NetworkImage(
                "https://i.pravatar.cc/300",
              ),
            ),
            accountName: const Text("Anime Fan"),
            accountEmail: const Text("animefan@email.com"),
            decoration: const BoxDecoration(
              color: Colors.deepPurple,
            ),
          ),

          // 🏠 HOME
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text("Home"),
          ),

          // 👤 PROFILE
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text("Profile"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const ProfileScreen(),
                ),
              );
            },
          ),

          // ❤️ FAVORITES
          ListTile(
            leading: const Icon(Icons.favorite),
            title: const Text("Favorites"),
            onTap: () {},
          ),

          // ⚙️ SETTINGS
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text("Settings"),
            onTap: () {},
          ),

          const Divider(),

          // 🚪 LOGOUT
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text("Logout"),
            onTap: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}