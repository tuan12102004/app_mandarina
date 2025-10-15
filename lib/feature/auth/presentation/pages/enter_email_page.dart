import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/auth/presentation/auth_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class EnterEmailPage extends StatefulWidget {
  const EnterEmailPage({super.key});

  @override
  State<EnterEmailPage> createState() => _EnterEmailPageState();
}

class _EnterEmailPageState extends State<EnterEmailPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailCon = TextEditingController();
  final _emailNode = FocusNode();

  @override
  void dispose() {
    _formKey.currentState?.dispose();
    _emailCon.dispose();
    _emailNode.dispose();
    super.dispose();
  }

  // Unfocus
  void _unFocus(BuildContext context) => FocusScope.of(context).unfocus();

  void _onEnterEmail(BuildContext context) {
    if (_formKey.currentState?.validate() == true) {
      _unFocus(context);
      final String enteredEmail = _emailCon.text.trim();

      final List<String> existingEmails = [
        'test@gmail.com',
        'admin@app.com',
        'user@example.com',
      ];

      if (existingEmails.contains(enteredEmail)) {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (BuildContext context) {
            return const Center(child: CircularProgressIndicator());
          },
        );

        Future.delayed(const Duration(seconds: 1), () {
          if (context.mounted) {
            Navigator.of(context).pop();
            context.push(
              '/auth/enter-otp',
              extra: enteredEmail,
            );
          }
        });
      } else {
        showAppDialog(
          context,
          title: "Thông báo",
          content: "Email này không tồn tại trong hệ thống. Vui lòng thử lại.",
          type: DialogType.ok,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return UnfocusWidget(
      child: BackgroundAuth(
        appBar: CustomAuthAppbar(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              'Quên mật khẩu',
              style: Theme.of(context)
                  .textTheme
                  .headlineMedium!
                  .copyWith(
                    fontWeight: FontWeight.w700,
                  ),
            ),
            SizedBox(
              height: 40.h,
            ),
            Text(
              'Nhập email để nhận mã OTP',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium!.copyWith(
                  fontWeight: FontWeight.w600),
            ),
            SizedBox(
              height: 16.h,
            ),
            EnterEmailForm(
              formKey: _formKey,
              emailNode: _emailNode,
              emailCon: _emailCon,
              onEnterEmail: () => _onEnterEmail(context),
            ),
          ],
        ),
      ),
    );
  }
}
