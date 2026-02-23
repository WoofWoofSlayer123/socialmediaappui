import 'dart:io';
import 'package:flutter/material.dart';
import '../models/posts.dart';
import 'package:video_player/video_player.dart';
import 'package:chewie/chewie.dart';

class AnimePostCard extends StatefulWidget {
  final AnimePost post;

  const AnimePostCard({required this.post});

  @override
  _AnimePostCardState createState() => _AnimePostCardState();
}

class _AnimePostCardState extends State<AnimePostCard> {
  VideoPlayerController? _videoController;
  ChewieController? _chewieController;

  @override
  void initState() {
    super.initState();
    if (widget.post.type == AnimePostType.video && widget.post.mediaUrl != null) {
      _videoController = VideoPlayerController.network(widget.post.mediaUrl!);
      _chewieController = ChewieController(
        videoPlayerController: _videoController!,
        autoPlay: false,
        looping: false,
      );
    }
  }

  @override
  void dispose() {
    _chewieController?.dispose();
    _videoController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.grey[900],
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.post.title,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold)),
            Text(widget.post.studio,
                style: const TextStyle(color: Colors.white70)),
            const SizedBox(height: 5),
            Text(widget.post.description,
                style: const TextStyle(color: Colors.white)),
            const SizedBox(height: 5),
            Text("Rating: ${widget.post.rating}/5",
                style: const TextStyle(color: Colors.amber)),
            if (widget.post.mediaUrl != null &&
                widget.post.type == AnimePostType.image)
              Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Image.network(widget.post.mediaUrl!),
              ),
            if (widget.post.mediaUrl != null &&
                widget.post.type == AnimePostType.video &&
                _chewieController != null)
              Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: SizedBox(
                  height: 200,
                  child: Chewie(controller: _chewieController!),
                ),
              ),
          ],
        ),
      ),
    );
  }
}