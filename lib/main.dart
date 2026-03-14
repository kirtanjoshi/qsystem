import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive_ce/hive.dart';
import 'package:path_provider/path_provider.dart' as path_provider;

import 'base/theme/app_theme.dart';
import 'global_provider.dart';
import 'navigation/app_router.gr.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // // Initialize Hive
  // final directory = await path_provider.getApplicationDocumentsDirectory();
  // Hive.init(directory.path);

  // await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Allow self-signed certificates
  HttpOverrides.global = MyHttpOverrides();

  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appRouter = ref.watch(appRouterProvider);

    return ScreenUtilInit(
      useInheritedMediaQuery: true,
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp.router(
          // showPerformanceOverlay: true,
          title: 'QSystem',
          theme: AppTheme.lightTheme(context),
          themeMode: ThemeMode.light,
          debugShowCheckedModeBanner: false,

          // Start at the Splash screen; Splash will decide next route
          routerDelegate: appRouter.delegate(
            deepLinkBuilder: (deepLink) {
              return DeepLink([SplashRoute()]);
            },
          ),

          routeInformationProvider: appRouter.routeInfoProvider(),
          routeInformationParser: appRouter.defaultRouteParser(),

          // Disable text scaling
          builder: (context, child) {
            return MediaQuery(
              data: MediaQuery.of(
                context,
              ).copyWith(textScaler: TextScaler.noScaling),
              child: child!,
            );
          },
        );
      },
    );
  }
}

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}
