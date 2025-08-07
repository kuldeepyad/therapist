import 'dart:async';
import 'dart:developer';
import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_sound_record/flutter_sound_record.dart';
import 'package:go_router/go_router.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:therapist/core/common/app/cache_helper.dart';
import 'package:therapist/core/extentions/context_extensions.dart';
import 'package:therapist/core/extentions/text_style_extentions.dart';
import 'package:therapist/core/utils/utils.dart';
import 'package:therapist/features/auth/domain/entities/therapist_entity.dart';
import 'package:therapist/features/chats/domain/entities/chats_entity.dart';
import 'package:therapist/features/chats/domain/entities/messages_entity.dart';
import 'package:therapist/features/chats/presentation/bloc/messages/messages_bloc.dart';
import 'package:therapist/features/chats/presentation/bloc/read_message/read_message_bloc.dart';
import 'package:therapist/features/chats/presentation/bloc/send_message/send_message_bloc.dart';
import 'package:therapist/features/chats/presentation/pages/report_screen.dart';
import 'package:therapist/features/chats/presentation/widgets/chat_messages_widgets.dart';
import 'package:vibration/vibration.dart';

import '../../../../core/constants/media_constants.dart';
import '../../../../core/constants/texts_constants.dart';
import '../../../../core/services/injection/injectiontion_container.dart';
import '../../../../core/styles/app_colors.dart';
import '../../../../core/styles/app_text_styles.dart';

class ChatDetailScreen extends StatefulWidget {
  const ChatDetailScreen({super.key, required this.chatData});

  static const path = '/chatDetails';

  final ChatsEntity chatData;

  @override
  State<ChatDetailScreen> createState() => _ChatDetailScreenState();
}

class _ChatDetailScreenState extends State<ChatDetailScreen> {
  late final ChatUserEntity chatUser;

  final cacheHelper = sl<CacheHelper>();
  late final String? therapistId;
  late final String? token;
  late final TherapistEntity? therapist;

  @override
  void initState() {

    token = cacheHelper.getAccessToken();
    therapistId = cacheHelper.getTherapistId();
    therapist = cacheHelper.getTherapist();

    chatUser = widget.chatData.participants
        .firstWhere((participant) => participant.userId != therapistId);

    fetchMessages();
    readChatMessages();
    super.initState();
  }

  void fetchMessages() {
    context.read<MessagesBloc>().add(GetMessagesEvent(chatId: widget.chatData.chatId));
  }

  void readChatMessages() {
    context
        .read<ReadMessageBloc>()
        .add(ReadTextMessageEvent(therapistId: therapistId ?? "", chatId: widget.chatData.chatId));
  }

  // void endChatSession() {
  //   context.read<ChatDetailsBloc>().add(UpdateChatSessionEvent(
  //       chatId: widget.chatData.chatId,
  //       sessionId: widget.chatSessionId,
  //       duration: countdownValue));
  //
  //   context.read<ChatSessionBloc>().add(EndChatSessionEvent(
  //       token: token ?? "",
  //       liveChatId: widget.chatSessionId,
  //       duration: countdownValue,
  //       price: calculateConversationPrice(countdownValue, price, false),
  //       endedBy: therapistId ?? "",
  //       reason: '',
  //       reasonDesc: ''));
  // }

  /// Text Message Variables
  bool sendingMessage = false;
  final TextEditingController _textMessageController = TextEditingController();

  /// --- send message
  void sendTextMessage(String chatRoomId) async {
    if (_textMessageController.text.isNotEmpty) {
      String textMessage = _textMessageController.text;

      ///send the message
      context.read<SendMessageBloc>().add(SendTextMessageEvent(
        chatId: widget.chatData.chatId,
        sentBy: therapistId ?? '',
        message: textMessage,
      ));
      //clear text controller
      _textMessageController.clear();
      showRecordVoiceButton();
    }
  }

  /// Image Message Variables
  bool sendingImageMessage = false;

