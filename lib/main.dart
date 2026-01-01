import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:meet_dentist_app/firebase_options.dart';
import 'package:meet_dentist_app/modules/home/view_models/home_view_model.dart';
import 'package:meet_dentist_app/modules/index/view_models/index_view_model.dart';
import 'package:meet_dentist_app/modules/login/view_models/login_view_model.dart';
import 'package:meet_dentist_app/modules/profile/view_models/profile_view_model.dart';
import 'package:meet_dentist_app/modules/splash/view_models/splash_view_model.dart';
import 'package:meet_dentist_app/modules/splash/views/splash_page.dart';
import 'package:meet_dentist_app/routes/routes.dart';
import 'package:meet_dentist_app/services/navigation_service.dart';
import 'package:meet_dentist_app/services/service_preferences.dart';
import 'package:meet_dentist_app/themes/app_theme.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ScreenUtil.ensureScreenSize();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(statusBarColor: Colors.transparent),
  );
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await PreferenceService.init();
  await initializeDateFormatting('id_ID', null);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375.0, 812.0),
      builder: (context, child) {
        return MultiProvider(
          providers: [
            ChangeNotifierProvider(create: (_) => SplashViewModel()),
            ChangeNotifierProvider(create: (_) => LoginViewModel()),
            ChangeNotifierProvider(create: (_) => IndexViewModel()),
            ChangeNotifierProvider(create: (_) => HomeViewModel()),
            ChangeNotifierProvider(create: (_) => ProfileViewModel()),
          ],
          child: MaterialApp(
            navigatorKey: NavigationService.navigatorKey,
            debugShowCheckedModeBanner: false,
            initialRoute: SplashPage.routeName,
            routes: AppRoutes.routes,
            theme: AppTheme.lightTheme(),
            themeMode: ThemeMode.light,
            builder: (context, child) {
              return child!;
            },
          ),
        );
      },
    );
  }
}
