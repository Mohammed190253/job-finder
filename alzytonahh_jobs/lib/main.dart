import 'package:alzytonahh_jobs/core/firebase/firestore.dart';
import 'package:alzytonahh_jobs/core/login_cubbit/login_cubit.dart';
import 'package:alzytonahh_jobs/firebase_options.dart';
import 'package:alzytonahh_jobs/start_page/login_screen.dart';
import 'package:alzytonahh_jobs/user_dashbored/home-layout.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'core/app_cubit/cubit.dart';
import 'core/share/bloc_prov.dart';
import 'core/share/cahce_helper.dart';
import 'core/theme_cubit/theme_cubit.dart';
import 'generated/app_localizations.dart';
import 'language/language_cubit.dart';
import 'utils/Theme.dart';



void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await CacheHelper.init();
  FireStoreStorage.init();

  User? currentUser = FirebaseAuth.instance.currentUser;

  Widget startWidget = (currentUser != null) ? const HomeLayout() : const LoginScreen();

  Bloc.observer = MyBlocObserver();

  final themeCubit = await ThemeCubit.create();

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider<ThemeCubit>.value(value: themeCubit),
        BlocProvider(create: (_) => LogInCubit()..fetchUserData()),
        BlocProvider(create: (_) => LoginCubit()),
        BlocProvider(create: (_) => LanguageCubit()),
      ],
      child: MyApp(startWidget: startWidget),
    ),
  );
}

class MyApp extends StatelessWidget {
  final Widget startWidget;

  const MyApp({required this.startWidget, super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeState>(
      builder: (context, themeState) {
        ThemeMode mode = ThemeMode.light;
        if (themeState is ThemeChanged) {
          mode = themeState.mode;
        }

        return BlocBuilder<LanguageCubit, Locale>(
          builder: (context, locale) {
            return MaterialApp(
              debugShowCheckedModeBanner: false,
              theme: appTheme,
              darkTheme: appDarkTheme,
              themeMode: mode,
              locale: locale,

              localizationsDelegates: const [
                AppLocalizations.delegate,
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              supportedLocales: const [
                Locale('en'),
                Locale('ar'),
              ],
              builder: (context, child) {
                return MediaQuery(
                  data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
                  child: child!,
                );
              },
              home: startWidget,
            );
          },
        );
      },
    );
  }
}
