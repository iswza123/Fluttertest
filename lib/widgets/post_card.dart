// lib/widgets/post_card.dart

import 'package:flutter/material.dart';
import '../screens/video_player_screen.dart'; // Import the player screen

class PostCard extends StatelessWidget {
  final Map<String, dynamic> post;

  const PostCard({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    final String title = post['title'] ?? 'No Title';
    final String description = post['body'] ?? 'No description available.';
    const String authorName = 'Noviindus Educator';
    const String authorImage = 'https://picsum.photos/50';
    final int postId = post['id'] ?? 1;

    // IMPORTANT: Use the actual video URL from your API here (e.g., post['video_url'])
    // Using a placeholder URL that will always load for testing:
    const String videoToPlay = 'https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4';


    // GestureDetector makes the entire card clickable
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => VideoPlayerScreen(videoUrl: videoToPlay),
          ),
        );
      },
      child: Container(
        height: 400,
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          image: DecorationImage(
            image: NetworkImage('https://picsum.photos/400/600?random=$postId'),
            fit: BoxFit.cover,
          ),
        ),
        child: Stack(
          children: [
            // Dark Gradient Overlay
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withOpacity(0.7),
                  ],
                ),
              ),
            ),

            // Play Button Icon (Visual Cue)
            Center(
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white.withOpacity(0.5)),
                ),
                child: const Icon(Icons.play_arrow, color: Colors.white, size: 32),
              ),
            ),

            // User Info & Title
            Positioned(
              bottom: 16,
              left: 16,
              right: 16,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 12,
                        backgroundImage: NetworkImage(authorImage),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        authorName,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.white, fontSize: 13),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: Colors.grey.shade400, fontSize: 11),
                  ),
                ],
              ),
            ),

            // Red Plus Button
            const Positioned(
              bottom: 16,
              right: 16,
              child: CircleAvatar(
                backgroundColor: Colors.red,
                radius: 14,
                child: Icon(Icons.add, color: Colors.white, size: 18),
              ),
            )
          ],
        ),
      ),
    );
  }
}