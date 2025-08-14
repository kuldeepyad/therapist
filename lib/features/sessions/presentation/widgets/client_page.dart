// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:therapist/core/common/widgets/shimmer_effect.dart';
// import 'package:therapist/core/extentions/context_extensions.dart';
// import 'package:therapist/core/extentions/text_style_extentions.dart';
// import 'package:therapist/features/sessions/presentation/manager/client_list/client_list_bloc.dart';
// import 'package:therapist/features/sessions/presentation/manager/client_list/client_list_event.dart';
// import 'package:therapist/features/sessions/presentation/manager/client_list/client_list_state.dart';
// import 'package:therapist/features/sessions/presentation/manager/refer_list/refer_list_state.dart';
// import 'package:therapist/features/sessions/presentation/widgets/referrals_list_item.dart';
//
// import '../../../../core/common/app/cache_helper.dart';
// import '../../../../core/constants/texts_constants.dart';
// import '../../../../core/services/injection/injectiontion_container.dart';
// import '../../../../core/styles/app_colors.dart';
// import '../../../../core/styles/app_text_styles.dart';
// import '../manager/refer_list/refer_list_bloc.dart';
// import '../manager/refer_list/refer_list_event.dart';
// import 'client_lis_item.dart';
//
// class ClientPage extends StatefulWidget {
//   const ClientPage({
//     super.key,
//   });
//
//   @override
//   State<ClientPage> createState() => _ClientPageState();
// }
//
// class _ClientPageState extends State<ClientPage> {
//   final cacheHelper = sl<CacheHelper>();
//   late final String? therapistId;
//   late final String? token;
//
//   @override
//   void initState() {
//     token = cacheHelper.getAccessToken();
//     therapistId = cacheHelper.getTherapistId();
//
//     context.read<ClientListBloc>().add(GetClientListEvent(token: token!));
//     context.read<ReferListBloc>().add(GetReferListEvent(token: token!));
//
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         /// Search
//
//         Padding(
//           padding: EdgeInsets.fromLTRB(0.w, 20.h, 0.w, 0),
//           child: Row(
//             children: [
//               SizedBox(
//                 width: 16.w,
//               ),
//               Expanded(
//                 child: TextFormField(
//                   onChanged: (value) {},
//                   decoration: InputDecoration(
//                     filled: true,
//                     fillColor: AppColors.primary1Colour,
//                     hintText: AppTexts.findClient,
//                     hintStyle: AppTextStyles.nunito14w400.white10,
//                     contentPadding:
//                         EdgeInsets.symmetric(vertical: 13.h, horizontal: 15.w),
//                     border: OutlineInputBorder(
//                       borderSide: BorderSide(
//                           color: AppColors.blackDarkActiveColour, width: 1.w),
//                       borderRadius: BorderRadius.circular(40.r),
//                     ),
//                     focusedBorder: OutlineInputBorder(
//                       borderSide: BorderSide(
//                           color: AppColors.primary6Colour, width: 1.w),
//                       borderRadius: BorderRadius.circular(40.r),
//                     ),
//                     prefixIcon:
//                         Icon(Icons.search, color: AppColors.whiteDarkerColour),
//                   ),
//                 ),
//               ),
//               SizedBox(
//                 width: 16.w,
//               ),
//             ],
//           ),
//         ),
//
//         /// Tabs
//
//         Expanded(
//             child: Padding(
//           padding: EdgeInsets.symmetric(horizontal: 16.w),
//           child: DefaultTabController(
//             length: 2,
//             child: Column(
//               children: [
//                 TabBar(
//                   indicatorColor: AppColors.blackDarkColour,
//                   indicatorSize: TabBarIndicatorSize.tab,
//                   indicatorWeight: 1.h,
//
//                   labelColor: AppColors.blackDarkColour,
//                   unselectedLabelColor: AppColors.whiteDarkActiveColour,
//
//                   // dividerColor: AppColors.primary4Colour,
//                   dividerColor: Colors.transparent,
//                   // dividerHeight: 2.h,
//
//                   tabs: const [
//                     Tab(text: AppTexts.clientTabClintList),
//                     Tab(text: AppTexts.clientTabReferralsList),
//                   ],
//                 ),
//                 Expanded(
//                   child: TabBarView(
//                     // physics: NeverScrollableScrollPhysics(),
//                     children: [
//                       /// Client List
//
//                       BlocBuilder<ClientListBloc, ClientListState>(
//                         builder: (context, state) {
//                           if (state is ClientListLoading) {
//                             return ListView.builder(
//                                 shrinkWrap: true,
//                                 physics: const NeverScrollableScrollPhysics(),
//                                 scrollDirection: Axis.vertical,
//                                 itemCount: 3,
//                                 itemBuilder: (context, index) {
//                                   return Padding(
//                                     padding:
//                                         EdgeInsets.symmetric(vertical: 5.h),
//                                     child: Container(
//                                       height: 80.h,
//                                       decoration: BoxDecoration(
//                                         borderRadius: BorderRadius.circular(
//                                           6.r,
//                                         ),
//                                         border: Border.all(
//                                           color:
//                                               AppColors.whiteNormalHoverColour,
//                                           width: 1.w,
//                                         ),
//                                       ),
//                                       width: context.width,
//                                       child: Padding(
//                                         padding: EdgeInsets.symmetric(
//                                             horizontal: 10.w, vertical: 15.h),
//                                         child: Row(
//                                           children: [
//                                             Container(
//                                               width: 41.w,
//                                               height: 41.h,
//                                               decoration: BoxDecoration(
//                                                   color:
//                                                       AppColors.whiteDarkColour,
//                                                   borderRadius:
//                                                       BorderRadius.circular(
//                                                           50.r)),
//                                               child: Center(
//                                                 child: ShimmerEffect(
//                                                   width: 20.w,
//                                                   height: 20.h,
//                                                   color: AppColors
//                                                       .whiteDarkActiveColour,
//                                                   radius: 20.r,
//                                                 ),
//                                               ),
//                                             ),
//                                             Padding(
//                                               padding: EdgeInsets.symmetric(
//                                                   horizontal: 5.w),
//                                               child: Column(
//                                                 crossAxisAlignment:
//                                                     CrossAxisAlignment.start,
//                                                 children: [
//                                                   ShimmerEffect(
//                                                     width: 150.w,
//                                                     height: 25.h,
//                                                     color: AppColors
//                                                         .whiteDarkActiveColour,
//                                                     radius: 30.r,
//                                                   ),
//                                                   SizedBox(
//                                                     height: 5.h,
//                                                   ),
//                                                   ShimmerEffect(
//                                                     width: 150.w,
//                                                     height: 10.h,
//                                                     color: AppColors
//                                                         .whiteDarkActiveColour,
//                                                     radius: 10.r,
//                                                   ),
//                                                 ],
//                                               ),
//                                             ),
//                                             Spacer(),
//                                             ShimmerEffect(
//                                               width: 10.w,
//                                               height: 10.h,
//                                               color: AppColors
//                                                   .whiteDarkActiveColour,
//                                               radius: 10.r,
//                                             ),
//                                           ],
//                                         ),
//                                       ),
//                                     ),
//                                   );
//                                 });
//                           } else if (state is ClientListSuccess) {
//                             final clientList = state.clientList;
//                             return SingleChildScrollView(
//                               child: Padding(
//                                 padding: EdgeInsets.symmetric(vertical: 10.h),
//                                 child: Column(
//                                   children: [
//                                     ListView.builder(
//                                         shrinkWrap: true,
//                                         physics:
//                                             const NeverScrollableScrollPhysics(),
//                                         scrollDirection: Axis.vertical,
//                                         itemCount: clientList.length,
//                                         itemBuilder: (context, index) {
//                                           return ClientListItem(
//                                             client: clientList[index],
//                                           );
//                                         }),
//                                   ],
//                                 ),
//                               ),
//                             );
//                           } else if (state is ClientListError) {
//                             return Center(child: Text(state.message));
//                           } else {
//                             return Container();
//                           }
//                         },
//                       ),
//
//                       /// Referrals list
//                       BlocBuilder<ReferListBloc, ReferListState>(
//                         builder: (context, state) {
//                           if (state is ReferListLoading) {
//                             return ListView.builder(
//                                 shrinkWrap: true,
//                                 physics: const NeverScrollableScrollPhysics(),
//                                 scrollDirection: Axis.vertical,
//                                 itemCount: 3,
//                                 itemBuilder: (context, index) {
//                                   return Padding(
//                                     padding:
//                                         EdgeInsets.symmetric(vertical: 5.h),
//                                     child: Container(
//                                       height: 80.h,
//                                       decoration: BoxDecoration(
//                                         borderRadius: BorderRadius.circular(
//                                           6.r,
//                                         ),
//                                         border: Border.all(
//                                           color:
//                                               AppColors.whiteNormalHoverColour,
//                                           width: 1.w,
//                                         ),
//                                       ),
//                                       width: context.width,
//                                       child: Padding(
//                                         padding: EdgeInsets.symmetric(
//                                             horizontal: 10.w, vertical: 15.h),
//                                         child: Row(
//                                           children: [
//                                             Container(
//                                               width: 41.w,
//                                               height: 41.h,
//                                               decoration: BoxDecoration(
//                                                   color:
//                                                       AppColors.whiteDarkColour,
//                                                   borderRadius:
//                                                       BorderRadius.circular(
//                                                           50.r)),
//                                               child: Center(
//                                                 child: ShimmerEffect(
//                                                   width: 20.w,
//                                                   height: 20.h,
//                                                   color: AppColors
//                                                       .whiteDarkActiveColour,
//                                                   radius: 20.r,
//                                                 ),
//                                               ),
//                                             ),
//                                             Padding(
//                                               padding: EdgeInsets.symmetric(
//                                                   horizontal: 5.w),
//                                               child: Column(
//                                                 crossAxisAlignment:
//                                                     CrossAxisAlignment.start,
//                                                 children: [
//                                                   ShimmerEffect(
//                                                     width: 150.w,
//                                                     height: 25.h,
//                                                     color: AppColors
//                                                         .whiteDarkActiveColour,
//                                                     radius: 30.r,
//                                                   ),
//                                                   SizedBox(
//                                                     height: 5.h,
//                                                   ),
//                                                   ShimmerEffect(
//                                                     width: 150.w,
//                                                     height: 10.h,
//                                                     color: AppColors
//                                                         .whiteDarkActiveColour,
//                                                     radius: 10.r,
//                                                   ),
//                                                 ],
//                                               ),
//                                             ),
//                                             Spacer(),
//                                             ShimmerEffect(
//                                               width: 10.w,
//                                               height: 10.h,
//                                               color: AppColors
//                                                   .whiteDarkActiveColour,
//                                               radius: 10.r,
//                                             ),
//                                           ],
//                                         ),
//                                       ),
//                                     ),
//                                   );
//                                 });
//                           } else if (state is ReferListSuccess) {
//                             final referList = state.referList;
//                             return SingleChildScrollView(
//                               child: Padding(
//                                 padding: EdgeInsets.symmetric(vertical: 10.h),
//                                 child: Column(
//                                   children: [
//                                     ListView.builder(
//                                         shrinkWrap: true,
//                                         physics:
//                                             const NeverScrollableScrollPhysics(),
//                                         scrollDirection: Axis.vertical,
//                                         itemCount: referList.length,
//                                         itemBuilder: (context, index) {
//                                           return ReferralsListItem(
//                                             refer: referList[index],
//                                           );
//                                         }),
//                                   ],
//                                 ),
//                               ),
//                             );
//                           } else if (state is ReferListError) {
//                             return Center(child: Text(state.message));
//                           } else {
//                             return Container();
//                           }
//                         },
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ))
//       ],
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart'; // Import for SvgPicture
import 'package:therapist/core/common/widgets/shimmer_effect.dart';
import 'package:therapist/core/constants/media_constants.dart'; // Import for AppMedia.icnNoData
import 'package:therapist/core/extentions/context_extensions.dart';
import 'package:therapist/core/extentions/text_style_extentions.dart';
import 'package:therapist/features/sessions/presentation/manager/client_list/client_list_bloc.dart';
import 'package:therapist/features/sessions/presentation/manager/client_list/client_list_event.dart';
import 'package:therapist/features/sessions/presentation/manager/client_list/client_list_state.dart';
import 'package:therapist/features/sessions/presentation/manager/refer_list/refer_list_state.dart';
import 'package:therapist/features/sessions/presentation/widgets/referrals_list_item.dart';

