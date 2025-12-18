import 'dart:io';
import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/profile/domain/entities/profile_entity.dart';
import 'package:app_madarin_3081_staff/feature/profile/presentation/blocs/profile/profile_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../../../common/blocs/permission/permission_bloc.dart';
import '../../../../common/enums/pending_image_action.dart';
import '../../../../common/widgets/custom_pick_image_dialog.dart';
import '../../../../gen/assets.gen.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key, required this.profile});

  final ProfileEntity profile;

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameCtrl;
  late final TextEditingController _emailCtrl;
  late final TextEditingController _phoneCtrl;
  late final TextEditingController _educationCtrl;
  late final TextEditingController _experienceCtrl;

  late final FocusNode _nameFocus;
  late final FocusNode _emailFocus;
  late final FocusNode _phoneFocus;
  late final FocusNode _educationFocus;
  late final FocusNode _experienceFocus;

  late final ValueNotifier<bool> _isChanged;
  String? _avatarUrl;
  File? _pickedImage;
  late final String _initialPhone;
  PendingImageAction? _pendingImageAction;
  late final PermissionBloc _permissionBloc;

  @override
  void initState() {
    super.initState();
    _permissionBloc = sl<PermissionBloc>();
    _initialPhone = widget.profile.phone ?? '';

    _nameCtrl = TextEditingController(text: widget.profile.fullname ?? '');
    _emailCtrl = TextEditingController(text: widget.profile.email ?? '');
    _phoneCtrl = TextEditingController(
      text: _initialPhone.isNotEmpty
          ? FormatterService.phoneFormatter.maskText(_initialPhone)
          : '',
    );
    _educationCtrl =
        TextEditingController(text: widget.profile.education ?? '');
    _experienceCtrl =
        TextEditingController(text: widget.profile.experience ?? '');
    _avatarUrl = widget.profile.avatar;

    _nameFocus = FocusNode();
    _emailFocus = FocusNode();
    _phoneFocus = FocusNode();
    _educationFocus = FocusNode();
    _experienceFocus = FocusNode();

    _isChanged = ValueNotifier(false);

    for (var ctrl in [
      _nameCtrl,
      _emailCtrl,
      _phoneCtrl,
      _educationCtrl,
      _experienceCtrl
    ]) {
      ctrl.addListener(_checkChanged);
    }
  }

  void _checkChanged() {
    final changed = _nameCtrl.text != (widget.profile.fullname ?? '') ||
        _emailCtrl.text != (widget.profile.email ?? '') ||
        _phoneCtrl.text !=
            (_initialPhone.isNotEmpty
                ? FormatterService.phoneFormatter.maskText(_initialPhone)
                : '') ||
        _educationCtrl.text != (widget.profile.education ?? '') ||
        _experienceCtrl.text != (widget.profile.experience ?? '');
    if (_isChanged.value != changed) {
      _isChanged.value = changed;
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _educationCtrl.dispose();
    _experienceCtrl.dispose();

    _nameFocus.dispose();
    _emailFocus.dispose();
    _phoneFocus.dispose();
    _educationFocus.dispose();
    _experienceFocus.dispose();

    _isChanged.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isKeyboardVisible = MediaQuery.of(context).viewInsets.bottom > 0;

    return MultiBlocProvider(
      providers: [
        BlocProvider.value(
          value: sl<ProfileBloc>(),
        ),
        BlocProvider.value(
          value: _permissionBloc,
        ),
      ],
      child: BlocListener<PermissionBloc, PermissionState>(
        listener: _onPermissionChanged,
        child: BlocListener<ProfileBloc, ProfileState>(
          listener: _onListenToTheEventWhenUpdate,
          child: Scaffold(
            appBar: CustomAppbar(
              title: Text(
                'Thông tin cá nhân',
                style: Theme.of(context)
                    .textTheme
                    .bodyLarge!
                    .copyWith(color: Colors.black, fontWeight: FontWeight.w600),
              ),
            ),
            body: SafeArea(
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      padding: EdgeInsets.symmetric(
                          horizontal: 16.w, vertical: 24.h),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          spacing: 16.h,
                          children: [
                            Column(
                              spacing: 2.h,
                              children: [
                                SizedBox(
                                  height: 96.h,
                                  width: 96.w,
                                  child: Stack(
                                    children: [
                                      ClipOval(
                                        child: _pickedImage != null
                                            ? Image.file(
                                                _pickedImage!,
                                                height: 96.h,
                                                width: 96.w,
                                                fit: BoxFit.cover,
                                              )
                                            : CustomCachedImage(
                                                imagePath: (_avatarUrl !=
                                                            null &&
                                                        _avatarUrl!.isNotEmpty)
                                                    ? _avatarUrl!
                                                    : Assets.images
                                                        .defaultAvatar.path,
                                                height: 96.h,
                                                width: 96.w,
                                                fit: BoxFit.cover,
                                              ),
                                      ),
                                      Positioned(
                                          bottom: 0.h,
                                          right: 0.w,
                                          child: GestureDetector(
                                            onTap: () {
                                              showModalBottomSheet(
                                                context: context,
                                                backgroundColor: Colors.white,
                                                isScrollControlled: false,
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.vertical(
                                                          top: Radius.circular(
                                                              16)),
                                                ),
                                                builder: (_) {
                                                  return CustomPickImageDialog(
                                                    onPickFromLibrary: () async {
                                                      Navigator.pop(context);
                                                      _pendingImageAction = PendingImageAction.gallery;

                                                      final status = await Permission.camera.status;
                                                      if (status.isGranted) {
                                                        _pickFromLibrary();
                                                        _pendingImageAction = null;
                                                      } else {
                                                        _permissionBloc.add(RequestPermissions());
                                                      }
                                                    },

                                                    onTakenFromCamera: () async {
                                                      Navigator.pop(context);
                                                      _pendingImageAction = PendingImageAction.camera;

                                                      final status = await Permission.camera.status;
                                                      if (status.isGranted) {
                                                        _takeFromCamera();
                                                        _pendingImageAction = null;
                                                      } else {
                                                        _permissionBloc.add(RequestPermissions());
                                                      }
                                                    },
                                                  );
                                                },
                                              );
                                            },
                                            child: Container(
                                              width: 28.w,
                                              height: 28.h,
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                color: Brands
                                                    .brandsPrimaryCoralRed,
                                              ),
                                              child: Icon(
                                                Icons.edit,
                                                color: Backgrounds
                                                    .backgroundsPrimary,
                                                size: 20.sp,
                                              ),
                                            ),
                                          ))
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(
                              height: 8.h,
                            ),
                            CustomInputField(
                              controller: _nameCtrl,
                              hintText: 'Nhập họ và tên',
                              focusNode: _nameFocus,
                              validator: InputValidators.validateFullName,
                            ),
                            Row(
                              spacing: 12.w,
                              children: [
                                Expanded(
                                  child: CustomInputField(
                                    controller: _emailCtrl,
                                    readOnly: true,
                                    hintText: 'Nhập email',
                                    focusNode: _emailFocus,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleLarge!
                                        .copyWith(
                                            fontSize: 17.sp,
                                            color: Texts.textsTertiary),
                                  ),
                                ),
                                CustomAdaptiveButton(
                                  width: 66.w,
                                  onPressed: () {
                                    context.push(
                                      '/profile/edit-profile/change-email',
                                      extra: {
                                        'onContinue':
                                            (BuildContext ctx, String email) {
                                          ctx.push(
                                            '/profile/edit-profile/change-email-otp',
                                            extra: {
                                              'email': email,
                                              'onEmailChanged':
                                                  (String newEmail) {
                                                _emailCtrl.text = newEmail;
                                                _isChanged.value = true;
                                              }
                                            },
                                          );
                                        },
                                      },
                                    );
                                  },
                                  text: 'Đổi',
                                ),
                              ],
                            ),
                            CustomInputField(
                                controller: _phoneCtrl,
                                hintText: 'Nhập số điện thoại',
                                keyboardType: TextInputType.phone,
                                validator: InputValidators.validatePhone,
                                inputFormatters: [
                                  FormatterService.phoneFormatter
                                ],
                                focusNode: _phoneFocus),
                            CustomInputField(
                              controller: _educationCtrl,
                              hintText: 'Nhập học vấn',
                              focusNode: _educationFocus,
                              maxLines: null,
                            ),
                            CustomInputField(
                              controller: _experienceCtrl,
                              hintText: 'Nhập kinh nghiệm',
                              focusNode: _experienceFocus,
                              maxLines: null,
                            ),
                            SizedBox(height: 16.h),
                          ],
                        ),
                      ),
                    ),
                  ),
                  // Nút lưu cố định dưới cùng
                  ValueListenableBuilder<bool>(
                    valueListenable: _isChanged,
                    builder: (context, isChanged, _) {
                      return Visibility(
                          visible: !isKeyboardVisible,
                          child: Container(
                            decoration: BoxDecoration(
                              border: Border(
                                  top: BorderSide(
                                      color: Miscellaneous
                                          .miscellaneousGeneralsBorder,
                                      width: 0.6.w)),
                            ),
                            padding: EdgeInsets.all(16.w),
                            child: GestureDetector(
                              onTap: isChanged
                                  ? () {
                                      if (_formKey.currentState!.validate()) {
                                        FocusScope.of(context).unfocus();

                                        context.read<ProfileBloc>().add(
                                              ProfileEvent.updateProfile(
                                                avatar: _pickedImage,
                                                oldAvatar: _avatarUrl,
                                                fullname: _nameCtrl.text.trim(),
                                                phone: FormatterService
                                                    .phoneFormatter
                                                    .unmaskText(
                                                        _phoneCtrl.text),
                                                education:
                                                    _educationCtrl.text.trim(),
                                                experience:
                                                    _experienceCtrl.text.trim(),
                                              ),
                                            );

                                        showLoading(context);
                                      }
                                    }
                                  : null,
                              child: Container(
                                decoration: BoxDecoration(
                                  color: isChanged
                                      ? Buttons.buttonsPrimaryFill
                                      : Buttons.buttonsDisabledFill,
                                  borderRadius: BorderRadius.circular(12.r),
                                ),
                                height: 50.h,
                                width: 361.w,
                                child: Center(
                                  child: Text(
                                    'Lưu',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium!
                                        .copyWith(
                                          color: isChanged
                                              ? Buttons.buttonsPrimaryLabel
                                              : Texts.textsTertiary,
                                          fontSize: 17.sp,
                                        ),
                                  ),
                                ),
                              ),
                            ),
                          ));
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _pickFromLibrary() async {
    try {
      final picker = ImagePicker();
      final XFile? image = await picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
      );

      if (image == null) {
        debugPrint("[_pickFromLibrary] user canceled picking image");
        return;
      }
      setState(() {
        _pickedImage = File(image.path);
        _isChanged.value = true;
      });
    } catch (e) {
      if (!mounted) return;

      showAppSnackbar(
        context,
        content: "Không thể chọn ảnh",
        snackbarType: SnackbarType.error,
      );
    }
  }

  Future<void> _takeFromCamera() async {
    try {
      debugPrint("[_takeFromCamera] called");
      final picker = ImagePicker();
      final XFile? image = await picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 85,
      );

      if (image == null) {
        debugPrint("[_takeFromCamera] user canceled taking photo");
        return;
      }

      setState(() {
        _pickedImage = File(image.path);
        _isChanged.value = true;
      });
    } catch (e) {
      if (!mounted) return;

      showAppSnackbar(
        context,
        content: "Không thể chụp ảnh",
        snackbarType: SnackbarType.error,
      );
    }
  }


  void _onListenToTheEventWhenUpdate(BuildContext context, ProfileState state) {
    final service = sl<MultiLoadingStateService>();
    final dialogBloc = sl<DialogObserverBloc>();
    if (state.failure != null) {
      service.fireError();
      Future.delayed(const Duration(seconds: 2), () {
        if (!context.mounted) return;
        if (dialogBloc.state.isDialogOpen) context.pop();
        showAppDialog(
          context,
          title: 'Thông báo',
          content: 'cập nhật không thành công',
          type: DialogType.ok,
          confirmText: 'Đồng ý',
        );
      });
    } else if (state.updateSuccess) {
      if (context.mounted) {
        if (dialogBloc.state.isDialogOpen) context.pop();
      }
      showAppDialog(
        context,
        title: 'Thông báo',
        content: 'Cập nhật thành công',
        type: DialogType.ok,
        confirmText: 'Đồng ý',
        onConfirm: () {
          context.pop(true);
        },
      );
    }
  }

  void showLoading(BuildContext context,
      {String rivePath = 'assets/rive_animations/multi_loading_state.riv'}) {
    final service = sl<MultiLoadingStateService>();
    showAppLoading(
      context,
      riveAnimationPath: rivePath,
      onInit: service.init,
    );
  }

  void _onPermissionChanged(BuildContext context, PermissionState state) {
    state.whenOrNull(
      granted: () {
        if (_pendingImageAction == PendingImageAction.gallery) {
          _pickFromLibrary();
        } else if (_pendingImageAction == PendingImageAction.camera) {
          _takeFromCamera();
        }
        _pendingImageAction = null;
      },
      denied: () {
        _permissionBloc.add(RequestPermissions());
      },
      permanentlyDenied: () {
        showAppDialog(
          context,
          title: 'Cần cấp quyền',
          content: 'Vui lòng vào Cài đặt để cấp quyền Camera / Ảnh',
          type: DialogType.ok,
          onConfirm: () {
            _permissionBloc.add(OpenAppSettings());
          },
        );
      },
    );
  }
}