  /// --- Image Picker bottom sheet
  void showImagePickerBottomSheet() {
    showModalBottomSheet(
      isScrollControlled: true,
      showDragHandle: false,
      backgroundColor: Colors.white,
      context: context,
      builder: (BuildContext context) {
        return Padding(
          padding:
          EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
          child: Wrap(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(16.r),
                      topRight: Radius.circular(16.r)),
                ),
                padding: EdgeInsets.fromLTRB(18.w, 18.h, 18.w, 18.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(AppTexts.chooseFrom,
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 20,
                            fontWeight: FontWeight.w700)),
                    SizedBox(height: 20.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Column(
                          children: [
                            IconButton(
                                icon: const Icon(Icons.camera_alt, size: 50),
                                onPressed: () {
                                  checkCameraPermissions(context);
                                  context.pop();
                                }),
                            Text(AppTexts.takePhoto,
                                style: AppTextStyles.nunito14w400.black8),
                          ],
                        ),
                        Column(
                          children: [
                            IconButton(
                                icon: const Icon(Icons.image, size: 50),
                                onPressed: () {
                                  checkGalleryPermissions(context);
                                  context.pop();
                                }),
                            Text(AppTexts.gallery,
                                style: AppTextStyles.nunito14w400.black8),
                          ],
                        )
                      ],
                    ),
                    SizedBox(height: 32.h),
                    SizedBox(
                      width: context.width,
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(context),
                        style: OutlinedButton.styleFrom(
                          padding: EdgeInsets.symmetric(vertical: 15.h),
                          minimumSize: Size.zero,
                          visualDensity: VisualDensity.standard,
                        ),
                        child: Text(
                          AppTexts.cancel,
                          style: AppTextStyles.nunito14w600.black8,
                        ),
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        );
      },
    );
  }

  /// --- Function to request and check permissions
  Future<void> checkCameraPermissions(BuildContext context) async {
    // Check if permission is granted
    PermissionStatus permissionStatus = await Permission.camera.status;
    if (permissionStatus.isGranted) {
      sendImageMessage(true);
    } else {
      // Permission is not granted, request permission
      permissionStatus = await Permission.camera.request();
      if (permissionStatus.isGranted) {
        sendImageMessage(true);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Permission required to capture images.')));
      }
    }
  }

  /// --- Function to request and check permissions
  Future<void> checkGalleryPermissions(BuildContext context) async {
    // Check if permission is granted
    PermissionStatus permissionStatus = await Permission.mediaLibrary.status;
    if (permissionStatus.isGranted) {
      sendImageMessage(false);
    } else {
      permissionStatus = await Permission.mediaLibrary.request();
      if (permissionStatus.isGranted) {
        sendImageMessage(false);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Permission required to send images.')));
      }
    }
  }

  /// --- send Image Message
  void sendImageMessage(bool isCamera) async {
    final pickedImage = await ImagePicker().pickImage(
        source: isCamera ? ImageSource.camera : ImageSource.gallery,
        imageQuality: 70,
        maxHeight: 512,
        maxWidth: 512);

    if (pickedImage != null) {
      final croppedImage =
      await ImageCropper().cropImage(sourcePath: pickedImage.path);

      if (croppedImage != null) {
        ///send the message
        context.read<SendMessageBloc>().add(SendImageMessageEvent(
          chatId: widget.chatData.chatId,
          sentBy: therapistId!,
          imageFile: File(croppedImage.path),
        ));
      }
    }
  }

  /// Voice Message Variables
  bool sendingAudioMessage = false;
  final FlutterSoundRecord _audioRecorder = FlutterSoundRecord();
  int durationInSeconds = 0;
  String _recordPath = '';
  bool isRecording = false;
  bool showRecordVoice = true;
  Timer? _timer;

  /// Function to request and check microphone permissions
  Future<void> checkAudioPermissions(BuildContext context) async {
    PermissionStatus permissionStatus = await Permission.microphone.status;
    if (permissionStatus.isGranted) {
      startRecording();
    } else {
      permissionStatus = await Permission.microphone.request();
      if (permissionStatus.isGranted) {
        // startRecording();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text('Permission required to send voice messages.')),
        );
      }
    }
  }

  Future<void> startRecording() async {
    try {
      // Trigger haptic feedback
      await Vibration.vibrate(duration: 100);

      setState(() {
        isRecording = true;
        durationInSeconds = 0;
      });

      // Start duration timer
      _timer = Timer.periodic(const Duration(seconds: 1), (_) {
        setState(() {
          durationInSeconds++;
        });
      });

      // Get the app's document directory and create a unique file path
      final appDocDir = await getApplicationDocumentsDirectory();
      final audioPath =
          '${appDocDir.path}/audio${DateFormat('yyyyMMdd_HHmmss').format(DateTime.now())}.aac';

      setState(() {
        _recordPath = audioPath;
      });

      // Start recording
      await _audioRecorder.start(path: audioPath);
    } catch (err) {
      log('Failed to start recording: $err');
    }
  }

  Future<void> stopRecording() async {
    try {
      // Trigger haptic feedback
      await Vibration.vibrate(duration: 100);

      setState(() {
        isRecording = false;
      });

      // Stop the duration timer
      _timer?.cancel();

      // Stop recording
      await _audioRecorder.stop();
    } catch (err) {
      log('Failed to stop recording: $err');
    }
  }

  Future<void> deleteRecording() async {
    try {
      final file = File(_recordPath);
      if (await file.exists()) {
        await file.delete();
        setState(() {
          _recordPath = '';
        });
        log('Recording deleted successfully');
      }
    } catch (err) {
      log('Failed to delete recording: $err');
    }
  }

  ///send voice Message
  void sendVoiceMessage() async {
    final audioFile = File(_recordPath);
    if (await audioFile.exists()) {
      ///send the message
      context.read<SendMessageBloc>().add(SendAudioMessageEvent(
        chatId: widget.chatData.chatId,
        sentBy: therapistId!,
        audioFile: audioFile,
      ));

      // deleteRecording();
    }
  }

  void showRecordVoiceButton() {
    setState(() {
      showRecordVoice = true;
    });
  }

  void hideRecordVoiceButton() {
    setState(() {
      showRecordVoice = false;
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.whiteLightColour,
        titleSpacing: 0,
        title: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(60.r),
              child: CachedNetworkImage(
                imageUrl:chatUser.profilePicture,
                fit: BoxFit.cover,
                height: 40.h,
                width: 40.w,
                placeholder: (context, url) => const Center(
                  child: CircularProgressIndicator(),
                ),
                errorWidget: (context, url, error) => Image.asset(
                  AppMedia.profilePictureImage,
                ),
              ),
            ),
            SizedBox(
              width: 8.w,
            ),
            Text(
              chatUser.name,
              style: AppTextStyles.nunito16w800.black10,
            ),
          ],
        ),
        actions: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(100.r),
                side: BorderSide(
                  color: AppColors.errorColour,
                  // Change this to your desired border color
                  width: 1.w, // Adjust the width of the border
                ),
              ),
              backgroundColor: AppColors.whiteLightColour,
              padding: EdgeInsets.fromLTRB(10.w, 8.h, 10.w, 8.h),
            ),
            onPressed: () {
              context.push(ReportScreen.path);
            },
            child: Text(
              AppTexts.reportChat,
              style: AppTextStyles.nunito12w600.error,
            ),
          ),
          SizedBox(
            width: 16.w,
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
              child: Container(
                  color: AppColors.whiteLightColour,
                  child: BlocBuilder<MessagesBloc, MessagesState>(
                    builder: (context, state) {
                      if (state is MessagesLoading) {
                        return const Center(
                            child: CircularProgressIndicator());
                      } else if (state is MessagesLoaded &&
                          state.messages.isNotEmpty) {
                        // Display the chat list if it exists
                        final messagesList = state.messages;
                        return ListView.builder(
                          shrinkWrap: true,
                          reverse: true,
                          physics: const AlwaysScrollableScrollPhysics(),
                          itemCount: messagesList.length,
                          padding: EdgeInsets.only(bottom: 20.h),
                          itemBuilder: (context, index) {
                            final message = messagesList[index];

                            final bool showDate = index ==
                                messagesList.length - 1 ||
                                (index < messagesList.length - 1 &&
                                    !isSameDate(message.timestamp,
                                        messagesList[index + 1].timestamp));

                            final bool showTime = index == 0 ||
                                (index > 0 &&
                                    !isSameTime(message.timestamp,
                                        messagesList[index - 1].timestamp));

                            return _buildMessage(
                                context, message, showDate, showTime);
                          },
                        );
                      } else {
                        // Display placeholder if no chats are found
                        return Column(
                          children: [
                            Padding(
                              padding:
                              EdgeInsets.fromLTRB(30.w, 50.h, 30.w, 5.h),
                              child: Text(
                                AppTexts.welcomeToLiveChatSection,
                                textAlign: TextAlign.center,
                                style: AppTextStyles.nunito20w800.primary6,
                                textScaler: TextScaler.noScaling,
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 16.w),
                              child: Text(
                                AppTexts.useThisAsASafeSpace,
                                textAlign: TextAlign.center,
                                style: AppTextStyles.nunito14w400.white10,
                              ),
                            )
                          ],
                        );
                      }
                    },
                  ))),
          Container(
            width: context.width,
            color: AppColors.primary2Colour,
            padding: EdgeInsets.fromLTRB(16.w, 10.h, 16.w, 20.h),
            child: Row(
              children: [
                Expanded(
                  child: isRecording
                      ? Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                          '${(durationInSeconds ~/ 60).toString().padLeft(2, '0')}:${(durationInSeconds % 60).toString().padLeft(2, '0')}',
                          style: AppTextStyles.nunito16w800),
                      Text(AppTexts.swipeLeftToCancel,
                          style: AppTextStyles.nunito14w800.error)
                    ],
                  )
                      : TextFormField(
                    controller: _textMessageController,
                    style: AppTextStyles.nunito14w400.black9,
                    keyboardType: TextInputType.multiline,
                    minLines: 1,
                    maxLines: 6,
                    decoration: InputDecoration(
                      prefixIcon: InkWell(
                        onTap: () {
                          showImagePickerBottomSheet();
                        },
                        child: Icon(
                          Icons.camera_alt,
                          color: AppColors.primary5Colour,
                          size: 20.h,
                        ),
                      ),
                      fillColor: Colors.white,
                      filled: true,
                      hintText: AppTexts.messageDot,
                      hintStyle: AppTextStyles.nunito14w400.white10,
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5.r),
                        borderSide: const BorderSide(
                            color: Colors.white, width: 1),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5.r),
                        borderSide: const BorderSide(
                            color: Colors.white, width: 1),
                      ),
                      errorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5.r),
                        borderSide: const BorderSide(
                            color: Colors.white, width: 1),
                      ),
                      contentPadding: EdgeInsets.symmetric(
                          vertical: 16.h, horizontal: 16.w),
                      isDense: true,
                      isCollapsed: true,
                    ),
                    onChanged: (value) {
                      if (value.isEmpty) {
                        // Show "Record Voice" button
                        showRecordVoiceButton();
                      } else {
                        // Hide "Record Voice" button and show "Send Text" button
                        hideRecordVoiceButton();
                      }
                    },
                  ),
                ),

                SizedBox(width: 10.w),

                /// Record Voice
                GestureDetector(
                  onTapDown: (details) {
                    // Start recording when the button is pressed
                    checkAudioPermissions(context);
                  },
                  onTapUp: (details) {
                    // Stop recording when the button is released
                    stopRecording();
                    sendVoiceMessage();
                    // sendVoiceMessage(
                    //     widget.chatRoomId, widget.therapistModel.therapistId);
                  },
                  onTapCancel: () {
                    // If the button press is canceled (e.g., finger moved away), stop recording
                    stopRecording();
                    deleteRecording();
                  },
                  child: showRecordVoice
                      ? Container(
                    height: 50.h,
                    width: 50.w,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5.r),
                        color: Colors.white),
                    child: const Icon(
                      Icons.mic,
                      color: AppColors.primary5Colour,
                    ),
                  )
                      : Container(),
                ),

                /// Send Text Button
                !showRecordVoice
                    ? InkWell(
                  onTap: () {
                    sendTextMessage(widget.chatData.chatId);
                  },
                  child: Container(
                    height: 50.h,
                    width: 50.w,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5.r),
                        color: Colors.white),
                    child: const Icon(
                      Icons.send,
                      color: AppColors.primary5Colour,
                    ),
                  ),
                )
                    : Container(),
              ],
            ),
          ),
        ],
      ),
    );
  }


  Widget _buildMessage(BuildContext context, MessagesEntity message,
      bool showDate, bool showTime) {
    final sentBy = message.sentBy;
    final messageType = message.messageType;
    final sentDateTime = message.timestamp;

    if (sentBy == therapistId) {
      if (messageType == "image") {
        return SentImageWidget(message: message);
      } else if (messageType == "audio") {
        return SentAudioWidget(message: message);
      } else {
        return SentTextWidget(message: message);
      }
    } else {
      if (messageType == "image") {
        return ReceivedImageWidget(message: message);
      } else if (messageType == "audio") {
        return ReceivedAudioWidget(message: message);
      } else {
        return ReceivedTextWidget(message: message);
      }
    }
  }

}
