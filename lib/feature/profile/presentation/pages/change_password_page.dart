import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/feature/profile/presentation/blocs/profile/profile_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../common/widgets/custom_label_with_input.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/services/multi_loading_state_service.dart';
import '../../../../core/utils/input_validators.dart';
import '../../../../core/utils/show_app_dialog.dart';
import '../../../../core/utils/show_app_loading.dart';

class ChangePasswordPage extends StatefulWidget {
  const ChangePasswordPage({super.key});

  @override
  State<ChangePasswordPage> createState() => _ChangePasswordPageState();
}

class _ChangePasswordPageState extends State<ChangePasswordPage> {
  final _formKey = GlobalKey<FormState>();

  final _password = TextEditingController();
  final _newPassword = TextEditingController();
  final _confirmPassword = TextEditingController();

  late final FocusNode _passwordFocus;
  late final FocusNode _newPasswordFocus;
  late final FocusNode _confirmPasswordFocus;

  late final ValueNotifier<bool> _isChanged;
  late bool _isShowEye = true;
  late bool _isShowEye1 = true;
  late bool _isShowEye2 = true;

  late final ProfileBloc _profileBloc;

  @override
  void initState() {
    super.initState();
    _profileBloc = sl<ProfileBloc>();

    _passwordFocus = FocusNode();
    _newPasswordFocus = FocusNode();
    _confirmPasswordFocus = FocusNode();
    _isChanged = ValueNotifier(false);

    for (var ctrl in [_password, _newPassword, _confirmPassword]) {
      ctrl.addListener(_checkChanged);
    }
  }

  void _checkChanged() {
    final allFilled = _password.text.isNotEmpty &&
        _newPassword.text.isNotEmpty &&
        _confirmPassword.text.isNotEmpty;
    _isChanged.value = allFilled;
  }

