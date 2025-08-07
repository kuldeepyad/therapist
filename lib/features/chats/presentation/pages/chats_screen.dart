// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:go_router/go_router.dart';
// import 'package:therapist/core/common/app/cache_helper.dart';
// import 'package:therapist/core/constants/media_constants.dart';
// import 'package:therapist/core/extentions/context_extensions.dart';
// import 'package:therapist/core/extentions/text_style_extentions.dart';
// import 'package:therapist/core/utils/common_helpers.dart';
// import 'package:therapist/features/auth/domain/entities/therapist_entity.dart';
// import 'package:therapist/features/chats/presentation/bloc/chats/chats_bloc.dart';
// import 'package:therapist/features/chats/presentation/pages/chat_detail_screen.dart';
//
// import '../../../../core/constants/texts_constants.dart';
// import '../../../../core/services/injection/injectiontion_container.dart';
// import '../../../../core/styles/app_colors.dart';
// import '../../../../core/styles/app_text_styles.dart';
//
// class ChatsScreen extends StatefulWidget {
//   const ChatsScreen({super.key});
//
//   static const path = '/chatScreen';
//
//   @override
//   State<ChatsScreen> createState() => _ChatsScreenState();
// }
//
// class _ChatsScreenState extends State<ChatsScreen>
//     with SingleTickerProviderStateMixin {
//   late TabController _tabController;
//
//   bool switchValue = false;
//
//   final cacheHelper = sl<CacheHelper>();
//   late final String? therapistId;
//   late final String? token;
//   late final TherapistEntity? therapist;
//
//   @override
//   void initState() {
//     token = cacheHelper.getAccessToken();
//     therapistId = cacheHelper.getTherapistId();
//     therapist = cacheHelper.getTherapist();
//
//     switchValue = therapist?.liveStatus ?? false;
//
//     _tabController = TabController(length: 3, vsync: this);
//
//     _tabController.addListener(() {
//       Future.delayed(Duration.zero, () {
//         if (_tabController.index == 1) {
//           if (_tabController.previousIndex == 0) {
//             _tabController.index = 2; // Instantly jump to Tab 3
//           } else {
//             _tabController.index = 0; // Instantly jump to Tab 1
//           }
//         }
//       });
//     });
//
//
//     context.read<ChatsBloc>().add(GetChatsForUserEvent(therapist: therapistId!));
//
//     super.initState();
//   }
//
//
//
//
//   @override
//   void dispose() {
//     _tabController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: AppColors.whiteLightColour,
//         title: Text(
//           AppTexts.messagesPageTitle,
//           style: AppTextStyles.nunito16w800.black10,
//         ),
//         actions: [
//           Text(
//             AppTexts.goLive,
//             style: AppTextStyles.nunito14w400.black10,
//           ),
//           SizedBox(
//             width: 10.w,
//           ),
//           Switch(
//             activeColor: AppColors.whiteLightColour,
//             activeTrackColor: AppColors.primary5Colour,
//             inactiveThumbColor: AppColors.whiteDarkerColour,
//             inactiveTrackColor: AppColors.whiteDarkHoverColour,
//             splashRadius: 20.r,
//             value: switchValue,
//             onChanged: (bool value) {
//               setState(() {
//                 switchValue = value;
//               });
//             },
//           ),
//           SizedBox(
//             width: 16.w,
//           ),
//         ],
//       ),
//       body: Column(
//         children: [
//           TabBar(
//             controller: _tabController,
//             indicatorColor: AppColors.blackDarkColour,
//             indicatorSize: TabBarIndicatorSize.tab,
//             indicatorWeight: 1.5.h,
//             labelColor: AppColors.blackDarkColour,
//             unselectedLabelColor: AppColors.whiteDarkActiveColour,
//             dividerHeight: 0,
//             tabs: [
//               Tab(
//                 child: Text(
//                   AppTexts.liveChatTab,
//                   textAlign: TextAlign.left,
//                   style: AppTextStyles.nunito16w600.black10,
//                 ),
//               ),
//
//               SizedBox.shrink(),
//
//               Tab(
//                 child: Text(
//                   AppTexts.messageTab,
//                   textAlign: TextAlign.right,
//                   style: AppTextStyles.nunito16w600.black10,
//                 ),
//               ),
//             ],
//           ),
//           Expanded(
//             child: TabBarView(
//               physics: NeverScrollableScrollPhysics(),
//               controller: _tabController,
//
//               children: [
//                 ///Live Chats
//
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     /// Search
//                     Container(
//                      width: context.width,
//                       padding: EdgeInsets.symmetric(vertical: 20.h,horizontal: 16.w),
//                       child: TextFormField(
//                         onChanged: (value) {},
//                         decoration: InputDecoration(
//                           filled: true,
//                           fillColor: AppColors.whiteLightColour,
//                           hintText: AppTexts.findClient,
//                           hintStyle: AppTextStyles.nunito14w400.white10,
//                           contentPadding: EdgeInsets.symmetric(
//                               vertical: 13.h, horizontal: 15.w),
//                           border: OutlineInputBorder(
//                             borderSide: BorderSide(
//                                 color: AppColors.blackDarkActiveColour,
//                                 width: 1.w),
//                             borderRadius: BorderRadius.circular(40.r),
//                           ),
//                           focusedBorder: OutlineInputBorder(
//                             borderSide: BorderSide(
//                                 color: AppColors.primary6Colour,
//                                 width: 1.w),
//                             borderRadius: BorderRadius.circular(40.r),
//                           ),
//                           prefixIcon: Icon(Icons.search,
//                               color: AppColors.whiteDarkerColour),
//                         ),
//                       ),
//                     ),
//
//                     /// Title
//                     Padding(
//                       padding: EdgeInsets.symmetric(horizontal: 16.w),
//                       child: Text(
//                         AppTexts.liveChat,
//                         style: AppTextStyles.nunito16w600.black10,
//                       ),
//                     ),
//
//                     /// Chats List
//                     Expanded(
//                       child: BlocBuilder<ChatsBloc, ChatsState>(
//                         builder: (context, state) {
//                           if (state is ChatsLoading) {
//                             return const Center(child: CircularProgressIndicator());
//                           } else if (state is ChatsLoaded && state.chats.isNotEmpty) {
//                             // Display the chat list if it exists
//                             final chatList = state.chats;
//
//                             return ListView.separated(
//                               shrinkWrap: true,
//                               physics: const AlwaysScrollableScrollPhysics(),
//                               itemCount: chatList.length,
//                               itemBuilder: (context, index) {
//                                 final chat = chatList[index];
//                                 final chatUser = chat.participants.firstWhere(
//                                         (participant) => participant.userId != therapistId);
//
//                                 return InkWell(
//                                   onTap: () {
//                                     context.push(ChatDetailScreen.path,extra: chat);
//                                   },
//                                   child: Container(
//                                     width: context.width,
//                                     height: 60.h,
//                                     margin: EdgeInsets.symmetric(vertical: 15.h),
//                                     padding: EdgeInsets.symmetric(horizontal: 20.w),
//                                     child: Row(
//                                       children: [
//                                         SizedBox(
//                                           height: 60.h,
//                                           width: 60.w,
//                                           child: Stack(
//                                             children: [
//                                               ClipRRect(
//                                                 borderRadius:
//                                                 BorderRadius.circular(30.r),
//                                                 child: CachedNetworkImage(
//                                                   imageUrl: chatUser.profilePicture,
//                                                   fit: BoxFit.cover,
//                                                   height: 60.h,
//                                                   width: 60.w,
//                                                   placeholder: (context, url) =>
//                                                   const Center(
//                                                     child: CircularProgressIndicator(),
//                                                   ),
//                                                   errorWidget: (context, url, error) =>
//                                                       Image.asset(
//                                                         AppMedia.profilePictureImage,
//                                                         height: 60.h,
//                                                         width: 60.w,
//                                                       ),
//                                                 ),
//                                               ),
//                                               // Positioned(
//                                               //   bottom: 5,
//                                               //   right: 5,
//                                               //   child: Container(
//                                               //     width: 10.w,
//                                               //     height: 10.h,
//                                               //     decoration: BoxDecoration(
//                                               //       borderRadius:
//                                               //       BorderRadius.circular(
//                                               //           5.r),
//                                               //       color: AppColors
//                                               //           .successColour,
//                                               //     ),
//                                               //   ),
//                                               // ),
//                                             ],
//                                           ),
//                                         ),
//                                         SizedBox(width: 12.w),
//                                         Expanded(
//                                           child: Column(
//                                             mainAxisAlignment: MainAxisAlignment.center,
//                                             crossAxisAlignment:
//                                             CrossAxisAlignment.start,
//                                             children: [
//                                               Text(
//                                                 chatUser.name,
//                                                 style:
//                                                 AppTextStyles.nunito14w800.black8,
//                                               ),
//                                               SizedBox(height: 8.h),
//                                               Row(
//                                                 children: [
//                                                   Expanded(
//                                                     child: Text(
//                                                       chat.lastMessage,
//                                                       style: AppTextStyles
//                                                           .nunito14w400.white10,
//                                                     ),
//                                                   ),
//                                                   if (chatUser.unreadCount > 0)
//                                                     Container(
//                                                       width: 20.w,
//                                                       height: 20.h,
//                                                       decoration: BoxDecoration(
//                                                         color: AppColors.successColour,
//                                                         borderRadius:
//                                                         BorderRadius.circular(10.r),
//                                                       ),
//                                                       child: Center(
//                                                         child: Text(
//                                                           '${chatUser.unreadCount}',
//                                                           style: AppTextStyles
//                                                               .nunito12w600.white1,
//                                                         ),
//                                                       ),
//                                                     ),
//                                                 ],
//                                               ),
//                                             ],
//                                           ),
//                                         ),
//
//                                         SizedBox(width: 10.w),
//
//                                         Column(
//                                           crossAxisAlignment: CrossAxisAlignment.end,
//                                           mainAxisAlignment: MainAxisAlignment.center,
//                                           children: [
//                                             Text(
//                                               formatTime(chat.lastMessageTimestamp),
//                                               style: AppTextStyles.nunito12w800.black8,
//                                             ),
//                                             SizedBox(height: 2.5.h),
//                                             Text(
//                                               formatSecondsToMinutes(
//                                                   chat.sessions.last.duration ?? 0),
//                                               style: AppTextStyles.nunito10w400.black8,
//                                             ),
//                                             SizedBox(height: 2.5.h),
//                                             Text(
//                                               formatDate(chat.lastMessageTimestamp),
//                                               style: AppTextStyles.nunito10w400.black8,
//                                             ),
//                                           ],
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                 );
//                               },
//                               separatorBuilder: (context, index) => Container(
//                                 height: 1.h,
//                                 width: context.width,
//                                 color: AppColors.whiteDarkColour,
//                                 margin: EdgeInsets.symmetric(
//                                     horizontal: 25.w),
//                               ),
//                             );
//                           } else {
//                             // Display placeholder if no chats are found
//                             return Container(
//                               child: Center(
//                                   widthFactor: 4.w,
//                                   heightFactor: 4.h,
//                                   child: Column(
//                                     crossAxisAlignment: CrossAxisAlignment.center,
//                                     mainAxisAlignment: MainAxisAlignment.center,
//                                     children: [
//                                       SvgPicture.asset(AppMedia.icnNoData,
//                                           height: 46.h, width: 71.w),
//                                       SizedBox(
//                                         height: 16.h,
//                                       ),
//                                       Text(
//                                         "No Old Chats Found !",
//                                         style: AppTextStyles.nunito12w800.primary4,
//                                       ),
//                                     ],
//                                   )),
//                             );
//                           }
//                         },
//                       ),
//                     ),
//
//                   ],
//                 ),
//
//                 SizedBox.shrink(),
//
//                 /// Message
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     /// Search
//                     Container(
//                       width: context.width,
//                       padding: EdgeInsets.symmetric(vertical: 20.h,horizontal: 16.w),
//                       child: TextFormField(
//                         onChanged: (value) {},
//                         decoration: InputDecoration(
//                           filled: true,
//                           fillColor: AppColors.whiteLightColour,
//                           hintText: AppTexts.findClient,
//                           hintStyle: AppTextStyles.nunito14w400.white10,
//                           contentPadding: EdgeInsets.symmetric(
//                               vertical: 13.h, horizontal: 15.w),
//                           border: OutlineInputBorder(
//                             borderSide: BorderSide(
//                                 color: AppColors.blackDarkActiveColour,
//                                 width: 1.w),
//                             borderRadius: BorderRadius.circular(40.r),
//                           ),
//                           focusedBorder: OutlineInputBorder(
//                             borderSide: BorderSide(
//                                 color: AppColors.primary6Colour,
//                                 width: 1.w),
//                             borderRadius: BorderRadius.circular(40.r),
//                           ),
//                           prefixIcon: Icon(Icons.search,
//                               color: AppColors.whiteDarkerColour),
//                         ),
//                       ),
//                     ),
//
//                     /// Title
//                     Padding(
//                       padding: EdgeInsets.symmetric(horizontal: 16.w),
//                       child: Text(
//                         AppTexts.liveChat,
//                         style: AppTextStyles.nunito16w600.black10,
//                       ),
//                     ),
//
//                     /// Chats List
//                     Expanded(
//                       child: BlocBuilder<ChatsBloc, ChatsState>(
//                         builder: (context, state) {
//                           if (state is ChatsLoading) {
//                             return const Center(child: CircularProgressIndicator());
//                           } else if (state is ChatsLoaded && state.chats.isNotEmpty) {
//                             // Display the chat list if it exists
//                             final chatList = state.chats;
//
//                             return ListView.separated(
//                               shrinkWrap: true,
//                               physics: const AlwaysScrollableScrollPhysics(),
//                               itemCount: chatList.length,
//                               itemBuilder: (context, index) {
//                                 final chat = chatList[index];
//                                 final chatUser = chat.participants.firstWhere(
//                                         (participant) => participant.userId != therapistId);
//
//                                 return InkWell(
//                                   onTap: () {
//                                     context.push(ChatDetailScreen.path,extra: chat);
//                                   },
//                                   child: Container(
//                                     width: context.width,
//                                     height: 60.h,
//                                     margin: EdgeInsets.symmetric(vertical: 15.h),
//                                     padding: EdgeInsets.symmetric(horizontal: 20.w),
//                                     child: Row(
//                                       children: [
//                                         SizedBox(
//                                           height: 60.h,
//                                           width: 60.w,
//                                           child: Stack(
//                                             children: [
//                                               ClipRRect(
//                                                 borderRadius:
//                                                 BorderRadius.circular(30.r),
//                                                 child: CachedNetworkImage(
//                                                   imageUrl: chatUser.profilePicture,
//                                                   fit: BoxFit.cover,
//                                                   height: 60.h,
//                                                   width: 60.w,
//                                                   placeholder: (context, url) =>
//                                                   const Center(
//                                                     child: CircularProgressIndicator(),
//                                                   ),
//                                                   errorWidget: (context, url, error) =>
//                                                       Image.asset(
//                                                         AppMedia.profilePictureImage,
//                                                         height: 60.h,
//                                                         width: 60.w,
//                                                       ),
//                                                 ),
//                                               ),
//                                               // Positioned(
//                                               //   bottom: 5,
//                                               //   right: 5,
//                                               //   child: Container(
//                                               //     width: 10.w,
//                                               //     height: 10.h,
//                                               //     decoration: BoxDecoration(
//                                               //       borderRadius:
//                                               //       BorderRadius.circular(
//                                               //           5.r),
//                                               //       color: AppColors
//                                               //           .successColour,
//                                               //     ),
//                                               //   ),
//                                               // ),
//                                             ],
//                                           ),
//                                         ),
//                                         SizedBox(width: 12.w),
//                                         Expanded(
//                                           child: Column(
//                                             mainAxisAlignment: MainAxisAlignment.center,
//                                             crossAxisAlignment:
//                                             CrossAxisAlignment.start,
//                                             children: [
//                                               Text(
//                                                 chatUser.name,
//                                                 style:
//                                                 AppTextStyles.nunito14w800.black8,
//                                               ),
//                                               SizedBox(height: 8.h),
//                                               Row(
//                                                 children: [
//                                                   Expanded(
//                                                     child: Text(
//                                                       chat.lastMessage,
//                                                       style: AppTextStyles
//                                                           .nunito14w400.white10,
//                                                     ),
//                                                   ),
//                                                   if (chatUser.unreadCount > 0)
//                                                     Container(
//                                                       width: 20.w,
//                                                       height: 20.h,
//                                                       decoration: BoxDecoration(
//                                                         color: AppColors.successColour,
//                                                         borderRadius:
//                                                         BorderRadius.circular(10.r),
//                                                       ),
//                                                       child: Center(
//                                                         child: Text(
//                                                           '${chatUser.unreadCount}',
//                                                           style: AppTextStyles
//                                                               .nunito12w600.white1,
//                                                         ),
//                                                       ),
//                                                     ),
//                                                 ],
//                                               ),
//                                             ],
//                                           ),
//                                         ),
//
//                                         SizedBox(width: 10.w),
//
//                                         Column(
//                                           crossAxisAlignment: CrossAxisAlignment.end,
//                                           mainAxisAlignment: MainAxisAlignment.center,
//                                           children: [
//                                             Text(
//                                               formatTime(chat.lastMessageTimestamp),
//                                               style: AppTextStyles.nunito12w800.black8,
//                                             ),
//                                             SizedBox(height: 2.5.h),
//                                             Text(
//                                               formatSecondsToMinutes(
//                                                   chat.sessions.last.duration ?? 0),
//                                               style: AppTextStyles.nunito10w400.black8,
//                                             ),
//                                             SizedBox(height: 2.5.h),
//                                             Text(
//                                               formatDate(chat.lastMessageTimestamp),
//                                               style: AppTextStyles.nunito10w400.black8,
//                                             ),
//                                           ],
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                 );
//                               },
//                               separatorBuilder: (context, index) => Container(
//                                 height: 1.h,
//                                 width: context.width,
//                                 color: AppColors.whiteDarkColour,
//                                 margin: EdgeInsets.symmetric(
//                                     horizontal: 25.w),
//                               ),
//                             );
//                           } else {
//                             // Display placeholder if no chats are found
//                             return Container(
//                               child: Center(
//                                   widthFactor: 4.w,
//                                   heightFactor: 4.h,
//                                   child: Column(
//                                     crossAxisAlignment: CrossAxisAlignment.center,
//                                     mainAxisAlignment: MainAxisAlignment.center,
//                                     children: [
//                                       SvgPicture.asset(AppMedia.icnNoData,
//                                           height: 46.h, width: 71.w),
//                                       SizedBox(
//                                         height: 16.h,
//                                       ),
//                                       Text(
//                                         "No Old Chats Found !",
//                                         style: AppTextStyles.nunito12w800.primary4,
//                                       ),
//                                     ],
//                                   )),
//                             );
//                           }
//                         },
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }


