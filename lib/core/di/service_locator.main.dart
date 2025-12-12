part of 'service_locator.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  // Common
  await _common();
}

// Common - khai báo BLoC ở đây
Future<void> _common() async {
  final sharedPrefs = await SharedPreferences.getInstance();
  sl
    ..registerLazySingleton(() => Dio())
    ..registerLazySingleton(() => DioClient())
    ..registerLazySingleton(() => SharedPrefsService(prefs: sharedPrefs))
    ..registerLazySingleton(() => MultiLoadingStateService())
    ..registerLazySingleton(() => RiveLoadingService())
    ..registerFactory(() => SelectBloc<bool>())
    ..registerFactory(() => SelectBloc<double>())
    ..registerFactory(() => SelectBloc<int>())
    ..registerFactory(() => CountDownBloc())
    ..registerFactory(() => PermissionBloc())
    ..registerLazySingleton(() => DialogObserverBloc());

  // Auth
  _auth();

  // home
  _home();

  // calendar
  _calendar();

  // Notification
  _notification();

  // Profile
  _profile();
  // Class
  _lesson();
  //CourseLesson
  _courseLesson();
  //Vocabulary
  _vocabulary();
}

//Lesson
void _lesson() {
  sl
    ..registerFactory<LessonRemoteDatasource>(
      () => LessonRemoteDatasourceImpl(dioClient: sl<DioClient>()),
    )
    ..registerFactory<LessonRepository>(
      () => LessonRepositoryImpl(
          lessonRemoteDatasource: sl<LessonRemoteDatasource>()),
    )
    ..registerFactory(
      () => GetDetailLessonUsecase(lessonRepository: sl<LessonRepository>()),
    )
    ..registerFactory(
      () => UpdateClassLessonUsecase(lessonRepository: sl<LessonRepository>()),
    )
    ..registerFactory(
      () => GetAllClassTodayUsecase(lessonRepository: sl<LessonRepository>()),
    )
    ..registerFactory(
      () => GetWeeklyClassroomStatsUsecase(
          lessonRepository: sl<LessonRepository>()),
    )
    ..registerFactory(
      () => GetAllStudentUsecase(lessonRepository: sl<LessonRepository>()),
    )
    ..registerFactory(
      () => SaveStudentAttendanceUsecase(
          lessonRepository: sl<LessonRepository>()),
    )
    ..registerFactory(
      () => UpdateClassStatusUsecase(lessonRepository: sl<LessonRepository>()),
    )
    ..registerFactory(
      () => GetAllClassesFromTeachingDaysUsecase(
          lessonRepository: sl<LessonRepository>()),
    )
    ..registerFactory(
      () => LessonBloc(
        saveStudentAttendanceUsecase: sl<SaveStudentAttendanceUsecase>(),
        updateLessonUsecase: sl<UpdateClassLessonUsecase>(),
        getAllStudentUsecase: sl<GetAllStudentUsecase>(),
        getWeeklyClassroomStatsUsecase: sl<GetWeeklyClassroomStatsUsecase>(),
        getDetailLessonUsecase: sl<GetDetailLessonUsecase>(),
        updateClassStatusUsecase: sl<UpdateClassStatusUsecase>(),
      ),
    )
    ..registerFactory(
        () => PaginatorBloc<LessonSessionEntity, GetAllClassTodayParams>())
    ..registerFactory(() => PaginatorBloc<LessonSessionEntity,
        GetAllClassesFromTeachingDaysParams>());
}

