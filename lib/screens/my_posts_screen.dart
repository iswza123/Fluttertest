// lib/screens/my_posts_screen.dart

// lib/screens/my_posts_screen.dart

import 'package:flutter/material.dart';
import '../widgets/post_card.dart';

class MyPostsScreen extends StatelessWidget {
  const MyPostsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const String userName = "Fathima wafa";
    const String profileImageUrl = "https://picsum.photos/200/200?random=1";
    const int followerCount = 12500;
    const int postCount = 3;

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Profile Header Section
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Avatar and Notifications
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CircleAvatar(
                      radius: 35,
                      backgroundImage: NetworkImage(profileImageUrl),
                    ),
                    IconButton(
                      icon: const Icon(Icons.notifications_none, color: Colors.white),
                      onPressed: () {},
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // Name and Description
                const Text(
                  userName,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Software Engineer | Flutter Developer | Creator.',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey.shade400,
                  ),
                ),
                const SizedBox(height: 20),

                // Stats Row (Followers and Posts)
                Row(
                  children: [
                    _buildStatColumn("Posts", postCount),
                    const SizedBox(width: 30),
                    _buildStatColumn("Followers", followerCount),
                  ],
                ),
              ],
            ),
          ),

          // 2. Separator/Title for Posts
          Padding(
            padding: const EdgeInsets.only(left: 24.0, bottom: 8.0),
            child: Text(
              'My Feed (${postCount})',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white70,
              ),
            ),
          ),

          // 3. Posts List (Using dummy data for demonstration)
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: postCount,
              itemBuilder: (_, i) => PostCard(
                post: {'id': 100 + i, 'title': 'My Post $i', 'body': 'This is a personal creation.'},
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatColumn(String label, int value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value > 999 ? '${(value / 1000).toStringAsFixed(1)}K' : value.toString(),
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey.shade500,
          ),
        ),
      ],
    );
  }
}