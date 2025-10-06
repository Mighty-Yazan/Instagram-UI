import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class VideoTestScreen extends StatefulWidget {
  const VideoTestScreen({Key? key}) : super(key: key);

  @override
  State<VideoTestScreen> createState() => _VideoTestScreenState();
}

class _VideoTestScreenState extends State<VideoTestScreen> {
  late VideoPlayerController _controller;
  bool _isInitialized = false;
  String _status = 'Starting...';

  @override
  void initState() {
    super.initState();
    _initializeVideo();
  }

  Future<void> _initializeVideo() async {
    try {
      setState(() => _status = 'Creating controller...');

      _controller = VideoPlayerController.network(
        'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4',
      );

      setState(() => _status = 'Initializing video...');

      await _controller.initialize();

      setState(() => _status = 'Video initialized! Playing...');

      // Add listener to track position
      _controller.addListener(() {
        setState(() {});
      });

      await _controller.play();
      _controller.setLooping(true);

      // Skip to 10 seconds in to avoid black intro
      await _controller.seekTo(Duration(seconds: 10));

      setState(() {
        _isInitialized = true;
        _status = 'Video playing!';
      });

    } catch (e) {
      setState(() => _status = 'Error: $e');
      print('❌ VIDEO ERROR: $e');
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Video display
          if (_isInitialized)
            Expanded(
              child: Stack(
                children: [
                  AspectRatio(
                    aspectRatio: _controller.value.aspectRatio,
                    child: VideoPlayer(_controller),
                  ),

                  // Position indicator
                  Positioned(
                    top: 10,
                    left: 10,
                    child: Container(
                      padding: EdgeInsets.all(8),
                      color: Colors.black54,
                      child: Text(
                        'Position: ${_controller.value.position.inSeconds}s / ${_controller.value.duration.inSeconds}s',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            )
          else
            Expanded(
              child: Container(
                color: Colors.red,
                child: Center(
                  child: CircularProgressIndicator(color: Colors.white),
                ),
              ),
            ),

          // Debug info
          Container(
            color: Colors.blue[900],
            padding: EdgeInsets.all(20),
            width: double.infinity,
            child: Column(
              children: [
                Text(
                  'DEBUG INFO',
                  style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 10),
                Text(
                  _status,
                  style: TextStyle(color: Colors.white, fontSize: 16),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 10),
                if (_isInitialized)
                  Column(
                    children: [
                      Text(
                        'Size: ${_controller.value.size}',
                        style: TextStyle(color: Colors.white),
                      ),
                      Text(
                        'Duration: ${_controller.value.duration}',
                        style: TextStyle(color: Colors.white),
                      ),
                      Text(
                        'Playing: ${_controller.value.isPlaying}',
                        style: TextStyle(color: Colors.white),
                      ),
                      Text(
                        'Position: ${_controller.value.position}',
                        style: TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: _isInitialized
          ? Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            heroTag: 'seek_forward',
            onPressed: () {
              _controller.seekTo(_controller.value.position + Duration(seconds: 10));
            },
            child: Icon(Icons.forward_10),
          ),
          SizedBox(height: 10),
          FloatingActionButton(
            heroTag: 'play_pause',
            onPressed: () {
              setState(() {
                _controller.value.isPlaying
                    ? _controller.pause()
                    : _controller.play();
              });
            },
            child: Icon(
              _controller.value.isPlaying ? Icons.pause : Icons.play_arrow,
            ),
          ),
        ],
      )
          : null,
    );
  }
}