import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class HeroVideoBanner extends StatefulWidget {
  @override
  _HeroVideoBannerState createState() => _HeroVideoBannerState();
}

class _HeroVideoBannerState extends State<HeroVideoBanner> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();

    _controller = VideoPlayerController.networkUrl(
        Uri.parse(
          'https://www.shutterstock.com/shutterstock/videos/3650936709/preview/stock-footage-digital-city-smart-life-holographic-urban-development-technology-informatization-ver.webm',
        ),
      )
      ..initialize().then((_) {
        setState(() {});
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              _controller.value.isInitialized
                  ? AspectRatio(
                    aspectRatio: _controller.value.aspectRatio,
                    child: VideoPlayer(_controller),
                  )
                  : Container(height: 200, color: Colors.black12),

              Positioned(
                top: 80,
                right: 170,
                child: Center(
                  child: IconButton(
                    icon: Icon(
                      Icons.play_circle,
                      size: 64,
                      color: Colors.white,
                    ),
                    onPressed: () {
                      _controller.value.isPlaying
                          ? _controller.pause()
                          : _controller.play();
                    },
                  ),
                ),
              ),
            ],
          ),
          Text(
            'Dora and the Lost City of Gold',
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
          Text(
            '2019   PG-13   2h 7m',
            style: TextStyle(color: Colors.white70, fontSize: 14),
          ),
        ],
      ),
    );
  }
}