import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:therapist/core/common/app/cache_helper.dart';
import 'package:therapist/core/common/widgets/full_screen_loader.dart';
import 'package:therapist/core/constants/media_constants.dart';
import 'package:therapist/core/extentions/context_extensions.dart';
import 'package:therapist/core/extentions/text_style_extentions.dart';
import 'package:therapist/core/utils/common_helpers.dart';
import 'package:therapist/features/auth/data/models/therapist_model.dart';
import 'package:therapist/features/auth/domain/entities/therapist_entity.dart';
import 'package:therapist/features/chats/presentation/bloc/chats/chats_bloc.dart';
import 'package:therapist/features/chats/presentation/bloc/toggle_live_status/toggle_live_status_bloc.dart';
import 'package:therapist/features/chats/presentation/pages/chat_detail_screen.dart';

import '../../../../core/constants/texts_constants.dart';
import '../../../../core/services/injection/injectiontion_container.dart';
import '../../../../core/styles/app_colors.dart';
import '../../../../core/styles/app_text_styles.dart';

class ChatsScreen extends StatelessWidget {
  const ChatsScreen({super.key});

  static const path = '/chatScreen';

  @override
  Widget build(BuildContext context) {
    // Provide the BLoC to the screen
    return BlocProvider(
      create: (context) => sl<ToggleLiveStatusBloc>(),
      child: const ChatsView(),
    );
  }
}

