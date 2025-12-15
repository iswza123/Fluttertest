// lib/screens/video_player_screen.dart

import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class VideoPlayerScreen extends StatefulWidget {
  final String videoUrl;

  const VideoPlayerScreen({super.key, required this.videoUrl});

  @override
  State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
  late VideoPlayerController _controller;
  bool _isPlaying = true;

  @override
  void initState() {
    super.initState();
    // Initialize the video controller with the network URL
    _controller = VideoPlayerController.networkUrl(
      Uri.parse(widget.videoUrl),
    )
      ..initialize().then((_) {
        // Once initialized, update UI and start playing
        setState(() {});
        _controller.play();
      })
      ..addListener(() {
        // Listener to handle the video ending
        if (_controller.value.position == _controller.value.duration) {
          setState(() {
            _isPlaying = false;
          });
        }
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _togglePlayPause() {
    setState(() {
      _isPlaying = !_isPlaying;
      _isPlaying ? _controller.play() : _controller.pause();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: _controller.value.isInitialized
            ? GestureDetector(
          onTap: _togglePlayPause,
          child: AspectRatio(
            aspectRatio: _controller.value.aspectRatio,
            child: Stack(
              alignment: Alignment.bottomCenter,
              children: <Widget>[
                VideoPlayer(_controller),
                // Custom controls overlay (Play/Pause icon)
                if (!_isPlaying || !_controller.value.isPlaying)
                  Center(
                    child: Icon(
                      _isPlaying ? Icons.pause : Icons.play_arrow,
                      color: Colors.white70,
                      size: 80.0,
                    ),
                  ),
                // Video Progress Bar
                VideoProgressIndicator(_controller, allowScrubbing: true, colors: const VideoProgressColors(
                  playedColor: Colors.red,
                  bufferedColor: Colors.white30,
                )),
              ],
            ),
          ),
        )
            : const Center(child: CircularProgressIndicator(color: Colors.red)),
      ),
    );
  }
}