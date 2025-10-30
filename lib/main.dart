import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sakanak_app/core/api/dio_consumer.dart';
import 'package:sakanak_app/core/cache/cache_helper.dart';
import 'package:sakanak_app/features/auth/data/repos/user_repository.dart';
import 'package:sakanak_app/features/auth/logic/cubit_reset_pass/reset_password_cubit.dart';
import 'package:sakanak_app/features/auth/presentation/login_screen.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await CacheHelper().init();
  runApp(const SakanakApp());
}

class SakanakApp extends StatelessWidget {
  const SakanakApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return BlocProvider(
          create: (context) => ResetPasswordCubit(
            repository: AuthRepository(api: DioConsumer(dio: Dio())),
          ),
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: ThemeData(fontFamily: 'Tajawal'),
            locale: const Locale('ar'),
            supportedLocales: const [Locale('ar')],
            localizationsDelegates: GlobalMaterialLocalizations.delegates,

            home: const LoginScreen(),
          ),
        );
      },
    );
  }
}