// Vocabulary
void _vocabulary() {
  sl
    // Remote datasource
    ..registerFactory<VocabularyRemoteDatasource>(
      () => VocabularyRemoteDatasourceImpl(dioClient: sl<DioClient>()),
    )
    // Repository
    ..registerFactory<VocabularyRepository>(
      () => VocabularyRepositoryIml(
        vocabularyRemoteDatasource: sl<VocabularyRemoteDatasource>(),
      ),
    )
    // Usecases
    ..registerFactory(
      () => AddNewVocabularyUsecase(
        vocabularyRepository: sl<VocabularyRepository>(),
      ),
    )
    ..registerFactory(
      () => UpdateVocabularyUsecase(
        vocabularyRepository: sl<VocabularyRepository>(),
      ),
    )
    ..registerFactory(
      () => GetDetailVocabularyUsecase(
        vocabularyRepository: sl<VocabularyRepository>(),
      ),
    )
    ..registerFactory(
      () => GetAllVocabularyUsecase(
        vocabularyRepository: sl<VocabularyRepository>(),
      ),
    )
    ..registerFactory(
      () => GetAllVocabularyMyTeacherUsecase(
        vocabularyRepository: sl<VocabularyRepository>(),
      ),
    )
    // Bloc
    ..registerFactory(
      () => VocabularyBloc(
        addNewVocabularyUsecase: sl<AddNewVocabularyUsecase>(),
        updateVocabularyUsecase: sl<UpdateVocabularyUsecase>(),
        getDetailVocabularyUsecase: sl<GetDetailVocabularyUsecase>(),
      ),
    )
    ..registerFactory(
        () => PaginatorBloc<HanziEntity, GetAllVocabularyParams>())
    ..registerFactory(
        () => PaginatorBloc<HanziEntity, GetAllVocabularyMyTeacherParams>());
}

//Course_lesson
void _courseLesson() {
  sl
    ..registerFactory<CourseLessonRemoteDatasource>(
      () => CourseLessonRemoteDatasourceIml(dioClient: sl<DioClient>()),
    )
    ..registerFactory<CourseLessonsRepository>(
      () => CourseLessonsRepositoryImpl(
          courseLessonRemoteDatasource: sl<CourseLessonRemoteDatasource>()),
    )
    ..registerFactory(
      () => GetDetailCourseLessonUsecase(
          courseLessonsRepository: sl<CourseLessonsRepository>()),
    )
    ..registerFactory(
      () => GetAllCourseLessonUsecase(
          courseLessonsRepository: sl<CourseLessonsRepository>()),
    )
    ..registerFactory(
      () => AddNewCourseLessonUsecase(
          courseLessonsRepository: sl<CourseLessonsRepository>()),
    )
    ..registerFactory(
      () => UpdateCourseLessonUsecase(
          courseLessonsRepository: sl<CourseLessonsRepository>()),
    )
    ..registerFactory(
      () => CourseLessonBloc(
        updateCourseLessonUsecase: sl<UpdateCourseLessonUsecase>(),
        getDetailCourseLessonUsecase: sl<GetDetailCourseLessonUsecase>(),
        addNewCourseLessonUsecase: sl<AddNewCourseLessonUsecase>(),
      ),
    )
    ..registerFactory(() => PaginatorBloc<CourseLessonEntity, NoParam>());
}

//Noti
void _notification() {
  sl
    ..registerFactory<NotificationRemoteDatasource>(
      () => NotificationRemoteDatasourceImpl(dioClient: sl<DioClient>()),
    )
    ..registerFactory<NotificationRepo>(
      () => NotificationRepoImpl(
          notificationRemoteDatasource: sl<NotificationRemoteDatasource>()),
    )
    ..registerFactory(
      () => DeleteNotificationUsecase(notificationRepo: sl<NotificationRepo>()),
    )
    ..registerFactory(
      () => DetailNotificationUsecase(notificationRepo: sl<NotificationRepo>()),
    )
    ..registerFactory(
      () => GetNotificationsUsecase(notificationRepo: sl<NotificationRepo>()),
    )
    ..registerFactory(
      () => UpdateReadAllNotificationUsecase(
          notificationRepo: sl<NotificationRepo>()),
    )
    ..registerFactory(
      () => NotificationBloc(
        deleteNotification: sl<DeleteNotificationUsecase>(),
        detailNotification: sl<DetailNotificationUsecase>(),
        updateReadAllNotification: sl<UpdateReadAllNotificationUsecase>(),
      ),
    )
    ..registerFactory(() => PaginatorBloc<NotificationEntity, NoParam>());
}

