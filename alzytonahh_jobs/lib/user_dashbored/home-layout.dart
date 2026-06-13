//
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
//
// import 'package:alzytonahh_jobs/core/app_cubit/cubit.dart';
// import 'package:alzytonahh_jobs/core/app_cubit/states.dart';
// import 'package:alzytonahh_jobs/features/auth/screens/register_screen/register_screen.dart';
// import '../bottom_bar/profile_page.dart';
// import '../core/theme_cubit/theme_cubit.dart';
// import 'package:flutter_gen/gen_l10n/app_localizations.dart';
// import 'package:alzytonahh_jobs/features/auth/widgets/language_toggle.dart'; // المسار حسب مكان الكلاس
//
// import '../language/language_cubit.dart';
//
// class HomeLayout extends StatelessWidget {
//   const HomeLayout({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocConsumer<LogInCubit, LogInStates>(
//       listener: (context, state) {
//         if (state is CameFromRegisterState) {
//           Navigator.pushReplacement(
//             context,
//             MaterialPageRoute(builder: (_) => const RegisterScreen()),
//           );
//         }
//       },
//       builder: (context, state) {
//         var cubit = LogInCubit.get(context);
//
//         return Scaffold(
//           appBar: AppBar(
//             title: Text(
//               cubit.bottomItems[cubit.currentIndex].label ?? '',
//               // اللون تلقائي من الثيم
//             ),
//             elevation: 0,
//           ),
//           drawer: CustomDrawer(cubit: cubit),
//           body: cubit.screens[cubit.currentIndex],
//           bottomNavigationBar: BottomNavigationBar(
//             currentIndex: cubit.currentIndex,
//             selectedItemColor: Theme.of(context).primaryColor,
//             unselectedItemColor: Colors.grey,
//             onTap: (index) {
//               cubit.changeBottomNavBar(index);
//             },
//             items: cubit.bottomItems,
//           ),
//         );
//       },
//     );
//   }
// }
//
// class CustomDrawer extends StatelessWidget {
//   final LogInCubit cubit;
//
//   const CustomDrawer({required this.cubit, super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final isDark = context.watch<ThemeCubit>().isDark;
//     return Drawer(
//       child: Column(
//         children: [
//           // -- Header --
//           DrawerHeader(
//             decoration: BoxDecoration(color: Theme.of(context).primaryColor),
//             child: FutureBuilder(
//               future: FirebaseFirestore.instance
//                   .collection('users')
//                   .doc(FirebaseAuth.instance.currentUser?.uid)
//                   .get(),
//               builder: (context, snapshot) {
//                 if (!snapshot.hasData) {
//                   return const Center(child: CircularProgressIndicator(color: Colors.white));
//                 }
//
//                 final userData = snapshot.data!.data();
//                 final userName = userData?['fullName'] ?? userData?['companyName'] ?? 'Unknown User';
//                 final userEmail = userData?['email'] ?? userData?['companyEmail'] ?? 'No Email';
//                 final imageUrl = userData?['profileImageUrl'] ?? userData?['companyImage'];
//
//                 return Row(
//                   children: [
//                     Material(
//                       color: Colors.transparent,
//                       child: InkWell(
//                         customBorder: const CircleBorder(),
//                         onTap: () {
//                           Navigator.pop(context);
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(builder: (_) => ProfilePage()),
//                           );
//                         },
//                         child: CircleAvatar(
//                           radius: 30,
//                           backgroundImage: imageUrl != null && imageUrl != ''
//                               ? NetworkImage(imageUrl)
//                               : const AssetImage('images/login.jpg') as ImageProvider,
//                         ),
//                       ),
//                     ),
//                     const SizedBox(width: 10),
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Text(userName, style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.white)),
//                           Text(userEmail, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.white70)),
//                         ],
//                       ),
//                     )
//                   ],
//                 );
//               },
//             ),
//           ),
//
//           // -- Main List Items --
//           Expanded(
//             child: ListView(
//               padding: EdgeInsets.zero,
//               children: [
//                 ListTile(
//                   leading: Icon(Icons.home, color: Theme.of(context).primaryColor),
//                   title: Text(AppLocalizations.of(context)!.home),
//                   onTap: () {
//                     Navigator.pop(context);
//                     cubit.changeBottomNavBar(1);
//                   },
//                 ),
//                 ListTile(
//                   leading: Icon(Icons.settings, color: Theme.of(context).primaryColor),
//                   title: Text(AppLocalizations.of(context)!.editProfile),
//                   onTap: () {
//                     Navigator.pop(context);
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (_) => ProfilePage()),
//                     );
//                   },
//                 ),
//
// // داخل children للـListView في الـDrawer:
//     Padding(
//     padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//     child: LanguageToggle(
//     isEnglish: Localizations.localeOf(context).languageCode == 'en',
//     onToggle: () {
//     context.read<LanguageCubit>().toggleLanguage();
//     Navigator.pop(context);
//     },
//     ),
//     ),
//
//     // ListTile(
//                 //   leading: Icon(Icons.language, color: Theme.of(context).primaryColor),
//                 //   title: Text(AppLocalizations.of(context)!.changeLanguage),
//                 //   onTap: () {
//                 //     context.read<LanguageCubit>().toggleLanguage();
//                 //     Navigator.pop(context);
//                 //   },
//                 // ),
//                 ListTile(
//                   leading: const Icon(Icons.logout, color: Colors.red),
//                   title: Text(AppLocalizations.of(context)!.signOut),
//                   onTap: () async {
//                     Navigator.pop(context);
//                     cubit.signOut(context);
//                   },
//                 ),
//               ],
//             ),
//           ),
//
//           // -- THEME SWITCHER AT THE BOTTOM LEFT --
//           Padding(
//             padding: const EdgeInsets.only(left: 16, right: 16, bottom: 18, top: 4),
//             child: Row(
//               children: [
//                 Icon(
//                   isDark ? Icons.nightlight_round : Icons.wb_sunny,
//                   color: isDark ? Colors.yellow.shade600 : Colors.amber,
//                 ),
//                 const SizedBox(width: 8),
//                 Expanded(
//                   child: Text(
//                     isDark ? 'الوضع الليلي' : 'الوضع الفاتح',
//                     style: Theme.of(context).textTheme.bodyMedium,
//                   ),
//                 ),
//                 Switch(
//                   value: isDark,
//                   onChanged: (_) => context.read<ThemeCubit>().toggleTheme(),
//                   activeColor: Theme.of(context).primaryColor,
//                   inactiveThumbColor: Colors.yellow,
//                   inactiveTrackColor: Colors.grey[300],
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:alzytonahh_jobs/core/app_cubit/cubit.dart';
import 'package:alzytonahh_jobs/core/app_cubit/states.dart';
import 'package:alzytonahh_jobs/features/auth/screens/register_screen/register_screen.dart';
import '../bottom_bar/profile_page.dart';
import '../core/theme_cubit/theme_cubit.dart';
import 'package:alzytonahh_jobs/features/auth/widgets/language_toggle.dart';
import '../generated/app_localizations.dart';
import '../language/language_cubit.dart';