class ChatsView extends StatefulWidget {
  const ChatsView({super.key});

  @override
  State<ChatsView> createState() => _ChatsViewState();
}

class _ChatsViewState extends State<ChatsView>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  bool switchValue = false;

  final cacheHelper = sl<CacheHelper>();
  late final String? therapistId;
  late final String? token;
  late TherapistEntity? therapist;

  @override
  void initState() {
    super.initState();
    token = cacheHelper.getAccessToken();
    therapistId = cacheHelper.getTherapistId();
    therapist = cacheHelper.getTherapist();

    switchValue = therapist?.liveStatus ?? false;

    print("2516====>${switchValue}");
    print("2516====>${therapist?.liveStatus}");

    _tabController = TabController(length: 3, vsync: this);

    _tabController.addListener(() {
      if (mounted && _tabController.indexIsChanging) {
        if (_tabController.index == 1) {
          if (_tabController.previousIndex == 0) {
            _tabController.animateTo(2);
          } else {
            _tabController.animateTo(0);
          }
        }
      }
    });

    context.read<ChatsBloc>().add(GetChatsForUserEvent(therapist: therapistId!));
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.whiteLightColour,
        title: Text(
          AppTexts.messagesPageTitle,
          style: AppTextStyles.nunito16w800.black10,
        ),
        actions: [
          Text(
            AppTexts.goLive,
            style: AppTextStyles.nunito14w400.black10,
          ),
          SizedBox(width: 10.w),
          Switch(
            activeColor: AppColors.whiteLightColour,
            activeTrackColor: AppColors.primary5Colour,
            inactiveThumbColor: AppColors.whiteDarkerColour,
            inactiveTrackColor: AppColors.whiteDarkHoverColour,
            splashRadius: 20.r,
            value: switchValue,
            onChanged: (bool value) {
              context.read<ToggleLiveStatusBloc>().add(
                ToggleStatusEvent(
                  token: token!,
                  therapistId: therapistId!,
                  liveStatus: value,
                ),
              );
            },
          ),
          SizedBox(width: 16.w),
        ],
      ),
      body: BlocListener<ToggleLiveStatusBloc, ToggleLiveStatusState>(
        listener: (context, state) {
          if (state is TogglingLiveStatus) {
            // Optional: showDialog(context: context, builder: (_) => const FullScreenLoader(), barrierDismissible: false);
          } else if (state is ToggleLiveStatusSuccess) {
            // if (Navigator.of(context).canPop()) Navigator.of(context).pop();

            setState(() {
              switchValue = state.newStatus;
            });

            if (therapist != null) {
              final updatedTherapist = (therapist as TherapistModel)
                  .copyWith(liveStatus: state.newStatus);
              cacheHelper.cacheTherapist(updatedTherapist);
            }

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.newStatus
                    ? 'You are now live!'
                    : 'You are now offline.'),
                backgroundColor: AppColors.successColour,
              ),
            );
          } else if (state is ToggleLiveStatusFailure) {
            // if (Navigator.of(context).canPop()) Navigator.of(context).pop();

            setState(() {
              switchValue = !switchValue; // Revert on failure
            });

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppColors.errorColour,
              ),
            );
          }
        },
        child: Column(
          children: [
            TabBar(
              controller: _tabController,
              indicatorColor: AppColors.blackDarkColour,
              indicatorSize: TabBarIndicatorSize.tab,
              indicatorWeight: 1.5.h,
              labelColor: AppColors.blackDarkColour,
              unselectedLabelColor: AppColors.whiteDarkActiveColour,
              dividerHeight: 0,
              tabs: [
                Tab(
                  child: Text(
                    AppTexts.liveChatTab,
                    textAlign: TextAlign.left,
                    style: AppTextStyles.nunito16w600.black10,
                  ),
                ),
                const SizedBox.shrink(),
                Tab(
                  child: Text(
                    AppTexts.messageTab,
                    textAlign: TextAlign.right,
                    style: AppTextStyles.nunito16w600.black10,
                  ),
                ),
              ],
            ),
            Expanded(
              child: TabBarView(
                physics: const NeverScrollableScrollPhysics(),
                controller: _tabController,
                children: [
                  _buildChatList(),
                  const SizedBox.shrink(),
                  _buildChatList(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChatList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: context.width,
          padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 16.w),
          child: TextFormField(
            onChanged: (value) {},
            decoration: InputDecoration(
              filled: true,
              fillColor: AppColors.whiteLightColour,
              hintText: AppTexts.findClient,
              hintStyle: AppTextStyles.nunito14w400.white10,
              contentPadding:
              EdgeInsets.symmetric(vertical: 13.h, horizontal: 15.w),
              border: OutlineInputBorder(
                borderSide: BorderSide(
                    color: AppColors.blackDarkActiveColour, width: 1.w),
                borderRadius: BorderRadius.circular(40.r),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide:
                BorderSide(color: AppColors.primary6Colour, width: 1.w),
                borderRadius: BorderRadius.circular(40.r),
              ),
              prefixIcon:
              Icon(Icons.search, color: AppColors.whiteDarkerColour),
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Text(
            AppTexts.liveChat,
            style: AppTextStyles.nunito16w600.black10,
          ),
        ),
        Expanded(
          child: BlocBuilder<ChatsBloc, ChatsState>(
            builder: (context, state) {
              if (state is ChatsLoading) {
                return const Center(child: CircularProgressIndicator());
              } else if (state is ChatsLoaded && state.chats.isNotEmpty) {
                final chatList = state.chats;
                return ListView.separated(
                  shrinkWrap: true,
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemCount: chatList.length,
                  itemBuilder: (context, index) {
                    final chat = chatList[index];
                    final chatUser = chat.participants.firstWhere(
                            (participant) => participant.userId != therapistId);

                    return InkWell(
                      onTap: () {
                        context.push(ChatDetailScreen.path, extra: chat);
                      },
                      child: Container(
                        width: context.width,
                        margin: EdgeInsets.symmetric(vertical: 15.h),
                        padding: EdgeInsets.symmetric(horizontal: 20.w),
                        child: Row(
                          children: [
                            SizedBox(
                              height: 60.h,
                              width: 60.w,
                              child: Stack(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(30.r),
                                    child: CachedNetworkImage(
                                      imageUrl: chatUser.profilePicture,
                                      fit: BoxFit.cover,
                                      height: 60.h,
                                      width: 60.w,
                                      placeholder: (context, url) =>
                                      const Center(
                                          child:
                                          CircularProgressIndicator()),
                                      errorWidget: (context, url, error) =>
                                          Image.asset(
                                            AppMedia.profilePictureImage,
                                            height: 60.h,
                                            width: 60.w,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: 12.w),
                            Expanded(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    chatUser.name,
                                    style: AppTextStyles.nunito14w800.black8,
                                  ),
                                  SizedBox(height: 8.h),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          chat.lastMessage,
                                          style: AppTextStyles
                                              .nunito14w400.white10,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      if (chatUser.unreadCount > 0)
                                        Container(
                                          width: 20.w,
                                          height: 20.h,
                                          decoration: BoxDecoration(
                                            color: AppColors.successColour,
                                            borderRadius:
                                            BorderRadius.circular(10.r),
                                          ),
                                          child: Center(
                                            child: Text(
                                              '${chatUser.unreadCount}',
                                              style: AppTextStyles
                                                  .nunito12w600.white1,
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: 10.w),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  formatTime(chat.lastMessageTimestamp),
                                  style: AppTextStyles.nunito12w800.black8,
                                ),
                                SizedBox(height: 2.5.h),
                                Text(
                                  formatSecondsToMinutes(
                                      chat.sessions.last.duration ?? 0),
                                  style: AppTextStyles.nunito10w400.black8,
                                ),
                                SizedBox(height: 2.5.h),
                                Text(
                                  formatDate(chat.lastMessageTimestamp),
                                  style: AppTextStyles.nunito10w400.black8,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                  separatorBuilder: (context, index) => Container(
                    height: 1.h,
                    width: context.width,
                    color: AppColors.whiteDarkColour,
                    margin: EdgeInsets.symmetric(horizontal: 25.w),
                  ),
                );
              } else {
                return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(AppMedia.icnNoData,
                            height: 46.h, width: 71.w),
                        SizedBox(height: 16.h),
                        Text(
                          "No Chats Found!",
                          style: AppTextStyles.nunito12w800.primary4,
                        ),
                      ],
                    ));
              }
            },
          ),
        ),
      ],
    );
  }
}