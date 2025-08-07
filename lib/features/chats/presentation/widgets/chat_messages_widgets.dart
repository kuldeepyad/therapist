import 'dart:math';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:therapist/core/constants/media_constants.dart';
import 'package:therapist/core/constants/texts_constants.dart';
import 'package:therapist/core/extentions/context_extensions.dart';
import 'package:therapist/core/extentions/text_style_extentions.dart';
import 'package:therapist/core/shapes/chat_bubble_clipper.dart';
import 'package:therapist/core/styles/app_colors.dart';
import 'package:therapist/core/styles/app_text_styles.dart';
import 'package:therapist/features/chats/domain/entities/messages_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:just_audio/just_audio.dart';

class SentTextWidget extends StatelessWidget {
  const SentTextWidget({
    super.key,
    required this.message,
  });

  final MessagesEntity message;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional.bottomEnd,
      child: Padding(
        padding: EdgeInsets.fromLTRB(0, 0, 10.w, 6.h),
        child: ClipPath(
          clipper: ChatBubbleSentClipper(),
          child: Container(
            constraints: BoxConstraints(maxWidth: context.width * 0.8),
            color: AppColors.primary2Colour,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Padding(
                  padding: EdgeInsets.fromLTRB(10.w, 10.h, 25.w, 0),
                  child: Text(
                    message.message,
                    textAlign: TextAlign.start,
                    style: AppTextStyles.nunito14w600.black8,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(5.w, 0, 15.w, 5.h),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text("9:13 Pm", style: AppTextStyles.nunito8w800.white9),
                      SizedBox(width: 5.w),
                      Icon(Icons.done_all,
                          color: message.status == "read"
                              ? AppColors.infoColour
                              : AppColors.blackLightActiveColour,
                          size: 15.r),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ReceivedTextWidget extends StatelessWidget {
  const ReceivedTextWidget({
    super.key,
    required this.message,
  });

  final MessagesEntity message;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional.bottomStart,
      child: Padding(
        padding: EdgeInsets.fromLTRB(10.w, 0, 0, 6.h),
        child: ClipPath(
          clipper: ChatBubbleReceivedClipper(),
          child: Container(
            constraints: BoxConstraints(maxWidth: context.width * 0.8),
            color: AppColors.primary3Colour,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Padding(
                  padding: EdgeInsets.fromLTRB(20.w, 10.h, 10.w, 0),
                  child: Text(
                    message.message,
                    textAlign: TextAlign.start,
                    style: AppTextStyles.nunito14w600.black8,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(15.w, 0, 5.w, 5.h),
                  child:
                      Text("9:13 Pm", style: AppTextStyles.nunito8w800.white10),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class SentImageWidget extends StatelessWidget {
  const SentImageWidget({
    super.key,
    required this.message,
  });

  final MessagesEntity message;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(0, 0, 10.w, 6.h),
      child: Align(
        alignment: AlignmentDirectional.bottomEnd,
        child: ClipPath(
          clipper: ChatBubbleSentClipper(),
          child: Container(
            constraints: BoxConstraints(maxWidth: context.width * 0.8),
            color: AppColors.primary2Colour,
            child: Stack(
              children: [
                Padding(
                  padding: EdgeInsets.fromLTRB(3.w, 3.h, 13.w, 3.h),
                  child: ClipRRect(
                      borderRadius: BorderRadius.circular(6.r),
                      child: CachedNetworkImage(
                        imageUrl: message.url,
                        fit: BoxFit.cover,
                        progressIndicatorBuilder:
                            (context, url, downloadProgress) => Padding(
                          padding: EdgeInsets.fromLTRB(10.w, 10.h, 25.w, 0),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              CircularProgressIndicator(),
                              SizedBox(width: 8.0),
                              Text(
                                AppTexts.loadingImage,
                                style: AppTextStyles.nunito14w400.black8,
                              ),
                            ],
                          ),
                        ),
                        errorWidget: (context, url, error) => Image.asset(
                          AppMedia.launcherIconImage,
                          fit: BoxFit.cover,
                        ),
                      )),
                ),
                Positioned(
                  bottom: 10.h,
                  right: 20.w,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text("9:13 Pm", style: AppTextStyles.nunito8w800.white9),
                      SizedBox(width: 5.w),
                      Icon(Icons.done_all,
                          color: message.status == "read"
                              ? AppColors.infoColour
                              : AppColors.blackLightActiveColour,
                          size: 15.r),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ReceivedImageWidget extends StatelessWidget {
  const ReceivedImageWidget({
    super.key,
    required this.message,
  });

  final MessagesEntity message;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(10.w, 0, 0, 6.h),
      child: Align(
        alignment: AlignmentDirectional.bottomStart,
        child: ClipPath(
          clipper: ChatBubbleReceivedClipper(),
          child: Container(
            constraints: BoxConstraints(maxWidth: context.width * 0.8),
            color: AppColors.primary2Colour,
            child: Stack(
              children: [
                Padding(
                  padding: EdgeInsets.fromLTRB(13.w, 3.h, 3.w, 3.h),
                  child: ClipRRect(
                      borderRadius: BorderRadius.circular(6.r),
                      child: CachedNetworkImage(
                        imageUrl: message.url,
                        fit: BoxFit.cover,
                        progressIndicatorBuilder:
                            (context, url, downloadProgress) => Padding(
                          padding: EdgeInsets.fromLTRB(15.w, 10.h, 10.w, 0),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              CircularProgressIndicator(),
                              SizedBox(width: 8.0),
                              Text(
                                AppTexts.loadingImage,
                                style: AppTextStyles.nunito14w400.black8,
                              ),
                            ],
                          ),
                        ),
                        errorWidget: (context, url, error) => Image.asset(
                          "assets/images/therapist_placeholder.jpeg",
                          fit: BoxFit.cover,
                        ),
                      )),
                ),
                Positioned(
                  bottom: 10.h,
                  right: 10.w,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text("9:13 Pm", style: AppTextStyles.nunito8w800.white9),
                      SizedBox(width: 5.w),
                      Icon(Icons.done_all,
                          color: message.status == "read"
                              ? AppColors.infoColour
                              : AppColors.blackLightActiveColour,
                          size: 15.r),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class SentAudioWidget extends StatefulWidget {
  const SentAudioWidget({
    super.key,
    required this.message,
  });

  final MessagesEntity message;

  @override
  State<SentAudioWidget> createState() => _SentAudioWidgetState();
}

class _SentAudioWidgetState extends State<SentAudioWidget> {
  late AudioPlayer _audioPlayer;
  bool _isPlaying = false;
  late Stream<Duration> _positionStream;
  Duration _duration = Duration.zero;
  Duration _position = Duration.zero;

  // Waveform data (replace with your actual data)
  List<double> _waveformData = [];
  bool _isLoadingWaveform = false;

  @override
  void initState() {
    super.initState();

    _audioPlayer = AudioPlayer();
    _positionStream = _audioPlayer.positionStream;
    _loadWaveformData();
    _audioPlayer.playerStateStream.listen((state) {
      setState(() {
        _isPlaying = state.playing;
        if (state.processingState == ProcessingState.completed) {
          _isPlaying = false;
          _position = Duration.zero;
          _duration = Duration.zero;
        }
      });
    });

    _audioPlayer.durationStream.listen((duration) {
      setState(() {
        _duration = duration ?? Duration.zero;
      });
    });

    _positionStream.listen((position) {
      setState(() {
        _position = position;
      });
    });
  }

  Future<void> _loadWaveformData() async {
    setState(() {
      _isLoadingWaveform = true;
    });

    await Future.delayed(const Duration(milliseconds: 500));

    final int numberOfBars = 30;
    final random = Random();

    _waveformData = List.generate(numberOfBars, (index) {
      return 0.1 + random.nextDouble() * 0.9;
    });

    setState(() {
      _isLoadingWaveform = false;
    });
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  String _formatDuration(Duration duration) {
    String minutes = (duration.inMinutes % 60).toString().padLeft(2, '0');
    String seconds = (duration.inSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional.bottomEnd,
      child: Padding(
        padding: EdgeInsets.fromLTRB(0, 0, 10.w, 6.h),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            IconButton(
              icon: Icon(Icons.stop,color: AppColors.primary6Colour,),
              onPressed: () {
                _audioPlayer.stop();
                setState(() {
                  _isPlaying = false;
                  _position = Duration.zero;
                });
              },
            ),
            ClipPath(
              clipper: ChatBubbleSentClipper(),
              child: Container(
                constraints: BoxConstraints(maxWidth: context.width * 0.7),
                color: AppColors.primary2Colour,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Padding(
                      padding: EdgeInsets.fromLTRB(5.w, 10.h, 25.w, 0),
                      child: Row(
                        children: [
                          IconButton(
                            icon: Icon(
                                _isPlaying ? Icons.pause : Icons.play_arrow,color: AppColors.primary6Colour,),
                            onPressed: () {
                              if (_isPlaying) {
                                _audioPlayer.stop();
                              } else {
                                _audioPlayer
                                    .setUrl(widget.message.url)
                                    .then((_) {
                                  _audioPlayer.play();
                                });
                              }
                            },
                          ),

                          // Expanded(
                          //   child: LinearProgressIndicator(
                          //     value: _duration.inMilliseconds > 0
                          //         ? _position.inMilliseconds /
                          //         _duration.inMilliseconds
                          //         : 0.0,
                          //     backgroundColor: Colors.grey[300],
                          //     valueColor:
                          //     const AlwaysStoppedAnimation<Color>(AppColors.secondary5Colour),
                          //   ),
                          // ),

                          Expanded(
                            child: _isLoadingWaveform
                                ? const Center(
                                    child: CircularProgressIndicator())
                                : WaveformVisualizer(
                                    waveformData: _waveformData,
                                    position: _position,
                                    duration: _duration,
                                  ),
                          ),

                          SizedBox(width: 15.w),
                          Text(
                            _formatDuration(_position),
                            style: AppTextStyles.nunito8w400.black8,
                          ),
                          SizedBox(width: 25.w),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.fromLTRB(5.w, 0, 15.w, 5.h),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text("9:13 Pm",
                              style: AppTextStyles.nunito8w800.white9),
                          SizedBox(width: 5.w),
                          Icon(Icons.done_all,
                              color: widget.message.status == "read"
                                  ? AppColors.infoColour
                                  : AppColors.blackLightActiveColour,
                              size: 15.r),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ReceivedAudioWidget extends StatefulWidget {
  const ReceivedAudioWidget({
    super.key,
    required this.message,
  });

  final MessagesEntity message;

  @override
  State<ReceivedAudioWidget> createState() => _ReceivedAudioWidgetState();
}

class _ReceivedAudioWidgetState extends State<ReceivedAudioWidget> {
  late AudioPlayer _audioPlayer;
  bool _isPlaying = false;
  late Stream<Duration> _positionStream;
  Duration _duration = Duration.zero;
  Duration _position = Duration.zero;

  // Waveform data (replace with your actual data)
  List<double> _waveformData = [];
  bool _isLoadingWaveform = false;
  @override
  void initState() {
    super.initState();
    _audioPlayer = AudioPlayer();
    _positionStream = _audioPlayer.positionStream;
    _loadWaveformData();

    _audioPlayer.playerStateStream.listen((state) {
      setState(() {
        _isPlaying = state.playing;
        if (state.processingState == ProcessingState.completed) {
          _isPlaying = false;
          _position = Duration.zero;
          _duration = Duration.zero;
        }
      });
    });

    _audioPlayer.durationStream.listen((duration) {
      setState(() {
        _duration = duration ?? Duration.zero;
      });
    });

    _positionStream.listen((position) {
      setState(() {
        _position = position;
      });
    });
  }

  Future<void> _loadWaveformData() async {
    setState(() {
      _isLoadingWaveform = true;
    });

    await Future.delayed(const Duration(milliseconds: 500));

    final int numberOfBars = 30;
    final random = Random();

    _waveformData = List.generate(numberOfBars, (index) {
      return 0.1 + random.nextDouble() * 0.9;
    });

    setState(() {
      _isLoadingWaveform = false;
    });
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  String _formatDuration(Duration duration) {
    String minutes = (duration.inMinutes % 60).toString().padLeft(2, '0');
    String seconds = (duration.inSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional.bottomStart,
      child: Padding(
        padding: EdgeInsets.fromLTRB(10.w, 0, 0, 6.h),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            ClipPath(
              clipper: ChatBubbleReceivedClipper(),
              child: Container(
                constraints: BoxConstraints(maxWidth: context.width * 0.7),
                color: AppColors.primary2Colour,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Padding(
                      padding: EdgeInsets.fromLTRB(20.w, 10.h, 10.w, 0),
                      child: Row(
                        children: [
                          IconButton(
                            icon: Icon(
                                _isPlaying ? Icons.pause : Icons.play_arrow,color: AppColors.primary6Colour,),
                            onPressed: () {
                              if (_isPlaying) {
                                _audioPlayer.stop();
                              } else {
                                _audioPlayer
                                    .setUrl(widget.message.url)
                                    .then((_) {
                                  _audioPlayer.play();
                                });
                              }
                            },
                          ),
                          // Expanded(
                          //   child: LinearProgressIndicator(
                          //     value: _duration.inMilliseconds > 0
                          //         ? _position.inMilliseconds /
                          //             _duration.inMilliseconds
                          //         : 0.0,
                          //     backgroundColor: Colors.grey[300],
                          //     valueColor: const AlwaysStoppedAnimation<Color>(
                          //         AppColors.secondary5Colour),
                          //   ),
                          // ),

                          Expanded(
                            child: _isLoadingWaveform
                                ? const Center(
                                child: CircularProgressIndicator())
                                : WaveformVisualizer(
                              waveformData: _waveformData,
                              position: _position,
                              duration: _duration,
                            ),
                          ),

                          SizedBox(width: 10.w),
                          Text(
                            _formatDuration(_position),
                            style: AppTextStyles.nunito8w400.black8,
                          ),
                          SizedBox(width: 25.w),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.fromLTRB(15.w, 0, 5.w, 5.h),
                      child: Text("9:13 Pm",
                          style: AppTextStyles.nunito8w800.white10),
                    )
                  ],
                ),
              ),
            ),
            IconButton(
              icon: Icon(Icons.stop,color: AppColors.primary6Colour,),
              onPressed: () {
                _audioPlayer.stop();
                setState(() {
                  _isPlaying = false;
                  _position = Duration.zero;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}

class FullScreenImage extends StatelessWidget {
  const FullScreenImage(
      {super.key, required this.imageUrl, required this.time});

  final String imageUrl;
  final String time;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.blackDarkerColour,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        titleSpacing: 0,
        leadingWidth: 16.w,
        backgroundColor: AppColors.blackDarkerColour,
        title: IconButton(
            onPressed: () {
              context.pop();
            },
            icon: const Icon(Icons.arrow_back_ios, color: Colors.white)),
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 16.h),
          child: CachedNetworkImage(
            imageUrl: imageUrl,
            fit: BoxFit.cover,
            progressIndicatorBuilder: (context, url, downloadProgress) =>
                const Center(child: CircularProgressIndicator()),
          ),
        ),
      ),
    );
  }
}

class WaveformVisualizer extends StatelessWidget {
  const WaveformVisualizer({
    super.key,
    required this.waveformData,
    required this.position,
    required this.duration,
  });

  final List<double> waveformData;
  final Duration position;
  final Duration duration;

  @override
  Widget build(BuildContext context) {
    if (waveformData.isEmpty) {
      return const Center(child: Text("No waveform data"));
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: waveformData.asMap().entries.map((entry) {
            final int index = entry.key;
            final double barHeightFactor = entry.value;

            // Calculate if the current bar is within the played portion
            final double progress = duration.inMilliseconds > 0
                ? position.inMilliseconds / duration.inMilliseconds
                : 0.0;
            final double barPosition = index / waveformData.length;
            final bool isPlayed = barPosition <= progress;

            return WaveformBar(
              heightFactor: barHeightFactor,
              isPlayed: isPlayed,
            );
          }).toList(),
        );
      },
    );
  }
}

class WaveformBar extends StatelessWidget {
  const WaveformBar({
    super.key,
    required this.heightFactor,
    required this.isPlayed,
  });

  final double heightFactor;
  final bool isPlayed;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 3.w, // adjust bar width
      height: 30.h * heightFactor, // adjust max bar height

      decoration: BoxDecoration(
        color: isPlayed
            ? AppColors.secondary5Colour
            : Colors.grey.withOpacity(0.5), // played vs. unplayed
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }
}
