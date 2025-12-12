import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../gen/assets.gen.dart';
import '../blocs/profile/profile_bloc.dart';

class ChangeEmailPage extends StatefulWidget {
  const ChangeEmailPage({super.key, required this.onContinue});

  final void Function(BuildContext context, String emai) onContinue;

  @override
  State<ChangeEmailPage> createState() => _ChangeEmailPageState();
}

class _ChangeEmailPageState extends State<ChangeEmailPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailCon = TextEditingController();
  final _emailNode = FocusNode();
  late final ProfileBloc _profileBloc;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _profileBloc = sl<ProfileBloc>();
  }

  @override
  void dispose() {
    _emailCon.dispose();
    _emailNode.dispose();
    super.dispose();
  }

  void _unFocus(BuildContext context) => FocusScope.of(context).unfocus();

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _profileBloc,
      child: BlocListener<ProfileBloc, ProfileState>(
        listener: _onListenToTheEventWhenChangeEmail,
        child: UnfocusWidget(
          child: Scaffold(
            appBar: CustomAppbar(title: const Text('Đổi email')),
            body: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
              child: Form(
                key: _formKey,
                child: Column(
                  spacing: 16.h,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(vertical: 16.h),
                      height: 212.h,
                      child: Center(
                        child: Image.asset(
                          Assets.images.changeEmail.path,
                          width: 223.w,
                          height: 180.h,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),

                    /// Input
                    Column(
                      spacing: 4.h,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomInputField(
                          focusNode: _emailNode,
                          controller: _emailCon,
                          hintText: 'Nhập email mới',
                          validator: InputValidators.validateEmail,
                        ),
                        Padding(
                          padding: EdgeInsets.only(left: 16.w),
                          child: Text(
                            'Thay đổi email sẽ cần đăng nhập lại',
                            style:
                                Theme.of(context).textTheme.bodySmall!.copyWith(
                                      color: Texts.textsSecondary,
                                    ),
                          ),
                        ),
                      ],
                    ),

                    /// Button
                    CustomAdaptiveButton(
                      width: 361.w,
                      text: "Tiếp tục",
                      onPressed: () {
                        _unFocus(context);
                        if (_formKey.currentState!.validate()) {
                          final email = _emailCon.text.trim();
                          _profileBloc.add(ChangeEmail(email: email));
                        }
                      },
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _onListenToTheEventWhenChangeEmail(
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
          content: state.failure!.err,
          type: DialogType.ok,
          confirmText: 'Đồng ý',
        );
      });
    }

    if (state.changeEmailSuccess) {
      sl<MultiLoadingStateService>().fireCheck();
      Future.delayed(const Duration(seconds: 2), () {
        if (!context.mounted) return;
        if (sl<DialogObserverBloc>().state.isDialogOpen) context.pop();
        final email = _emailCon.text.trim();
        widget.onContinue(context, email);
      });
    }
  }
}