  @override
  void dispose() {
    _password.dispose();
    _newPassword.dispose();
    _confirmPassword.dispose();

    _passwordFocus.dispose();
    _newPasswordFocus.dispose();
    _confirmPasswordFocus.dispose();

    _isChanged.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isKeyboardVisible = MediaQuery.of(context).viewInsets.bottom > 0;

    return BlocProvider.value(
      value: _profileBloc,
      child: BlocListener<ProfileBloc, ProfileState>(
        listener: _onListenToTheEventWhenChangePassword,
        child: Scaffold(
          appBar: CustomAppbar(
            title: Text(
              'Đổi mật khẩu',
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
                    padding:
                        EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        spacing: 32.h,
                        children: [
                          CustomLabelWithInput(
                            label: 'Mật khẩu hiện tại của bạn',
                            input: CustomInputField(
                              controller: _password,
                              hintText: 'Mật khẩu hiện tại của bạn',
                              validator: InputValidators.validatePassword,
                              focusNode: _passwordFocus,
                              obscureText: _isShowEye ? true : false,
                              suffixIcon: IconButton(
                                  onPressed: () {
                                    setState(() {
                                      _isShowEye = !_isShowEye;
                                    });
                                  },
                                  icon: _isShowEye
                                      ? Icon(Icons.visibility_off,
                                          color: Texts.textsSecondary)
                                      : Icon(Icons.visibility,
                                          color: Texts.textsSecondary)),
                              onEditingComplete: () => FocusScope.of(
                                context,
                              ).requestFocus(_newPasswordFocus),
                            ),
                          ),
                          CustomLabelWithInput(
                            label: 'Mật khẩu mới',
                            input: CustomInputField(
                              hintText: 'Mật khẩu mới của bạn',
                              controller: _newPassword,
                              focusNode: _newPasswordFocus,
                              obscureText: _isShowEye1 ? true : false,
                              onEditingComplete: () => FocusScope.of(
                                context,
                              ).requestFocus(_confirmPasswordFocus),
                              suffixIcon: GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      _isShowEye1 = !_isShowEye1;
                                    });
                                  },
                                  child: _isShowEye1
                                      ? Icon(
                                          Icons.visibility_off,
                                          color: Texts.textsSecondary,
                                        )
                                      : Icon(Icons.visibility,
                                          color: Texts.textsSecondary)),
                              validator: InputValidators.validatePassword,
                            ),
                          ),
                          CustomLabelWithInput(
                            label: 'Xác nhận lại mật khẩu',
                            input: CustomInputField(
                              hintText: 'Nhập lại mật khẩu mới',
                              controller: _confirmPassword,
                              focusNode: _confirmPasswordFocus,
                              obscureText: _isShowEye2 ? true : false,
                              suffixIcon: GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      _isShowEye2 = !_isShowEye2;
                                    });
                                  },
                                  child: _isShowEye2
                                      ? Icon(Icons.visibility_off,
                                          color: Texts.textsSecondary)
                                      : Icon(Icons.visibility,
                                          color: Texts.textsSecondary)),
                              validator: (value) =>
                                  InputValidators.validateConfirmPassword(_newPassword.text, value),
                            ),
                          ),
                          SizedBox(height: 16.h),
                        ],
                      ),
                    ),
                  ),
                ),
                ValueListenableBuilder<bool>(
                  valueListenable: _isChanged,
                  builder: (context, isChanged, _) {
                    return Visibility(
                      visible: !isKeyboardVisible,
                      child: Container(
                          decoration: BoxDecoration(
                            border: Border(
                              top: BorderSide(
                                color:
                                    Miscellaneous.miscellaneousGeneralsBorder,
                                width: 0.6.w,
                              ),
                            ),
                          ),
                          padding: EdgeInsets.all(16.w),
                          child: GestureDetector(
                            onTap: _isChanged.value
                                ? () {
                                    FocusScope.of(context).unfocus();
                                    if (_newPassword.text !=
                                        _confirmPassword.text) {
                                      _formKey.currentState!.validate();
                                      _isChanged.value = false;
                                      return;
                                    }

                                    if (_formKey.currentState!.validate()) {
                                      _profileBloc.add(
                                          ProfileEvent.changePassword(
                                              oldPassword:
                                                  _password.text.trim(),
                                              newPassword:
                                                  _newPassword.text.trim(),
                                              passwordConfirm: _confirmPassword
                                                  .text
                                                  .trim()));
                                    }
                                  }
                                : null,
                            child: Container(
                              decoration: BoxDecoration(
                                color: _isChanged.value
                                    ? Buttons.buttonsPrimaryFill
                                    : Buttons.buttonsDisabledFill,
                                borderRadius: BorderRadius.circular(12.r),
                              ),
                              height: 50.h,
                              width: double.infinity,
                              child: Center(
                                child: Text(
                                  'Cập nhật',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium!
                                      .copyWith(
                                        color: _isChanged.value
                                            ? Buttons.buttonsPrimaryLabel
                                            : Texts.textsTertiary,
                                        fontSize: 17.sp,
                                      ),
                                ),
                              ),
                            ),
                          )),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _onListenToTheEventWhenChangePassword(
      BuildContext context, ProfileState state) {
    if (state.isLoading) {
      showAppLoading(
        context,
        riveAnimationPath: 'assets/rive_animations/multi_loading_state.riv',
        onInit: sl<MultiLoadingStateService>().init,
      );
    }

    if (state.failure != null) {
      sl<MultiLoadingStateService>().fireError();
      Future.delayed(const Duration(seconds: 2), () {
        if (!context.mounted) return;
        if (sl<DialogObserverBloc>().state.isDialogOpen) context.pop();
        showAppDialog(
          context,
          title: 'Thông báo',
          content: 'Mật khẩu hiện tại không đúng',
          type: DialogType.ok,
          confirmText: 'Đồng ý',
        );
      });
    }

    if (state.changePasswordSuccess) {
      sl<MultiLoadingStateService>().fireCheck();
      Future.delayed(const Duration(seconds: 2), () {
        if (!context.mounted) return;
        if (sl<DialogObserverBloc>().state.isDialogOpen) context.pop();
        showAppDialog(
          context,
          title: 'Thông báo',
          content: "Đổi mật khẩu thành công",
          type: DialogType.ok,
          confirmText: 'Đồng ý',
          onConfirm: () {
            context.pop();
          },
        );
      });
    }
  }
}
