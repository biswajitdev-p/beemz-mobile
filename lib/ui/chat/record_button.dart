// ignore_for_file: use_build_context_synchronously

part of 'chat_lib.dart';

class RecordButton extends StatefulWidget {
  const RecordButton({super.key, required this.controller});

  final AnimationController controller;

  @override
  State<RecordButton> createState() => _RecordButtonState();
}

class _RecordButtonState extends State<RecordButton> {
  // var audioFilePath;
  // var audioFileDuration;
  @override
  void initState() {
    super.initState();
    context.read<ChatProvider>().buttonScaleAnimation =
        Tween<double>(begin: 1, end: 2).animate(
      CurvedAnimation(
        parent: widget.controller,
        curve: const Interval(0.0, 0.6, curve: Curves.elasticInOut),
      ),
    );
    widget.controller.addListener(() {
        if(mounted) {
        setState(() {});
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    context.read<ChatProvider>().timerWidth =
        MediaQuery.of(context).size.width - 2 * Globals.defaultPadding - 4;

    context.read<ChatProvider>().timerAnimation =
        Tween<double>(begin: context.read<ChatProvider>().timerWidth, end: 0)
            .animate(
      CurvedAnimation(
        parent: widget.controller,
        curve: const Interval(0.2, 1, curve: Curves.easeIn),
      ),
    );
    context.read<ChatProvider>().lockerAnimation = Tween<double>(
            begin: context.read<ChatProvider>().lockerHeight +
                Globals.defaultPadding,
            end: 0)
        .animate(
      CurvedAnimation(
        parent: widget.controller,
        curve: const Interval(0.2, 1, curve: Curves.easeIn),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        lockSlider(),
        cancelSlider(),
        audioButton(),
        if (context.read<ChatProvider>().isLocked) timerLocked(),
        // if (context.read<ChatProvider>().isConfirmation) confirmationButtons(),
      ],
    );
  }

  @override
  void dispose() {
    // context.read<ChatProvider>().record.dispose();
    //context.read<ChatProvider>().timer?.cancel();
    //context.read<ChatProvider>().timer = null;
    //context.read<ChatProvider>().isRecording = false;
    super.dispose();
  }

  Widget lockSlider() {
    return context.read<ChatProvider>().isRecording == true
        ? Positioned(
            bottom: -context.read<ChatProvider>().lockerAnimation.value,
            child: Container(
              height: context.read<ChatProvider>().lockerHeight,
              width: 55,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(Globals.borderRadius),
                color: context.read<ChatProvider>().isRecording == false
                    ? Colors.transparent
                    : context.colorScheme.surface,
              ),
              padding: const EdgeInsets.symmetric(vertical: 15),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  context.read<ChatProvider>().isRecording == true
                      ? const Icon(Icons.lock)
                      : const SizedBox.shrink(),
                  const SizedBox(height: 8),
                  FlowShader(
                    duration: const Duration(seconds: 3),
                    direction: Axis.vertical,
                    child: const Column(
                      children: [
                        Icon(Icons.keyboard_arrow_up),
                        Icon(Icons.keyboard_arrow_up),
                        Icon(Icons.keyboard_arrow_up),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          )
        : const SizedBox.shrink();
  }

  Widget cancelSlider() {
    return context.read<ChatProvider>().isRecording == true
        ? Positioned(
            right: -context.read<ChatProvider>().timerAnimation.value,
            child: Container(
              height: 55,
              width: context.read<ChatProvider>().timerWidth,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(Globals.borderRadius),
                color: context.read<ChatProvider>().isRecording == false
                    ? Colors.transparent
                    : context.colorScheme.surface,
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    context.read<ChatProvider>().showLottie
                        ? const LottieAnimation()
                        : Text(context.watch<ChatProvider>().recordDuration),
                    const SizedBox(width: 55),
                    FlowShader(
                      duration: const Duration(seconds: 3),
                      direction: Axis.horizontal,
                      child: Row(
                        children: [
                          const Icon(Icons.keyboard_arrow_left),
                          Text(S.of(context).slideToCancel)
                        ],
                      ),
                    ),
                    const SizedBox(width: 55),
                  ],
                ),
              ),
            ),
          )
        : const SizedBox.shrink();
  }

  Widget timerLocked() {
    return Positioned(
      right: 0,
      child: Container(
        height: 55,
        width: context.watch<ChatProvider>().timerWidth,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(Globals.borderRadius),
          color: context.colorScheme.surface,
        ),
        child: Padding(
          padding: const EdgeInsets.only(left: 15, right: 25),
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () async {
              debugPrint("--------------------------------");
              var duration = context.read<ChatProvider>().recordDuration;
              widget.controller.reverse();

              context.read<ChatProvider>().timer?.cancel();
              context.read<ChatProvider>().timer = null;
              context.read<ChatProvider>().startTime = null;
              context.read<ChatProvider>().recordDuration = "00:00";
              context.read<ChatProvider>().isRecording = false;
              // var filePath = RecordAudio.routeName;
              var filePath = await context.read<ChatProvider>().record.stop();

              // debugPrint("filePath------------------------------ :: $filePath");
              //  debugPrint(
              //      "Stop------------------------------------------------------------- $filePath");
              AudioState.files.add(filePath!);
              Globals.audioListKey.currentState
                  ?.insertItem(AudioState.files.length - 1);
              // context
              //     .read<ChatProvider>()
              //     .onTapButtonRecord(filePath, duration);

              context.read<ChatProvider>().audioFilePath.value = filePath;
              context.read<ChatProvider>().audioFileDuration.value = duration;
              context.read<ChatProvider>().isConfirmation.value = true;
              // context.read<ChatProvider>().notifyListeners();
              // var duration = context.read<ChatProvider>().recordDuration;
              // context.read<ChatProvider>().record.dispose();
              // context.read<ChatProvider>().timer?.cancel();
              // context.read<ChatProvider>().timer = null;
              // context.read<ChatProvider>().startTime = null;
              // context.read<ChatProvider>().recordDuration = "00:00";

              // // var filePath = await AudioRecorder().stop();
              // var filePath = await context.read<ChatProvider>().record.stop();
              // debugPrint(filePath);
              // debugPrint(
              //     "r================================================================");
              // AudioState.files.add(filePath!);
              // Globals.audioListKey.currentState
              //     ?.insertItem(AudioState.files.length);

              // context
              //     .read<ChatProvider>()
              //     .onTapButtonRecord(filePath, duration);
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              mainAxisSize: MainAxisSize.max,
              children: [
                Text(context.watch<ChatProvider>().recordDuration),
                FlowShader(
                  duration: const Duration(seconds: 3),
                  flowColors: [
                    context.colorScheme.surface,
                    context.colorScheme.primary
                  ],
                  child: Text(S.of(context).tapLockToStop),
                ),
                const Center(
                  child: Icon(Icons.lock),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Widget confirmationButtons() {
  //   return Positioned(
  //     right: 0,
  //     child: Container(
  //       height: 60,
  //       width: context.watch<ChatProvider>().timerWidth,
  //       decoration: BoxDecoration(
  //         borderRadius: BorderRadius.circular(Globals.borderRadius),
  //         color: context.colorScheme.surface,
  //       ),
  //       child: Padding(
  //           padding: const EdgeInsets.only(left: 15, right: 25),
  //           child: Row(
  //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //             children: [
  //               GestureDetector(
  //                 onTap: () {
  //                   print('=========================>>>>> >>>> >> >');
  //                   context.read<ChatProvider>().onAudioCancel();
  //                 },
  //                 behavior: HitTestBehavior.opaque,
  //                 child: const CircleAvatar(
  //                   child: Icon(
  //                     Icons.cancel_outlined,
  //                   ),
  //                 ),
  //               ),
  //               CircleAvatar(
  //                 child: IconButton(
  //                   onPressed: () async {
  //                     // ignore: use_build_context_synchronously
  //                     context
  //                         .read<ChatProvider>()
  //                         .onTapButtonRecord(audioFilePath, audioFileDuration);
  //                   },
  //                   icon: const Icon(
  //                     Icons.send,
  //                   ),
  //                   color: Colors.white,
  //                 ),
  //               ),
  //             ],
  //           )),
  //     ),
  //   );
  // }

  Widget audioButton() {
    return GestureDetector(
      child: Transform.scale(
        scale: context.read<ChatProvider>().buttonScaleAnimation.value,
        child: Container(
          height: 55,
          width: 55,
          clipBehavior: Clip.hardEdge,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Theme.of(context).primaryColor,
          ),
          child: AppImage.asset(
            AppImages.chatAudio,
            color: context.colorScheme.surface,
            width: 30,
            height: 30,
          ),
        ),
      ),
      onLongPressDown: (_) {
        widget.controller.forward();
      },
      onLongPressEnd: (details) async {
        if (isCancelled(details.localPosition, context)) {
          context.read<ChatProvider>().timer?.cancel();
          context.read<ChatProvider>().timer = null;
          context.read<ChatProvider>().startTime = null;
          context.read<ChatProvider>().recordDuration = "00:00";
          setState(() {
            context.read<ChatProvider>().showLottie = true;
            context.read<ChatProvider>().isRecording = false;
          });

          Timer(const Duration(milliseconds: 1440), () async {
            widget.controller.reverse();
            //   debugPrint("Cancelled recording");
            var filePath = await context.read<ChatProvider>().record.stop();
            //    debugPrint("filePath :: $filePath");
            File(filePath ?? "").delete();

            //    debugPrint("Deleted $filePath");
            setState(() {
              context.read<ChatProvider>().showLottie = false;
            });

            //context.read<ChatProvider>().onTapButtonRecord(filePath ?? "");
          });
        } else if (checkIsLocked(details.localPosition)) {
          widget.controller.reverse();

          //  debugPrint("Locked recording");
          //  debugPrint(details.localPosition.dy.toString());
          setState(() {
            context.read<ChatProvider>().isLocked = true;
            context.read<ChatProvider>().isRecording = false;
          });
        } else {
          var duration = context.read<ChatProvider>().recordDuration;
          widget.controller.reverse();

          context.read<ChatProvider>().timer?.cancel();
          context.read<ChatProvider>().timer = null;
          context.read<ChatProvider>().startTime = null;
          context.read<ChatProvider>().recordDuration = "00:00";
          context.read<ChatProvider>().isRecording = false;
          // var filePath = RecordAudio.routeName;
          var filePath = await context.read<ChatProvider>().record.stop();
          // debugPrint("filePath------------------------------ :: $filePath");
          //  debugPrint(
          //      "Stop------------------------------------------------------------- $filePath");
          AudioState.files.add(filePath!);
          Globals.audioListKey.currentState
              ?.insertItem(AudioState.files.length - 1);
          // context.read<ChatProvider>().onTapButtonRecord(filePath, duration);

          print('===============================>> >> > > > $filePath');

          context.read<ChatProvider>().audioFilePath.value = filePath;
          context.read<ChatProvider>().audioFileDuration.value = duration;
          context.read<ChatProvider>().isConfirmation.value = true;
        }
      },
      onLongPressCancel: () {
        //  debugPrint("onLongPressCancel");
        widget.controller.reverse();
        context.read<ChatProvider>().isRecording = false;
      },
      onLongPress: () {
        context.read<ChatProvider>().onTapLongPress();
      },
    );
  }

  bool checkIsLocked(Offset offset) {
    return (offset.dy < -35);
  }

  bool isCancelled(Offset offset, BuildContext context) {
    return (offset.dx < -(MediaQuery.of(context).size.width * 0.2));
  }
}

class AudioState {
  AudioState._();

  static List<String> files = [];
}
