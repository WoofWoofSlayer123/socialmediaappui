import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),

          // Profile picture
          const CircleAvatar(
            radius: 50,
            backgroundImage: NetworkImage(
              "https://i.pravatar.cc/300",
            ),
          ),

          const SizedBox(height: 10),

          const Text(
            "Anime Fan",
            style: TextStyle(fontSize: 22),
          ),

          const SizedBox(height: 5),

          const Text("Otaku | Cosplayer | Gamer"),

          const SizedBox(height: 20),

          // Stats
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: const [
              Column(
                children: [
                  Text("120"),
                  Text("Posts"),
                ],
              ),
              Column(
                children: [
                  Text("3.5K"),
                  Text("Followers"),
                ],
              ),
              Column(
                children: [
                  Text("500"),
                  Text("Following"),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}