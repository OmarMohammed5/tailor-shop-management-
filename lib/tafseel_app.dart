import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:tafseel_app/core/routing/app_router.dart';
import 'package:tafseel_app/core/theming/colors.dart';
import 'package:tafseel_app/features/auth/screens/auth_gate.dart';
// import 'package:tafseel_app/features/home/ui/screen/home_screen.dart';

class TafseelApp extends StatelessWidget {
  final AppRouter appRouter;
  const TafseelApp({super.key, required this.appRouter});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        locale: const Locale('ar'),
        supportedLocales: const [Locale('ar')],
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        builder: (context, child) {
          return Directionality(
            textDirection: TextDirection.rtl,
            child: child!,
          );
        },

        theme: ThemeData(
          primaryColor: ColorsManager.mainGreenColor,
          scaffoldBackgroundColor: Colors.white,
        ),

        // initialRoute: Routes.homeScreen,
        // home: HomeScreen(),
        home: AuthGate(),
        onGenerateRoute: appRouter.generateRoute,
      ),
    );
  }
}