// Auth
void _auth() {
  sl
    ..registerFactory<AuthRemoteDatasource>(
      () => AuthRemoteDatasourceIml(dioClient: sl<DioClient>()),
    )
    ..registerFactory<AuthRepository>(
      () => AuthRepositoryIml(authRemoteDatasource: sl<AuthRemoteDatasource>()),
    )
    ..registerFactory(() => LoginUsecase(authRepository: sl<AuthRepository>()))
    ..registerFactory(
      () => SendOtpUsecase(authRepository: sl<AuthRepository>()),
    )
    ..registerFactory(
      () => VerifyOtpUsecase(authRepository: sl<AuthRepository>()),
    )
    ..registerFactory(
      () => ForgotPassUsecase(authRepository: sl<AuthRepository>()),
    )
    ..registerFactory(
      () => ResendOtpUsecase(authRepository: sl<AuthRepository>()),
    )
    ..registerFactory(
      () => AuthBloc(
        loginUsecase: sl<LoginUsecase>(),
        sendOtpUsecase: sl<SendOtpUsecase>(),
        verifyOtpUsecase: sl<VerifyOtpUsecase>(),
        forgotPassUsecase: sl<ForgotPassUsecase>(),
        reSendOtpUsecase: sl<ResendOtpUsecase>(),
      ),
    );
}

// home
void _home() {}

// calendar
void _calendar() {
  sl
    ..registerFactory<CalendarRemoteDatasource>(
      () => CalendarRemoteDatasourceIml(dioClient: sl<DioClient>()),
    )
    ..registerFactory<CalendarRepository>(
      () => CalendarRepositoryIml(
          calendarRemoteDatasource: sl<CalendarRemoteDatasource>()),
    )
    ..registerFactory(() => GetAllScheduleOnMonthUsecase(
        calendarRepository: sl<CalendarRepository>()))
    ..registerFactory(
      () => GetScheduleByDateUsecase(
          calendarRepository: sl<CalendarRepository>()),
    )
    ..registerFactory(
      () => CalendarBloc(
        getAllScheduleOnMonthUsecase: sl<GetAllScheduleOnMonthUsecase>(),
        getScheduleByDateUsecase: sl<GetScheduleByDateUsecase>(),
      ),
    );
}

// Profile
void _profile() {
  sl
    ..registerFactory<ProfileRemoteSource>(
      () => ProfileRemoteSourceIml(dioClient: sl<DioClient>()),
    )
    ..registerFactory<ProfileRepository>(
      () =>
          ProfileRepositoryIml(profileRemoteSource: sl<ProfileRemoteSource>()),
    )
    ..registerFactory(
        () => GetProfileUsecase(profileRepository: sl<ProfileRepository>()))
    ..registerFactory(
        () => ChangeEmailUsecase(profileRepository: sl<ProfileRepository>()))
    ..registerFactory(
        () => ChangePasswordUsecase(profileRepository: sl<ProfileRepository>()))
    ..registerFactory(
        () => GetSettingUsecase(profileRepository: sl<ProfileRepository>()))
    ..registerFactory(
        () => UpdateProfileUsecase(profileRepository: sl<ProfileRepository>()))
    ..registerFactory(() =>
        VerifyChangeEmailOtpUsecase(profileRepository: sl<ProfileRepository>()))
    ..registerFactory(
      () => SettingBloc(getSettingUsecase: sl<GetSettingUsecase>()),
    )
    ..registerFactory(
      () => ProfileBloc(
          getProfileUsecase: sl<GetProfileUsecase>(),
          changeEmailUsecase: sl<ChangeEmailUsecase>(),
          changePasswordUsecase: sl<ChangePasswordUsecase>(),
          updateProfileUsecase: sl<UpdateProfileUsecase>(),
          verifyChangeEmailOtpUsecase: sl<VerifyChangeEmailOtpUsecase>()),
    );
}

// Reset singleton
Future<void> resetSl() async {
  await sl.reset(dispose: true);
  await initDependencies();
  await sl.allReady();
}