class HomeLayout extends StatelessWidget {
  const HomeLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LogInCubit, LogInStates>(
      listener: (context, state) {
        if (state is CameFromRegisterState) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const RegisterScreen()),
          );
        }
      },
      builder: (context, state) {
        var cubit = LogInCubit.get(context);

        return Scaffold(
          appBar: AppBar(
            title: Text(
              cubit.bottomItems[cubit.currentIndex].label ?? '',
            ),
            elevation: 0,
          ),
          drawer: CustomDrawer(cubit: cubit),
          body: cubit.screens[cubit.currentIndex],
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: cubit.currentIndex,
            selectedItemColor: Theme.of(context).primaryColor,
            unselectedItemColor: Colors.grey,
            onTap: (index) {
              cubit.changeBottomNavBar(index);
            },
            items: cubit.bottomItems,
          ),
        );
      },
    );
  }
}

class CustomDrawer extends StatelessWidget {
  final LogInCubit cubit;

  const CustomDrawer({required this.cubit, super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeCubit>().isDark;
    return Drawer(
      child: Column(
        children: [
          // -- Header --
          DrawerHeader(
            decoration: BoxDecoration(color: Theme.of(context).primaryColor),
            child: FutureBuilder(
              future: FirebaseFirestore.instance
                  .collection('users')
                  .doc(FirebaseAuth.instance.currentUser?.uid)
                  .get(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator(color: Colors.white));
                }

                final userData = snapshot.data!.data();
                final userName = userData?['fullName'] ?? userData?['companyName'] ?? 'Unknown User';
                final userEmail = userData?['email'] ?? userData?['companyEmail'] ?? 'No Email';
                final imageUrl = userData?['profileImageUrl'] ?? userData?['companyImage'];

                return Row(
                  children: [
                    Material(
                      color: Colors.transparent,
                      child: InkWell(
                        customBorder: const CircleBorder(),
                        onTap: () {
                          Navigator.pop(context);
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => ProfilePage()),
                          );
                        },
                        child: CircleAvatar(
                          radius: 30,
                          backgroundImage: imageUrl != null && imageUrl != ''
                              ? NetworkImage(imageUrl)
                              : const AssetImage('images/login.jpg') as ImageProvider,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(userName, style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.white)),
                          Text(userEmail, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.white70)),
                        ],
                      ),
                    )
                  ],
                );
              },
            ),
          ),

          // -- Main List Items --
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                ListTile(
                  leading: Icon(Icons.home, color: Theme.of(context).primaryColor),
                  title: Text(AppLocalizations.of(context)!.home),
                  onTap: () {
                    Navigator.pop(context);
                    cubit.changeBottomNavBar(1);
                  },
                ),
                ListTile(
                  leading: Icon(Icons.settings, color: Theme.of(context).primaryColor),
                  title: Text(AppLocalizations.of(context)!.editProfile),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => ProfilePage()),
                    );
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.logout, color: Colors.red),
                  title: Text(AppLocalizations.of(context)!.signOut),
                  onTap: () async {
                    Navigator.pop(context);
                    cubit.signOut(context);
                  },
                ),
              ],
            ),
          ),

          // -- Bottom: Theme & Language Toggles --
          Padding(
            padding: const EdgeInsets.only(left: 16, right: 16, bottom: 18, top: 4),
            child: Row(
              children: [
                Icon(
                  isDark ? Icons.nightlight_round : Icons.wb_sunny,
                  color: isDark ? Colors.yellow.shade600 : Colors.amber,
                ),
                const SizedBox(width: 8),
                // زر سويتش الثيم
                Switch(
                  value: isDark,
                  onChanged: (_) => context.read<ThemeCubit>().toggleTheme(),
                  activeColor: Theme.of(context).primaryColor,
                  inactiveThumbColor: Colors.yellow,
                  inactiveTrackColor: Colors.grey[300],
                ),
                const SizedBox(width: 12),
                // زر تغيير اللغة بنفس الحجم (language toggle)
                LanguageToggle(
                  isEnglish: Localizations.localeOf(context).languageCode == 'en',
                  onToggle: () {
                    context.read<LanguageCubit>().toggleLanguage();
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

