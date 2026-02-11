import 'dart:io';

import 'package:audio_video_progress_bar/audio_video_progress_bar.dart';
import 'package:just_audio/just_audio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:rxdart/rxdart.dart';
import 'package:flutter/material.dart';

const url = 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-2.mp3';

 class AudioPlayerManager {

  final player = AudioPlayer();
  Stream<DurationState>? durationState;

  void init(String filePath) {
    debugPrint('filePath111------------->>>> ${filePath}');
    durationState = Rx.combineLatest2<Duration, PlaybackEvent, DurationState>(
        player.positionStream,
        player.playbackEventStream,
            (position, playbackEvent) => DurationState(
          progress: position,
          buffered: playbackEvent.bufferedPosition,
          total: playbackEvent.duration,
        ));
    player.setUrl(filePath);
    // player.setFilePath(DeviceFileSource(filePath));

    player.processingStateStream.listen((state) {
      if (state == ProcessingState.loading) {
        debugPrint('Error occurred while processing audio');
        // Handle error or retry playback
      }
    });
  }


  void dispose() {
    player.dispose();
  }
}

class DurationState {
  const DurationState({
    required this.progress,
    required this.buffered,
    this.total,
  });
  final Duration progress;
  final Duration buffered;
  final Duration? total;
}