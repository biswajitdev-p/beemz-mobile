import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

class AssetAudioPlayerWidget extends StatefulWidget {
  final String audioFilePath;
  final void Function()? onAudioCancelTap;

  const AssetAudioPlayerWidget({
    super.key,
    required this.audioFilePath,
    this.onAudioCancelTap,
  });

  @override
  _AssetAudioPlayerWidgetState createState() => _AssetAudioPlayerWidgetState();
}

class _AssetAudioPlayerWidgetState extends State<AssetAudioPlayerWidget> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  PlayerState _playerState = PlayerState.stopped;
  Duration _duration = Duration.zero;
  Duration _position = Duration.zero;
  bool _isDragging = false;

  @override
  void initState() {
    super.initState();
    _initializeAudioPlayer();
  }

  Future<void> _initializeAudioPlayer() async {
    // Load the audio source and get the duration
    await _audioPlayer.setSource(DeviceFileSource(widget.audioFilePath));

    // Wait for the duration to be available
    final duration = await _audioPlayer.getDuration();
    if (duration != null && mounted) {
      setState(() {
        _duration = duration;
      });
    }

    // Listen for state changes
    _audioPlayer.onPlayerStateChanged.listen((PlayerState state) {
      if (mounted) {
        setState(() {
          _playerState = state;
        });
      }
    });

    // Listen for position changes
    _audioPlayer.onPositionChanged.listen((Duration position) {
      if (!_isDragging && mounted) {
        setState(() {
          _position = position;
        });
      }
    });
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  void _seekToPosition(double value) {
    final newPosition = Duration(milliseconds: value.toInt());
    _audioPlayer.seek(newPosition);
  }

  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes;
    final seconds = duration.inSeconds % 60;
    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                color: const Color(0xffD9D9D9),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () {
                      if (_playerState == PlayerState.playing) {
                        _audioPlayer.pause();
                      } else {
                        _audioPlayer.play(UrlSource(widget.audioFilePath));
                      }
                    },
                    child: Container(
                      height: 30,
                      width: 30,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        _playerState == PlayerState.playing
                            ? Icons.pause
                            : Icons.play_arrow,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Slider(
                      value: _position.inMilliseconds.toDouble(),
                      min: 0.0,
                      max: _duration.inMilliseconds.toDouble(),
                      onChangeStart: (_) {
                        setState(() {
                          _isDragging = true;
                        });
                      },
                      onChangeEnd: (value) {
                        _seekToPosition(value);
                        setState(() {
                          _isDragging = false;
                        });
                      },
                      onChanged: (value) {
                        setState(() {
                          _position = Duration(milliseconds: value.toInt());
                        });
                      },
                    ),
                  ),
                  Text(
                    _formatDuration(_duration),
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(
            width: 10,
          ),
          GestureDetector(
            onTap: widget.onAudioCancelTap,
            behavior: HitTestBehavior.opaque,
            child: const Icon(
              Icons.cancel,
              color: Colors.red,
            ),
          ),
        ],
      ),
    );
  }
}
