enum AnimePostType { text, image, video }

class AnimePost {
  final String title;
  final String studio;
  final String description;
  final double rating;
  final String? mediaUrl;
  final AnimePostType type;

  AnimePost({
    required this.title,
    required this.studio,
    required this.description,
    required this.rating,
    this.mediaUrl,
    required this.type,
  });
}