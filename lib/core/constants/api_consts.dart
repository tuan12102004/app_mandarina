import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiConsts {
  ApiConsts._();
  static final String imageUrl = dotenv.get('IMAGE_URL');

  // Authen
  static const String login = '/auth/login';
  static const String profile = '/auth';
  static const String logout = '/auth/logout';
  static const String forgotPassword = '/auth/update-password';
  static const String resendOtp = '/auth/resend-otp';
  static const String verifyOtp = '/auth/verification-otp';

  // Home

  // Calendar

  // Notification

  // Profile
}
