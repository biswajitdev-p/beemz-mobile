import 'dart:ui' as ui show Gradient;

import 'package:audio_waveforms/audio_waveforms.dart';
import 'package:beemz/generated/l10n.dart';
import 'package:beemz/ui/record_audio/record_audio_provider.dart';
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';
import 'package:provider/provider.dart';
import 'package:resources/resources.dart';

class RecordAudio extends StatefulWidget {
  const RecordAudio({Key? key}) : super(key: key);

  static const String routeName = "/record_audio";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => RecordAudioProvider(
        context,
      ),
      child: const RecordAudio(),
    );
  }

  @override
  State<RecordAudio> createState() => _RecordAudioState();
}

class _RecordAudioState extends State<RecordAudio> {
  @override
  void initState() {
    /*WidgetsBinding.instance.addPostFrameCallback((val){
      context.read<RecordAudioProvider>().initAudioRecorder();
    });*/
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: InkWell(
            onTap: () {
              Navigator.of(context).pop();
            },
            child: const AppImage.asset(AppImages.backArrow)),
      ),
      body: Consumer<RecordAudioProvider>(builder: (context, value, child) {
       /* String hour = value.formatNumber(value.recordDuration ~/ 3600);
        String minutes = value.formatNumber(value.recordDuration ~/ 60);
        String seconds = value.formatNumber(value.recordDuration.floor() % 60);*/
        return Container(
          padding: EdgeInsets.fromLTRB(16, 30, 16, (16 + context.mediaQueryPadding.bottom)),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              const Gap(70),
              if (value.isRecording || value.isPaused && !value.isRecording || !value.isPaused) ...[
                Text(
                  value.formatNumber(),
                  style: context.textTheme.headlineLarge
                      ?.copyWith(fontSize: 40, color: context.colorScheme.onSecondary),
                )
              ],
              const Gap(15),
              Text(
                S.of(context).titleHighQuality,
              ),
              const Gap(15),
              /*  if (value.amplitude != null) ...[
                    const SizedBox(height: 40),
                    Text('Current: ${value.amplitude?.current ?? 0.0}'),
                    Text('Max: ${value.amplitude?.max ?? 0.0}'),
                  ],*/
              AudioWaveforms(
                enableGesture: true,
                size: Size(MediaQuery.of(context).size.width, 100.0),
                margin: const EdgeInsets.all(20.0),
                waveStyle: WaveStyle(
                  waveColor: Colors.black,
                  middleLineColor: Colors.black,
                  durationLinesColor: Colors.black,
                  durationLinesHeight: 8.0,
                  extendWaveform: true,
                  showMiddleLine: false,
                  labelSpacing: 8.0,
                  durationStyle: const TextStyle(
                    color: Colors.black,
                    fontSize: 18.0,
                  ),
                  gradient: ui.Gradient.linear(
                    const Offset(70, 50), Offset(MediaQuery.of(context).size.width / 2, 0),
                    [AppColor.primary, AppColor.black],
                    // [Colors.red, Colors.green],
                  ),
                ), recorderController: value.waveController,
              ),
              const Spacer(),
              !context.watch<RecordAudioProvider>().isRecording
                  ? GestureDetector(
                      onTap: () {
                        context.read<RecordAudioProvider>().onPlayTap();
                      },
                      child: const AppImage.asset(
                        AppImages.playAudio,
                        height: 60,
                        width: 60,
                      ),
                    )
                  : (!context.watch<RecordAudioProvider>().isPaused
                      ? GestureDetector(
                          onTap: () {
                            context.read<RecordAudioProvider>().onStopTap();
                          },
                          child: const AppImage.asset(
                            AppImages.playStop,
                            height: 60,
                            width: 60,
                          ),
                        )
                      : GestureDetector(
                          onTap: () {
                            context.read<RecordAudioProvider>().onDoneTap();
                          },
                          child: const AppImage.asset(
                            AppImages.playSend,
                            height: 60,
                            width: 60,
                          ),
                        )),
            ],
          ),
        );
      }),
    );
  }
}