import '../../../../core/common/app/cache_helper.dart';
import '../../../../core/constants/texts_constants.dart';
import '../../../../core/services/injection/injectiontion_container.dart';
import '../../../../core/styles/app_colors.dart';
import '../../../../core/styles/app_text_styles.dart';
import '../manager/refer_list/refer_list_bloc.dart';
import '../manager/refer_list/refer_list_event.dart';
import 'client_lis_item.dart';

class ClientPage extends StatefulWidget {
  const ClientPage({
    super.key,
  });

  @override
  State<ClientPage> createState() => _ClientPageState();
}

class _ClientPageState extends State<ClientPage> {
  final cacheHelper = sl<CacheHelper>();
  late final String? therapistId;
  late final String? token;

  @override
  void initState() {
    token = cacheHelper.getAccessToken();
    therapistId = cacheHelper.getTherapistId();

    context.read<ClientListBloc>().add(GetClientListEvent(token: token!,therapistId:therapistId!));
    context.read<ReferListBloc>().add(GetReferListEvent(token: token!,therapistId:therapistId!));

    super.initState();
  }

  // --- NEW: Reusable widget for empty/error states ---
  Widget _buildEmptyState(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(
            AppMedia.icnNoData, // Make sure you have this asset
            height: 70.h,
            width: 90.w,
          ),
          SizedBox(height: 16.h),
          Text(
            message,
            textAlign: TextAlign.center,
            style: AppTextStyles.nunito14w600.primary4,
          ),
        ],
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        /// Search
        Padding(
          padding: EdgeInsets.fromLTRB(16.w, 20.h, 16.w, 0), // Added horizontal padding
          child: TextFormField(
            onChanged: (value) {},
            decoration: InputDecoration(
              filled: true,
              fillColor: AppColors.primary1Colour,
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
                borderSide: BorderSide(
                    color: AppColors.primary6Colour, width: 1.w),
                borderRadius: BorderRadius.circular(40.r),
              ),
              prefixIcon:
              Icon(Icons.search, color: AppColors.whiteDarkerColour),
            ),
          ),
        ),

        /// Tabs
        Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: DefaultTabController(
                length: 2,
                child: Column(
                  children: [
                    TabBar(
                      indicatorColor: AppColors.blackDarkColour,
                      indicatorSize: TabBarIndicatorSize.tab,
                      indicatorWeight: 1.h,
                      labelColor: AppColors.blackDarkColour,
                      unselectedLabelColor: AppColors.whiteDarkActiveColour,
                      dividerColor: Colors.transparent,
                      tabs: const [
                        Tab(text: AppTexts.clientTabClintList),
                        Tab(text: AppTexts.clientTabReferralsList),
                      ],
                    ),
                    Expanded(
                      child: TabBarView(
                        children: [
                          /// Client List
                          BlocBuilder<ClientListBloc, ClientListState>(
                            builder: (context, state) {
                              if (state is ClientListLoading) {
                                return _buildShimmerList(); // Using helper for shimmer
                              } else if (state is ClientListSuccess) {
                                final clientList = state.clientList;
                                if (clientList.isEmpty) {
                                  return _buildEmptyState("No Clients Found!");
                                }
                                return SingleChildScrollView(
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(vertical: 10.h),
                                    child: ListView.builder(
                                        shrinkWrap: true,
                                        physics:
                                        const NeverScrollableScrollPhysics(),
                                        itemCount: clientList.length,
                                        itemBuilder: (context, index) {
                                          return ClientListItem(
                                            client: clientList[index],
                                          );
                                        }),
                                  ),
                                );
                              } else if (state is ClientListError) {
                                return _buildEmptyState("No Clients Found!");
                              } else {
                                return Container();
                              }
                            },
                          ),

                          /// Referrals list
                          BlocBuilder<ReferListBloc, ReferListState>(
                            builder: (context, state) {
                              if (state is ReferListLoading) {
                                return _buildShimmerList(); // Using helper for shimmer
                              } else if (state is ReferListSuccess) {
                                final referList = state.referList;
                                if (referList.isEmpty) {
                                  return _buildEmptyState("No Referrals Found!");
                                }
                                return SingleChildScrollView(
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(vertical: 10.h),
                                    child: ListView.builder(
                                        shrinkWrap: true,
                                        physics:
                                        const NeverScrollableScrollPhysics(),
                                        itemCount: referList.length,
                                        itemBuilder: (context, index) {
                                          return ReferralsListItem(
                                            refer: referList[index],
                                          );
                                        }),
                                  ),
                                );
                              } else if (state is ReferListError) {
                                return _buildEmptyState("No Referrals Found!");
                              } else {
                                return Container();
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ))
      ],
    );
  }

  // Helper function for the shimmer loading list
  Widget _buildShimmerList() {
    return ListView.builder(
        shrinkWrap: true,
        padding: EdgeInsets.only(top: 10.h), // Added padding for spacing
        physics: const NeverScrollableScrollPhysics(),
        itemCount: 3,
        itemBuilder: (context, index) {
          return Padding(
            padding: EdgeInsets.symmetric(vertical: 5.h),
            child: Container(
              height: 80.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6.r),
                border: Border.all(
                  color: AppColors.whiteNormalHoverColour,
                  width: 1.w,
                ),
              ),
              width: context.width,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 15.h),
                child: Row(
                  children: [
                    Container(
                      width: 41.w,
                      height: 41.h,
                      decoration: BoxDecoration(
                          color: AppColors.whiteDarkColour,
                          borderRadius: BorderRadius.circular(50.r)),
                      child: Center(
                        child: ShimmerEffect(
                          width: 41.w, // Made shimmer fill the circle
                          height: 41.h,
                          color: AppColors.whiteDarkActiveColour,
                          radius: 50.r,
                        ),
                      ),
                    ),
                    SizedBox(width: 10.w),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ShimmerEffect(
                          width: 150.w,
                          height: 15.h,
                          color: AppColors.whiteDarkActiveColour,
                          radius: 5.r,
                        ),
                        SizedBox(height: 8.h),
                        ShimmerEffect(
                          width: 100.w,
                          height: 10.h,
                          color: AppColors.whiteDarkActiveColour,
                          radius: 5.r,
                        ),
                      ],
                    ),
                    const Spacer(),
                    ShimmerEffect(
                      width: 20.w,
                      height: 20.h,
                      color: AppColors.whiteDarkActiveColour,
                      radius: 5.r,
                    ),
                  ],
                ),
              ),
            ),
          );
        });
  }
}
