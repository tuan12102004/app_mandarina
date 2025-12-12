import 'dart:io';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:app_madarin_3081_staff/common/common_module.dart';
import '../di/service_locator.dart';

/// ===============================
/// 📧 MỞ EMAIL APP MẶC ĐỊNH
/// ===============================
Future<void> openEmailApp(
    BuildContext context, {
      required String email,
      String subject = '',
      String body = '',
    }) async {
  final Uri uri = Uri(
    scheme: "mailto",
    path: email,
    queryParameters: {
      "subject": subject,
      "body": body,
    },
  );

  try {
    await launchUrl(uri);
  } catch (e) {
    await showAppToast(
      context,
      title: 'Lỗi',
      content: 'Không thể mở ứng dụng email.\n${e.toString()}',
    );
  }
}

/// ===============================
/// 📞 MỞ ỨNG DỤNG GỌI ĐIỆN
/// ===============================
Future<void> openPhoneApp(
    BuildContext context, {
      required String phone,
    }) async {
  final Uri uri = Uri(
    scheme: "tel",
    path: phone,
  );

  try {
    await launchUrl(uri);
  } catch (e) {
    await showAppToast(
      context,
      title: 'Lỗi',
      content: 'Không thể mở ứng dụng gọi điện.\n${e.toString()}',
    );
  }
}

/// ===============================
/// 💬 MỞ ZALO
/// ===============================
String formatPhoneForZalo(String phone) {
  phone = phone.replaceAll(' ', ''); // loại bỏ khoảng trắng
  if (phone.startsWith('0')) {
    return '+84${phone.substring(1)}';
  }
  return phone; // đã có +84 rồi
}

Future<void> openZalo(
    BuildContext context, {
      required String phone,
    }) async {
  String formattedPhone = phone.replaceAll(' ', '');
  if (formattedPhone.startsWith('0')) {
    formattedPhone = '+84${formattedPhone.substring(1)}';
  }

  final url = Uri.parse("https://zalo.me/$formattedPhone");

  try {
    // Thử mở app Zalo, fallback ra trình duyệt
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      // Nếu không mở được thì show thông báo
      showAppToast(
        context,
        title: 'Lỗi',
        content: 'Không thể mở Zalo. Vui lòng kiểm tra thiết bị hoặc số điện thoại.',
      );
    }
  } catch (e) {
    showAppToast(
      context,
      title: 'Lỗi',
      content: 'Không thể mở Zalo.\n${e.toString()}',
    );
  }
}

/// ===============================
/// 📘 MỞ FACEBOOK
/// ===============================
Future<void> openFacebook(
    BuildContext context, {
      required String pageIdOrUrl, // pageId hoặc link
    }) async {
  final fbUrl = "fb://page/$pageIdOrUrl"; // nếu là ID
  final fallbackUrl = pageIdOrUrl.startsWith("http")
      ? pageIdOrUrl
      : "https://facebook.com/$pageIdOrUrl";

  try {
    final canOpen = await canLaunchUrl(Uri.parse(fbUrl));
    await launchUrl(
      Uri.parse(canOpen ? fbUrl : fallbackUrl),
      mode: LaunchMode.externalApplication,
    );
  } catch (e) {
    await showAppToast(
      context,
      title: 'Lỗi',
      content: 'Không thể mở Facebook.\n${e.toString()}',
    );
  }
}

/// ===============================
/// 📸 MỞ INSTAGRAM
/// ===============================
Future<void> openInstagram(
    BuildContext context, {
      required String username,
    }) async {
  final appUrl = "instagram://user?username=$username";
  final webUrl = "https://instagram.com/$username";

  try {
    final canOpen = await canLaunchUrl(Uri.parse(appUrl));
    await launchUrl(
      Uri.parse(canOpen ? appUrl : webUrl),
      mode: LaunchMode.externalApplication,
    );
  } catch (e) {
    await showAppToast(
      context,
      title: 'Lỗi',
      content: 'Không thể mở Instagram.\n${e.toString()}',
    );
  }
}

/// ===============================
/// HIỆN DIALOG THÔNG BÁO (thay cho toast)
/// ===============================
Future<void> showAppToast(
    BuildContext context, {
      String title = 'Thông báo',
      String content = 'Thông báo',
      Color? confirmColor,
    }) async {
  sl<DialogObserverBloc>().add(const OpenTheDialog());
  await showAdaptiveDialog(
    barrierDismissible: true,
    context: context,
    builder: (context) => PopScope(
      canPop: true,
      child: CustomOkDialog(
        title: title,
        content: content,
        confirmColor: confirmColor,
        onConfirm: () {
          if (context.mounted) context.pop();
        },
      ),
    ),
  ).then((_) => sl<DialogObserverBloc>().add(const CloseTheDialog()));
}
Future<void> openGoogleMap(BuildContext context, {required String address}) async {
  final encodedAddress = Uri.encodeComponent(address);
  final url = Uri.parse('https://www.google.com/maps/search/?api=1&query=$encodedAddress');

  try {
    final canOpen = await canLaunchUrl(url);
    if (!canOpen) {
      await showAppToast(
        context,
        title: 'Lỗi',
        content: 'Không thể mở Google Maps. Vui lòng kiểm tra kết nối internet hoặc thiết bị.',
      );
      return;
    }
    await launchUrl(url, mode: LaunchMode.externalApplication);
  } catch (e) {
    await showAppToast(
      context,
      title: 'Lỗi',
      content: 'Không thể mở Google Maps.\n${e.toString()}',
    );
  }
}
/// ===============================
/// 📂 MỞ LINK GOOGLE DRIVE
/// ===============================
Future<void> openGoogleDriveHome(BuildContext context) async {
  // URL mở app Drive
  final Uri appUrl = Uri.parse("googledrive://");

  // URL fallback mở bằng web
  final Uri webUrl = Uri.parse("https://drive.google.com/drive/u/0/home");

  try {
    // Thử mở ứng dụng Drive
    final bool canOpenApp = await canLaunchUrl(appUrl);

    if (canOpenApp) {
      await launchUrl(appUrl, mode: LaunchMode.externalApplication);
      return;
    }

    // Nếu không mở được app → fallback web
    await launchUrl(webUrl, mode: LaunchMode.externalApplication);
  } catch (e) {
    showAppToast(
      context,
      title: "Lỗi",
      content: "Không thể mở Google Drive.\n${e.toString()}",
    );
  }
}
