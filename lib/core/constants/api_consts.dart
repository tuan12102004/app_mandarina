import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiConsts {
  ApiConsts._();
  static final String imageUrl = dotenv.get('IMAGE_URL');

  // Authen
  static const String login = '/teachers/login';
  static const String refreshToken = '/teachers/refresh-token';
  static const String forgotPassword = '/reset-password/teacher';
  static const String updatePassword = '/reset-password/update-password/teacher';
  static const String resendOtp = '/teachers/resend-otp';
  static const String verifyOtp = '/verify/teacher';
  static const String logout = '/teachers/logout';


// Home

  //Teacher/Profile
  static const String teachers = '/teachers/profile';


  //Lesson
  static const String getWeeklyClassroomStats = '/sessions/teacher/classroom-sessions/stats/weekly';
  static const String getAllMyScheduleLessonCompleted = '/sessions/teacher/classroom-sessions';
  static const String updateLesson = '/sessions/teacher/update';
  static const String getDetailAndStudentAndUpdateLessons = '/sessions/teacher/session-detail';
  static const String getMyTeachingDays = '/sessions/teacher/dates';

  //Course_Lesson
  static const String getAllCourseLesson = '/lessons';
  static const String addNewCourseLesson = '/lessons/teacher/create';
  static const String updateCourseLesson = '/lessons/teacher/update';
  static const String getDetailCourseLesson = '/lessons/show';

  //Lesson Vocabulary
  static const String getAllLessonVocaList = '/lessons';
  static const String getAllLessonVocaListMyTeacher = '/lessons/teacher';
  static const String getDetailLessonVoca = '/lessons/show';
  static const String addNewLessonVoca = '/lessons/show';
  static const String updateLessonVoca = '/lessons/show';



// Calendar

// Notification

// Profile
}
