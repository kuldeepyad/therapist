import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:therapist/core/common/app/cache_helper.dart';
import 'package:therapist/core/extentions/context_extensions.dart';
import 'package:therapist/core/extentions/text_style_extentions.dart';
import 'package:therapist/core/styles/app_colors.dart';
import 'package:therapist/core/utils/utils.dart';
import 'package:therapist/features/auth/domain/entities/therapist_entity.dart';
import 'package:therapist/features/master/presentation/manager/expertise/expertise_bloc.dart';
import 'package:therapist/features/my_account/presentation/pages/add_experience.dart';

import '../../../../core/constants/media_constants.dart';
import '../../../../core/constants/texts_constants.dart';
import '../../../../core/services/injection/injectiontion_container.dart';
import '../../../../core/styles/app_text_styles.dart';
import '../../domain/use_cases/update_therapist_usecase.dart';
import '../manager/account_bloc.dart';
import '../widgets/edit_expertise_item.dart';
import '../widgets/experience_item.dart';
import '../widgets/expertise_item.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  static const path = '/profile';

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool isEdit = false;
  bool isExpEdit = false;
  bool isChecked = false;

  final cacheHelper = sl<CacheHelper>();
  late final String? userId;
  late final String? accessToken;
  late final TherapistEntity? therapistData;

  String selectedConcern = "";

  final _formKey = GlobalKey<FormState>();

  final TextEditingController bioController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController experienceController = TextEditingController();

  final TextEditingController phoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  List<String> selectedExpertiseIds = [];

  @override
  void initState() {
    userId = cacheHelper.getTherapistId();
    therapistData = cacheHelper.getTherapist();
    accessToken = cacheHelper.getAccessToken();

    selectedExpertiseIds.clear();


    context.read<AccountBloc>().add(GetUserEvent(
        token: accessToken.toString(),
        userId: cacheHelper.getTherapistId() ?? ""));

    context
        .read<ExpertiseBloc>()
        .add(FetchExpertiseEvent(token: accessToken.toString()));

    super.initState();
  }

  void onProfileUpdate() {
    final bio = bioController.text.toString();
    final address = addressController.text.toString();
    //final experience = experienceController.text.toString();

    BlocProvider.of<AccountBloc>(context).add(UpdateTherapistEvent(
        params: UpdateTherapistParams(
      token: accessToken!,
      therapistId: userId!,
      biography: bio,
      address: address,
    )));
  }

  void updateExpertiseFromProfile() {
    BlocProvider.of<AccountBloc>(context).add(
      UpdateTherapistEvent(
        params: UpdateTherapistParams(
          token: accessToken!,
          therapistId: userId!,
          expertise: selectedExpertiseIds,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.whiteLightColour,
        title: Text(
          isEdit ? "Edit Profile" : AppTexts.profilePageTitle,
          style: AppTextStyles.nunito16w800.black10,
        ),
      ),
      body: BlocBuilder<AccountBloc, AccountState>(
        builder: (context, state) {
          if (state is AccountLoading) {
            return Center(
                child:
                    CircularProgressIndicator()); // Or a loading indicator if desired.
          } else if (state is AccountError) {
            return const Center(child: Text('Failed to load Profile Details'));
          } else if (state is AccountSuccess) {
            final therapist = state.therapist;

            bioController.text = therapist.profileDetails.biography!;
            addressController.text = therapist.profileDetails.address!;
            emailController.text = therapist.email;
            phoneController.text = therapist.phoneNumber;
            experienceController.text = calculateExperience(therapist.profileDetails.experience!);


            selectedExpertiseIds.clear();
            selectedExpertiseIds.addAll(therapist.expertise!.map((e) => e.id));


            return Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        /// Profile  Photo
                        Center(
                          child: Container(
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.primary5Colour),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(60.r),
                              child: CachedNetworkImage(
                                imageUrl: AppMedia.profileUrl +
                                    therapist.profileImage!,
                                fit: BoxFit.cover,
                                height: 120.h,
                                width: 120.w,
                                placeholder: (context, url) => const Center(
                                  child: CircularProgressIndicator(),
                                ),
                                errorWidget: (context, url, error) =>
                                    Image.asset(
                                  AppMedia.profilePictureImage,
                                ),
                              ),
                            ),
                          ),
                        ),

                        SizedBox(
                          height: 13.h,
                        ),

                        /// Profile Name
                        Text(
                          therapist.name,
                          style: AppTextStyles.nunito14w600.black10,
                        ),

                        SizedBox(
                          height: 38.h,
                        ),

                        /// Tab View
                        SizedBox(
                          width: context.width,
                          child: DefaultTabController(
                            length: 3,
                            child: Column(
                              children: [
                                TabBar(
                                  /* indicatorColor: AppColors.blackDarkColour,
                        indicatorSize: TabBarIndicatorSize.tab,*/

                                  indicatorColor: Colors.transparent,
                                  // Hides the default indicator
                                  indicator: const BoxDecoration(),
                                  // Ensures no indicator appears
                                  dividerColor: Colors.transparent,
                                  // Removes bottom divider line
                                  labelColor: AppColors.blackDarkColour,
                                  unselectedLabelColor:
                                      AppColors.whiteDarkHoverColour,

                                  tabs: const [
                                    Tab(text: AppTexts.personalInfoTab),
                                    Tab(text: AppTexts.experienceTab),
                                    Tab(text: AppTexts.expertiseTab),
                                  ],
                                ),
                                Container(
                                  color: AppColors.whiteLightColour,
                                  height: context.height * 0.9,
                                  // Adjust height as necessary
                                  child: TabBarView(
                                    children: [
                                      /// Personal Info
                                      Padding(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 16.w, vertical: 22.h),
                                        child: Column(
                                          children: [
                                            /// Profile Details and Edit Profile
                                            if (!isEdit)
                                              Card(
                                                elevation: 5.r,
                                                color: AppColors.primary1Colour,
                                                child: Padding(
                                                  padding: EdgeInsets.all(10.r),
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Row(
                                                        children: [
                                                          Text(
                                                            AppTexts.bio,
                                                            style: AppTextStyles
                                                                .nunito12w600
                                                                .black10,
                                                          ),
                                                          Spacer(),
                                                          InkWell(
                                                            onTap: () {
                                                              setState(() {
                                                                isEdit =
                                                                    !isEdit;
                                                              });
                                                            },
                                                            child: SvgPicture
                                                                .asset(
                                                              AppMedia.icnEdit,
                                                              height: 24.h,
                                                              width: 24.w,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      SizedBox(
                                                        height: 10.h,
                                                      ),
                                                      Text(
                                                        therapist
                                                            .profileDetails!
                                                            .biography!,
                                                        style: AppTextStyles
                                                            .nunito12w400
                                                            .black10,
                                                      ),
                                                      SizedBox(
                                                        height: 10.h,
                                                      ),
                                                      Text(
                                                        AppTexts.contact,
                                                        style: AppTextStyles
                                                            .nunito12w600
                                                            .black10,
                                                      ),
                                                      SizedBox(
                                                        height: 10.h,
                                                      ),
                                                      Row(
                                                        children: [
                                                          SvgPicture.asset(
                                                            AppMedia.icnPhone,
                                                            height: 18.h,
                                                            width: 18.w,
                                                          ),
                                                          SizedBox(
                                                            width: 10.w,
                                                          ),
                                                          Text(
                                                            therapist.phoneNumber,
                                                            style: AppTextStyles
                                                                .nunito12w400
                                                                .black10,
                                                          ),
                                                        ],
                                                      ),
                                                      SizedBox(
                                                        height: 10.h,
                                                      ),
                                                      Row(
                                                        children: [
                                                          SvgPicture.asset(
                                                            AppMedia.icnMail,
                                                            height: 18.h,
                                                            width: 18.w,
                                                          ),
                                                          SizedBox(
                                                            width: 10.w,
                                                          ),
                                                          Text(
                                                            therapist.email,
                                                            style: AppTextStyles
                                                                .nunito12w400
                                                                .black10,
                                                          ),
                                                        ],
                                                      ),
                                                      SizedBox(
                                                        height: 10.h,
                                                      ),
                                                      Row(
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: [
                                                          SvgPicture.asset(
                                                            AppMedia
                                                                .icnLocation2,
                                                            height: 18.h,
                                                            width: 18.w,
                                                          ),
                                                          SizedBox(
                                                            width: 10.w,
                                                          ),
                                                          Expanded(
                                                            child: Text(
                                                              therapist
                                                                  .profileDetails!
                                                                  .address!,
                                                              style: AppTextStyles
                                                                  .nunito12w400
                                                                  .black10,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            if (isEdit)
                                              Card(
                                                elevation: 5.r,
                                                color: AppColors.primary1Colour,
                                                child: Padding(
                                                  padding: EdgeInsets.all(10.r),
                                                  child: Form(
                                                    key: _formKey,
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Text(
                                                          AppTexts.bio,
                                                          style: AppTextStyles
                                                              .nunito12w600
                                                              .black10,
                                                        ),
                                                        SizedBox(
                                                          height: 10.h,
                                                        ),
                                                        TextField(
                                                          controller:
                                                              bioController,
                                                          maxLines: 10,
                                                          minLines: 5,
                                                          decoration:
                                                              InputDecoration(
                                                            hintText: AppTexts
                                                                .profileBioDesc,
                                                            border:
                                                                OutlineInputBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          10.0),
                                                            ),
                                                            enabledBorder:
                                                                OutlineInputBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          10.0),
                                                              borderSide: BorderSide(
                                                                  color: AppColors
                                                                      .blackDarkColour,
                                                                  width: 1.w),
                                                            ),
                                                            focusedBorder:
                                                                OutlineInputBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          10.0),
                                                              borderSide: BorderSide(
                                                                  color: AppColors
                                                                      .blackDarkColour,
                                                                  width: 1.w),
                                                            ),
                                                          ),
                                                          keyboardType:
                                                              TextInputType
                                                                  .text,
                                                        ),
                                                        SizedBox(
                                                          height: 10.h,
                                                        ),
                                                        Text(
                                                          AppTexts.contact,
                                                          style: AppTextStyles
                                                              .nunito12w600
                                                              .black10,
                                                        ),
                                                        SizedBox(
                                                          height: 5.h,
                                                        ),
                                                        TextField(
                                                          enabled: false,
                                                          controller:
                                                              phoneController,
                                                          decoration:
                                                              InputDecoration(
                                                            hintText: AppTexts
                                                                .profileContactNumber,
                                                            border:
                                                                OutlineInputBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          10.0),
                                                            ),
                                                            enabledBorder:
                                                                OutlineInputBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          10.0),
                                                              borderSide: BorderSide(
                                                                  color: AppColors
                                                                      .blackDarkColour,
                                                                  width: 1.w),
                                                            ),
                                                            focusedBorder:
                                                                OutlineInputBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          10.0),
                                                              borderSide: BorderSide(
                                                                  color: AppColors
                                                                      .blackDarkColour,
                                                                  width: 1.w),
                                                            ),
                                                          ),
                                                          keyboardType:
                                                              TextInputType
                                                                  .text,
                                                        ),
                                                        SizedBox(
                                                          height: 10.h,
                                                        ),
                                                        Text(
                                                          AppTexts
                                                              .profileEditEmail,
                                                          style: AppTextStyles
                                                              .nunito12w600
                                                              .black10,
                                                        ),
                                                        SizedBox(
                                                          height: 5.h,
                                                        ),
                                                        TextField(
                                                          enabled: false,
                                                          controller:
                                                              emailController,
                                                          decoration:
                                                              InputDecoration(
                                                            hintText: AppTexts
                                                                .profileContactMail,
                                                            border:
                                                                OutlineInputBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          10.0),
                                                            ),
                                                            enabledBorder:
                                                                OutlineInputBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          10.0),
                                                              borderSide: BorderSide(
                                                                  color: AppColors
                                                                      .blackDarkColour,
                                                                  width: 1.w),
                                                            ),
                                                            focusedBorder:
                                                                OutlineInputBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          10.0),
                                                              borderSide: BorderSide(
                                                                  color: AppColors
                                                                      .blackDarkColour,
                                                                  width: 1.w),
                                                            ),
                                                          ),
                                                          keyboardType:
                                                              TextInputType
                                                                  .text,
                                                        ),
                                                        SizedBox(
                                                          height: 10.h,
                                                        ),
                                                        Text(
                                                          AppTexts
                                                              .profileEditAddress,
                                                          style: AppTextStyles
                                                              .nunito12w600
                                                              .black10,
                                                        ),
                                                        SizedBox(
                                                          height: 5.h,
                                                        ),
                                                        TextField(
                                                          controller:
                                                              addressController,
                                                          decoration:
                                                              InputDecoration(
                                                            hintText: AppTexts
                                                                .locatAddress,
                                                            border:
                                                                OutlineInputBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          10.0),
                                                            ),
                                                            enabledBorder:
                                                                OutlineInputBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          10.0),
                                                              borderSide: BorderSide(
                                                                  color: AppColors
                                                                      .blackDarkColour,
                                                                  width: 1.w),
                                                            ),
                                                            focusedBorder:
                                                                OutlineInputBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          10.0),
                                                              borderSide: BorderSide(
                                                                  color: AppColors
                                                                      .blackDarkColour,
                                                                  width: 1.w),
                                                            ),
                                                          ),
                                                          keyboardType:
                                                              TextInputType
                                                                  .text,
                                                        ),
                                                        SizedBox(
                                                          height: 10.h,
                                                        ),
                                                        Text(
                                                          "${AppTexts.experienceTab} ( in years )",
                                                          style: AppTextStyles
                                                              .nunito12w600
                                                              .black10,
                                                        ),
                                                        SizedBox(
                                                          height: 5.h,
                                                        ),
                                                        TextField(
                                                          enabled: false,
                                                          controller:
                                                              experienceController,
                                                          decoration:
                                                              InputDecoration(
                                                            hintText:
                                                                "${AppTexts.experienceTab} ( in years )",
                                                            border:
                                                                OutlineInputBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          10.0),
                                                            ),
                                                            enabledBorder:
                                                                OutlineInputBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          10.0),
                                                              borderSide: BorderSide(
                                                                  color: AppColors
                                                                      .blackDarkColour,
                                                                  width: 1.w),
                                                            ),
                                                            focusedBorder:
                                                                OutlineInputBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          10.0),
                                                              borderSide: BorderSide(
                                                                  color: AppColors
                                                                      .blackDarkColour,
                                                                  width: 1.w),
                                                            ),
                                                          ),
                                                          keyboardType:
                                                              TextInputType
                                                                  .number,
                                                        ),
                                                        SizedBox(
                                                          height: 20.h,
                                                        ),
                                                        SizedBox(
                                                          width: context.width,
                                                          child: ElevatedButton(
                                                            style:
                                                                ElevatedButton
                                                                    .styleFrom(
                                                              shape:
                                                                  RoundedRectangleBorder(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            100.r),
                                                                side:
                                                                    BorderSide(
                                                                  color: AppColors
                                                                      .primary5Colour,
                                                                  // Change this to your desired border color
                                                                  width: 1
                                                                      .w, // Adjust the width of the border
                                                                ),
                                                              ),
                                                              backgroundColor:
                                                                  AppColors
                                                                      .primary5Colour,
                                                              padding: EdgeInsets
                                                                  .fromLTRB(
                                                                      25.5.w,
                                                                      12.5.h,
                                                                      25.5.w,
                                                                      12.5.h),
                                                            ),
                                                            onPressed: () {
                                                              if (_formKey
                                                                      .currentState
                                                                      ?.validate() ??
                                                                  false) {
                                                                // context.push(UserOnboardingScreen.path);
                                                                setState(() {
                                                                  onProfileUpdate();
                                                                  isEdit =
                                                                      !isEdit;
                                                                });
                                                              }
                                                            },
                                                            child: Text(
                                                              AppTexts.save,
                                                              style: AppTextStyles
                                                                  .nunito14w800
                                                                  .white1,
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ),
                                          ],
                                        ),
                                      ),

                                      /// Experience
                                      Padding(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 16.w, vertical: 22.h),
                                        child: SingleChildScrollView(
                                          child: Column(
                                            children: [
                                              Card(
                                                elevation: 5.r,
                                                color: AppColors.primary1Colour,
                                                child: Padding(
                                                  padding: EdgeInsets.all(10.r),
                                                  child: Column(
                                                    children: [
                                                      Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .end,
                                                        children: [
                                                          SizedBox(
                                                            height: 20.h,
                                                          ),
                                                          InkWell(
                                                              onTap: () {
                                                                context.push(
                                                                    AddExperienceScreen
                                                                        .path);
                                                              },
                                                              child: SvgPicture
                                                                  .asset(
                                                                AppMedia
                                                                    .addIcon,
                                                                height: 20.h,
                                                                width: 20.w,
                                                              )),
                                                          SizedBox(
                                                            width: 10.w,
                                                          ),
                                                        ],
                                                      ),
                                                      SizedBox(
                                                        height: 20.h,
                                                      ),
                                                      ListView.builder(
                                                          shrinkWrap: true,
                                                          physics:
                                                              const NeverScrollableScrollPhysics(),
                                                          scrollDirection:
                                                              Axis.vertical,
                                                          itemCount: 5,
                                                          itemBuilder:
                                                              (context, index) {
                                                            return ExperienceItem();
                                                          }),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),

                                      /// Expertise
                                      Padding(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 16.w, vertical: 22.h),
                                        child: Column(
                                          children: [
                                            Expanded(
                                              child: SingleChildScrollView(
                                                child: Column(
                                                  children: [
                                                    Card(
                                                      elevation: 5.r,
                                                      color: AppColors
                                                          .primary1Colour,
                                                      child: SizedBox(
                                                        width: context.width,
                                                        child: Padding(
                                                          padding: EdgeInsets
                                                              .symmetric(
                                                                  horizontal:
                                                                      16.w,
                                                                  vertical:
                                                                      10.h),
                                                          child: Column(
                                                            children: [
                                                              if (!isExpEdit)
                                                                Row(
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .end,
                                                                  children: [
                                                                    InkWell(
                                                                        onTap:
                                                                            () {
                                                                          setState(
                                                                              () {
                                                                            isExpEdit =
                                                                                !isExpEdit;
                                                                          });
                                                                        },
                                                                        child: SvgPicture.asset(
                                                                            AppMedia
                                                                                .icnEdit,
                                                                            height:
                                                                                30.h,
                                                                            width: 30.w)),
                                                                  ],
                                                                ),

                                                              /// Expertise List

                                                              if (!isExpEdit)
                                                                ListView
                                                                    .builder(
                                                                        shrinkWrap:
                                                                            true,
                                                                        physics:
                                                                            const NeverScrollableScrollPhysics(),
                                                                        scrollDirection:
                                                                            Axis
                                                                                .vertical,
                                                                        itemCount: therapist
                                                                            .expertise!
                                                                            .length,
                                                                        itemBuilder:
                                                                            (context,
                                                                                index) {
                                                                          final expertise =
                                                                              therapist.expertise![index];

                                                                          //selectedExpertiseIds.add(expertise.id);



                                                                          return ExpertiseItem(
                                                                            expertise:
                                                                                expertise,
                                                                          );
                                                                        }),

                                                              /// Edit Expertise List

                                                              if (isExpEdit)
                                                                BlocBuilder<
                                                                    ExpertiseBloc,
                                                                    ExpertiseState>(
                                                                  builder:
                                                                      (context,
                                                                          state) {
                                                                    if (state
                                                                        is ExpertiseLoaded) {
                                                                      final expertises =
                                                                          state
                                                                              .expertises;

                                                                      return SizedBox(
                                                                        height: context.height *
                                                                            0.7,
                                                                        child: ListView
                                                                            .builder(
                                                                          shrinkWrap:
                                                                              true,
                                                                          physics:
                                                                              const AlwaysScrollableScrollPhysics(),
                                                                          scrollDirection:
                                                                              Axis.vertical,
                                                                          itemCount:
                                                                              expertises.length,
                                                                          itemBuilder:
                                                                              (context, index) {
                                                                            final expertise =
                                                                                expertises[index];

                                                                            return EditExpertiseItem(
                                                                              expertise: expertise,
                                                                              isSelected: selectedExpertiseIds.contains(expertise.id),
                                                                              onSelected: (isSelected) {
                                                                                // setState(() {
                                                                                  if (isSelected) {
                                                                                    selectedExpertiseIds.add(expertise.id);

                                                                                  } else {
                                                                                    selectedExpertiseIds.remove(expertise.id);

                                                                                  }
                                                                               // });
                                                                              },
                                                                            );
                                                                          },
                                                                        ),
                                                                      );
                                                                    } else {
                                                                      return const SizedBox
                                                                          .shrink();
                                                                    }
                                                                  },
                                                                ),

                                                              SizedBox(
                                                                height: 20.h,
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                if (isExpEdit)
                  Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                    child: SizedBox(
                      width: context.width,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(100.r),
                            side: BorderSide(
                              color: AppColors.primary5Colour,
                              // Change this to your desired border color
                              width: 1.w, // Adjust the width of the border
                            ),
                          ),
                          backgroundColor: AppColors.primary5Colour,
                          padding: EdgeInsets.fromLTRB(
                              25.5.w, 12.5.h, 25.5.w, 12.5.h),
                        ),
                        onPressed: () {
                          setState(() {
                            isExpEdit = !isExpEdit;
                            updateExpertiseFromProfile();
                          });
                        },
                        child: Text(
                          AppTexts.save,
                          style: AppTextStyles.nunito14w800.white1,
                        ),
                      ),
                    ),
                  ),
              ],
            );
          } else {
            return const SizedBox.shrink();
          }
        },
      ),
    );
  }
}
