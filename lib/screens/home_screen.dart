import 'package:flutter/material.dart';
import '../models/posts.dart';
import '../widgets/post_card.dart';
import 'package:social_media_app/widgets/app_drawer.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final List<AnimePost> animePosts = [
    AnimePost(
      title: "Naruto",
      studio: "Studio Pierrot",
      description: "Follow Naruto Uzumaki on his journey to become Hokage.",
      rating: 4.8,
      mediaUrl: "https://picsum.photos/500?random=1",
      type: AnimePostType.image,
    ),
    AnimePost(
      title: "Attack on Titan",
      studio: "Wit Studio",
      description: "Humanity fights against the terrifying Titans.",
      rating: 4.9,
      mediaUrl:
      "https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4",
      type: AnimePostType.video,
    ),
    AnimePost(
      title: "One Piece",
      studio: "Toei Animation",
      description: "Join Luffy and the Straw Hat Pirates on their adventure.",
      rating: 5.0,
      type: AnimePostType.text,
    ),
    AnimePost(
      title: "Demon Slayer",
      studio: "Ufotable",
      description: "Tanjiro fights demons to save his sister Nezuko.",
      rating: 4.7,
      mediaUrl: "https://picsum.photos/500?random=2",
      type: AnimePostType.image,
    ),
    AnimePost(
      title: "My Hero Academia",
      studio: "Bones",
      description: "Follow young heroes training to become pro heroes.",
      rating: 4.6,
      type: AnimePostType.text,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Otaku Verse"),
      ),

      // 👇 ADD THIS LINE
      drawer: const AppDrawer(),

      body: ListView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: animePosts.length,
        itemBuilder: (context, index) {
          return AnimePostCard(post: animePosts[index]);
        },
      ),
    );
  }
}