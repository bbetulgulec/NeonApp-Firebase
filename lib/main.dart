import 'dart:ui';
import 'package:firebase_app/features/firebase_app/data/repositories/firebase_auth_repository.dart';
import 'package:firebase_app/features/firebase_app/data/repositories/firebase_crashlytics_repository.dart';
import 'package:firebase_app/features/firebase_app/data/repositories/firebase_fcm_repository.dart';
import 'package:firebase_app/features/firebase_app/data/repositories/firebase_firestore_repository.dart';
import 'package:firebase_app/features/firebase_app/data/repositories/firebase_remoteConfig_repository.dart';
import 'package:firebase_app/features/firebase_app/domain/usecases/create_user_usecase.dart';
import 'package:firebase_app/features/firebase_app/domain/usecases/login_mail_user_usecase.dart';
import 'package:firebase_app/features/firebase_app/domain/usecases/login_user_usecase.dart';
import 'package:firebase_app/features/firebase_app/domain/usecases/main_appBarColor_user_usecase.dart';
import 'package:firebase_app/features/firebase_app/domain/usecases/main_crashlytics_user_usecase.dart';
import 'package:firebase_app/features/firebase_app/domain/usecases/main_fabButton_user_usecase.dart';
import 'package:firebase_app/features/firebase_app/domain/usecases/main_fcm_user_usecase.dart';
import 'package:firebase_app/features/firebase_app/domain/usecases/resetPassword_user_usecase.dart';
import 'package:firebase_app/features/firebase_app/domain/usecases/signOut_user_usecase.dart';
import 'package:firebase_app/features/firebase_app/prentation/page/login_screen/cubit/login_cubit.dart';
import 'package:firebase_app/features/firebase_app/prentation/page/main_screen/cubit/main_cubit.dart';
import 'package:firebase_app/features/firebase_app/prentation/page/main_screen/main_screen.dart';
import 'package:firebase_app/features/firebase_app/prentation/page/register_screen/cubit/register_cubit.dart';
import 'package:firebase_app/features/firebase_app/prentation/page/register_screen/register_screen.dart';
import 'package:firebase_app/firebase_options.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_core/firebase_core.dart';

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  print(" Arka planda bildirim alındı: ${message.notification?.title}");
}

Future<void> requestNotificationPermission() async {
  FirebaseMessaging messaging = FirebaseMessaging.instance;

  NotificationSettings settings = await messaging.requestPermission(
    alert: true,
    announcement: false,
    badge: true,
    carPlay: false,
    criticalAlert: false,
    provisional: false,
    sound: true,
  );

  if (settings.authorizationStatus == AuthorizationStatus.authorized) {
    print('Kullanıcı izin verdi');
  } else if (settings.authorizationStatus == AuthorizationStatus.provisional) {
    print('Kullanıcı geçici izin verdi (iOS Only)');
  } else {
    print('Kullanıcı izin vermedi');
  }
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp();

  User? user = FirebaseAuth.instance.currentUser;

  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;

  PlatformDispatcher.instance.onError = (error, stack) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    return true;
  };
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  await requestNotificationPermission();

  runApp(MyApp(user: user));
}

class MyApp extends StatelessWidget {
  final User? user;

  const MyApp({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<RegisterCubit>(
          create: (context) {
            final authRepository = FirebaseAuthRepository();
            return RegisterCubit(CreateUserUsecase(authRepository));
          },
        ),
        BlocProvider<LoginCubit>(
          create: (context) {
            final authRepository = FirebaseAuthRepository();
            return LoginCubit(
              LoginUserUsecase(authRepository),
              ResetPasswordUserUsecase(authRepository),
              LoginMailUserUsecase(authRepository),
            );
          },
        ),
        BlocProvider<MainCubit>(
          create: (context) {
            final authRepository = FirebaseAuthRepository();
            final fireStore = FirebaseFirestoreRepository();
            final remoteConfigRepo = FirebaseRemoteconfigRepository();
            final crashlyticsRepo = FirebaseCrashlyticsRepository(
              FirebaseCrashlytics.instance,
            );
            final FcmRepository = FirebaseFcmRepository();
            return MainCubit(
              SignoutUserUsecase(authRepository),
              MainFabbuttonUserUsecase(fireStore),
              MainAppbarcolorUserUsecase(remoteConfigRepo),
              MainCrashlyticsUserUsecase(crashlyticsRepo),
              MainFcmUserUsecase(FcmRepository),
            );
          },
        ),
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        debugShowCheckedModeBanner: false,
        themeMode: ThemeMode.light,
        theme: ThemeData(
          brightness: Brightness.light,
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.deepPurple,
            brightness: Brightness.light,
          ),
        ),

        home: user == null ? RegisterScreen() : MainScreen(),
      ),
    );
  }
}
