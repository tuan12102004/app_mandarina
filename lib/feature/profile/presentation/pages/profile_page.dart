import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/profile/presentation/blocs/profile/profile_bloc.dart';
import 'package:app_madarin_3081_staff/feature/profile/presentation/ui_models/options_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../gen/assets.gen.dart';
import '../ui_models/option_data.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage>
    with AutomaticKeepAliveClientMixin {
  late final ProfileBloc _profileBloc;

  @override
  void initState() {
    super.initState();
    _profileBloc = sl<ProfileBloc>();
    _profileBloc.add(ProfileEvent.getProfile());
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return BlocProvider.value(
      value: _profileBloc,
      child: BlocBuilder<ProfileBloc, ProfileState>(
        builder: (context, state) {
          final isLoading = state.isLoading || state.profile == null;
          final phone = state.profile?.phone;

          return BackgroundAuth(
            avatarType: AuthAvatarType.userAvatar,
            imageUrl: state.profile?.avatar?.isNotEmpty == true
                ? state.profile!.avatar!
                : Assets.images.defaultAvatar.path,
            child: RefreshIndicator(
              onRefresh: () async {
                _profileBloc.add(ProfileEvent.getProfile());
                await Future.delayed(Duration(milliseconds: 500));
              },
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Column(
                  children: [
                    // Fullname
                    CustomShimmer(
                      isLoading: isLoading,
                      child: Text(
                        state.profile?.fullname ?? "Loading...",
                        style: Theme.of(context)
                            .textTheme
                            .titleLarge
                            ?.copyWith(fontWeight: FontWeight.w600),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 24.h),
                      child: Column(
                        spacing: 24.h,
                        children: [
                          CustomShimmer(
                            isLoading: isLoading,
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                border: Border.all(
                                    width: .5.w,
                                    color: Buttons.buttonsPrimaryFill),
                                borderRadius: BorderRadius.circular(12.r),
                              ),
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 16.w, vertical: 6.h),
                                child: Column(
                                  spacing: 12.h,
                                  children: [
                                    Padding(
                                      padding:
                                          EdgeInsets.symmetric(vertical: 8.h),
                                      child: Row(spacing: 12.w, children: [
                                        Icon(Icons.phone_outlined,
                                            size: 24.sp,
                                            color: Buttons.buttonsPrimaryFill),
                                        Text(
                                          phone != null && phone.isNotEmpty
                                              ? FormatterService.phoneFormatter
                                                  .maskText(phone)
                                              : "",
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleMedium,
                                        ),
                                      ]),
                                    ),
                                    Divider(
                                      height: 1.h,
                                      thickness: .5.w,
                                      color: Miscellaneous
                                          .miscellaneousGeneralsBorder,
                                    ),
                                    Padding(
                                      padding:
                                          EdgeInsets.symmetric(vertical: 8.h),
                                      child: Row(spacing: 12.w, children: [
                                        Icon(Icons.mail_outline,
                                            color: Buttons.buttonsPrimaryFill,
                                            size: 24.sp),
                                        Text(state.profile?.email ?? "",
                                            style: Theme.of(context)
                                                .textTheme
                                                .titleMedium),
                                      ]),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),

                          // Options List
                          if (!isLoading && state.profile != null)
                            OptionsList(
                              options: getProfileOptions(context, [],
                                  profile: state.profile!),
                            )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}
