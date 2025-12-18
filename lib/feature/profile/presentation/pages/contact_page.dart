import 'package:app_madarin_3081_staff/feature/profile/presentation/blocs/setting/setting_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:geocoding/geocoding.dart';
import 'package:latlong2/latlong.dart' as osm;
import '../../../../core/utils/util_methods.dart';
import '../../../../gen/assets.gen.dart';
import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/profile/presentation/pages/widget/contact/contact_item.dart';

class ContactPage extends StatefulWidget {
  const ContactPage({super.key});

  @override
  State<ContactPage> createState() => _ContactPageState();
}

class _ContactPageState extends State<ContactPage> {
  osm.LatLng? position;
  bool hasError = false;

  late final SettingBloc _settingBloc;
  bool _hasLoadedPosition = false;
  final MapController _mapController = MapController();

  @override
  void initState() {
    super.initState();
    _settingBloc = sl<SettingBloc>();
    position = null;
    hasError = false;
    _settingBloc.add(SettingEvent.getSetting());
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _settingBloc,
      child: BlocListener<SettingBloc, SettingState>(
        listener: (context, state) {
          _onListenerWhenLoadContact(context, state);
          if (state.address != null && !_hasLoadedPosition) {
            _hasLoadedPosition = true;
            _loadPosition(state.address);
          }
        },
        child: UnfocusWidget(
          child: Scaffold(
              appBar: CustomAppbar(title: Text('Liên lạc')),
              body: BlocBuilder<SettingBloc, SettingState>(
                builder: (context, state) {
                  return Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                    child: ListView(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: 16.h,
                          children: [
                            // Logo + welcome text
                            CustomShimmer(
                              isLoading: state.isLoading,
                              child: Column(
                                spacing: 24.h,
                                children: [
                                  Column(
                                    spacing: 8.h,
                                    children: [
                                      // Nếu có siteLogo, hiển thị từ network, nếu null thì fallback asset
                                      state.siteLogo != null
                                          ? CustomCachedImage(
                                              imagePath:
                                                  '${ApiConsts.imageUrl}${state.siteLogo}',
                                              width: 132.w,
                                              height: 132.h,
                                              fit: BoxFit.cover,
                                            )
                                          : Image.asset(
                                              Assets.images.logo.path,
                                              width: 132.w,
                                              height: 132.h,
                                              fit: BoxFit.cover,
                                            ),
                                      Text.rich(
                                        TextSpan(
                                          text: 'Chào mừng đến với ',
                                          style: TextStyle(
                                            fontSize: 20.sp,
                                            color: Texts.textsPrimary,
                                            fontWeight: FontWeight.w600,
                                          ),
                                          children: [
                                            TextSpan(
                                              text: 'Mandarina',
                                              style: TextStyle(
                                                fontSize: 20.sp,
                                                color: Brands
                                                    .brandsPrimaryCoralRed,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  // Contact items
                                  Column(
                                    children: [
                                      ContactItem(
                                        leadingIcon: Icon(
                                          Icons.email,
                                          size: 24.sp,
                                          color: Brands.brandsPrimaryCoralRed,
                                        ),
                                        title: state.emailName ?? 'Email',
                                        onTap: () {
                                          if (state.email != null) {
                                            openEmailApp(
                                              context,
                                              email: state.email!,
                                            );
                                          }
                                        },
                                      ),
                                      ContactItem(
                                        leadingIcon: Icon(
                                          Icons.phone,
                                          size: 24.sp,
                                          color: Brands.brandsPrimaryCoralRed,
                                        ),
                                        title: state.hotlineName ??
                                            'Số điện thoại',
                                        onTap: () {
                                          if (state.hotline != null) {
                                            openPhoneApp(
                                              context,
                                              phone: state.hotline!,
                                            );
                                          }
                                        },
                                      ),
                                      ContactItem(
                                        leadingIcon: Text(
                                          'Zalo',
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyMedium!
                                              .copyWith(
                                                fontSize: 12.sp,
                                                fontWeight: FontWeight.w600,
                                                color: Color(0XFF0068FF),
                                              ),
                                        ),
                                        title: state.zaloName ?? 'Zalo',
                                        onTap: () {
                                          if (state.zalo != null) {
                                            openZalo(
                                              context,
                                              phone: state.zalo!,
                                            );
                                          }
                                        },
                                      ),
                                      ContactItem(
                                        leadingIcon: Icon(
                                          Icons.facebook,
                                          size: 24.sp,
                                          color: Color(0XFF0068FF),
                                        ),
                                        title: state.facebookName ?? 'Facebook',
                                        onTap: () {
                                          if (state.facebook != null) {
                                            openFacebook(
                                              context,
                                              pageIdOrUrl: state.facebook!,
                                            );
                                          }
                                        },
                                      ),
                                      ContactItem(
                                        leadingIcon: FaIcon(
                                          FontAwesomeIcons.instagram,
                                          color: Color(0XFFFF0069),
                                          size: 24.sp,
                                        ),
                                        title:
                                            state.instagramName ?? 'Instagram',
                                        onTap: () {
                                          if (state.instagram != null) {
                                            openInstagram(
                                              context,
                                              username: state.instagram!,
                                            );
                                          }
                                        },
                                      ),
                                    ],
                                  )
                                ],
                              ),
                            ),
                            // Address
                            CustomShimmer(
                              isLoading: state.isLoading,
                              child: Text.rich(
                                TextSpan(
                                  text: 'Địa chỉ: ',
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium!
                                      .copyWith(fontWeight: FontWeight.w600),
                                  children: [
                                    TextSpan(
                                      text: state.address ?? '',
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(
                              width: double.infinity,
                              height: 270.h,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12.r),
                                child: state.isLoading
                                    ? CustomShimmer(
                                        isLoading: true,
                                        child: Container(
                                          color: Colors.grey.shade300,
                                        ),
                                      )
                                    : hasError || position == null
                                        ? Image.asset(
                                            Assets.images.baseMap.path,
                                            fit: BoxFit.cover,
                                          )
                                        : FlutterMap(
                                            mapController: _mapController,
                                            options: MapOptions(
                                              initialCenter: position ??
                                                  osm.LatLng(10.7769, 106.7009),
                                              initialZoom: 15,
                                              interactionOptions:
                                                  const InteractionOptions(
                                                flags: InteractiveFlag.none,
                                              ),
                                              onTap: (_, __) {
                                                final address =
                                                    _settingBloc.state.address;
                                                if (address != null &&
                                                    address.isNotEmpty) {
                                                  openGoogleMap(context,
                                                      address: address);
                                                }
                                              },
                                            ),
                                            children: [
                                              TileLayer(
                                                urlTemplate:
                                                    'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                                                userAgentPackageName:
                                                    'com.mandarina.staff',
                                              ),
                                              MarkerLayer(
                                                markers: [
                                                  Marker(
                                                    point: position!,
                                                    width: 40,
                                                    height: 40,
                                                    child: const Icon(
                                                      Icons.location_pin,
                                                      color: Colors.red,
                                                      size: 40,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                              ),
                            )
                          ],
                        )
                      ],
                    ),
                  );
                },
              )),
        ),
      ),
    );
  }

  Future<void> _loadPosition(String? address) async {
    if (address == null || address.isEmpty) {
      setState(() {
        hasError = true;
      });
      return;
    }

    try {
      List<Location> locations = await locationFromAddress(address);
      if (locations.isNotEmpty) {
        final newPosition =
            osm.LatLng(locations.first.latitude, locations.first.longitude);

        setState(() {
          position = newPosition;
          hasError = false;
        });
      } else {
        setState(() {
          hasError = true;
        });
      }
    } catch (e) {
      setState(() {
        hasError = true;
      });
    }
  }

  void _onListenerWhenLoadContact(BuildContext context, SettingState state) {
    if (state.failure != null) {
      if (context.mounted) {
        if (sl<DialogObserverBloc>().state.isDialogOpen) {
          context.pop();
        }
        showAppToast(
          context,
          content: state.failure!.err,
        );
      }
    } else if (state.hotline != null && state.email != null) {
      if (context.mounted) {
        if (sl<DialogObserverBloc>().state.isDialogOpen) {
          context.pop();
        }
      }
    }
  }
}
