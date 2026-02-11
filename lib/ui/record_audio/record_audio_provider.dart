import 'dart:async';
import 'dart:core';

import 'package:audio_waveforms/audio_waveforms.dart';
import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:record/record.dart';

class RecordAudioProvider extends BaseProvider {
  bool isRecording = false;
  bool isPaused = false;
  List<double> waveList = [];
  int recordDuration = 0;
  Timer? timer;
  Timer? ampTimer;
  Amplitude? amplitude;
  AudioRecorder? audioRecorder;
  String? path;
  //WaveController? waveController;
  RecorderController waveController = RecorderController();

  RecordAudioProvider(super.context){
    Timer.run(() {
      initAudioRecorder();
    });
  }

  void initAudioRecorder() {
    audioRecorder = AudioRecorder();

    /*waveController = WaveController()
      ..encoder = Encoder.aac
      ..sampleRate = 16000;*/
  }

  Future<void> onPlayTap() async {
    if (audioRecorder != null && await audioRecorder!.hasPermission()) {
    //  print("ffsdagsd");
     // audioRecorder!.start( const RecordConfig(), path: 'aFullPath/myFile.m4a');
      waveController.record();
      bool isValue = await audioRecorder!.isRecording();
      isRecording = isValue;

  //    print("isRecording =>$isRecording");
      recordDuration = 0;
      startTimer();
      notifyListeners();
    }
  }

  String formatNumber() {
    int hour = recordDuration ~/ 3600;
    int minutes = recordDuration ~/ 60;
    int seconds = recordDuration.floor() % 60;
    return '${hour < 10 ? '0$hour' : hour}:${minutes < 10 ? '0$minutes' : minutes}:${seconds < 10 ? '0$seconds' : seconds}';
  }

  Future<void> onStopTap() async {
    timer?.cancel();
    ampTimer?.cancel();
    waveController.pause();

    isRecording = true;
    isPaused = true;
    path = await audioRecorder?.stop();
    recordDuration = timer!.tick;

    notifyListeners();
  }

  Future<void> onDoneTap() async {
    isRecording = false;
    isPaused = false;
    path = await audioRecorder?.stop().then((value) {
      recordDuration = timer!.tick;

     // print("Path =>$path");
      timer?.cancel();
      ampTimer?.cancel();
      audioRecorder?.dispose();
      Navigator.of(context).pop(value);
    });
  }

  Future<void> pause() async {
    timer?.cancel();
    ampTimer?.cancel();
    await audioRecorder?.pause();
    isPaused = true;
    notifyListeners();
  }

  Future<void> resume() async {
    startTimer();
    await audioRecorder?.resume();
    isPaused = false;
    notifyListeners();
  }

  startTimer() {
    timer?.cancel();
    ampTimer?.cancel();
    var timerData = Timer.periodic(const Duration(seconds: 1), (Timer t) {
     // print('staterecordDuration :: >> ${recordDuration}');
      recordDuration = t.tick;
      notifyListeners();
    });

    final ampTimerData = Timer.periodic(const Duration(milliseconds: 200), (Timer t) async {
      amplitude = await audioRecorder?.getAmplitude();
    });

    ampTimer = ampTimerData;
    timer = timerData;

    notifyListeners();
  }

  @override
  void dispose() {
    super.dispose();
    timer?.cancel();
    ampTimer?.cancel();
    audioRecorder?.dispose();
  }
}
