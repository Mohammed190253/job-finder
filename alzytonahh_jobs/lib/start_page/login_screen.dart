// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:alzytonahh_jobs/core/login_cubbit/login_cubit.dart';
// import 'package:alzytonahh_jobs/core/login_cubbit/login_state.dart';
// import 'package:alzytonahh_jobs/features/auth/screens/register_screen/register_screen.dart';
// import '../user_dashbored/home-layout.dart';
// import 'forgot_password.dart';
// import 'package:alzytonahh_jobs/utils/Theme.dart';
//
// class LoginScreen extends StatefulWidget {
//   const LoginScreen({super.key});
//
//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }
//
// class _LoginScreenState extends State<LoginScreen> {
//   final _formKey = GlobalKey<FormState>();
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider(
//       create: (_) => LoginCubit(),
//       child: BlocConsumer<LoginCubit, LoginStates>(
//         listener: (context, state) {
//           if (state is LoginSuccessState) {
//             Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => HomeLayout()));
//           } else if (state is LoginErrorState) {
//             ScaffoldMessenger.of(context).showSnackBar(
//               SnackBar(content: Text(state.error), backgroundColor: Colors.red),
//             );
//           }
//         },
//         builder: (context, state) {
//           var cubit = LoginCubit.get(context);
//
//           return Scaffold(
//             body: Center(
//               child: SingleChildScrollView(
//                 child: Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 25.0),
//                   child: Form(
//                     key: _formKey,
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Center(
//                           child: Image.asset("images/login.jpg", height: 100),
//                         ),
//                         const SizedBox(height: 60),
//                         TextFormField(
//                           controller: cubit.emailController,
//                           decoration: InputDecoration(
//                             labelText: "Email",
//                             labelStyle: TextStyle(color: Colors.grey),
//                             hintText: "Enter your email",
//                             prefixIcon: Icon(Icons.email_outlined, color: Colors.black),
//                             enabledBorder: OutlineInputBorder(
//                               borderSide: BorderSide(width: 1, color: Colors.black),
//                               borderRadius: BorderRadius.circular(18),
//                             ),
//                             focusedBorder: OutlineInputBorder(
//                               borderSide: BorderSide(width: 1, color: Color(0xFF1C6758)),
//                               borderRadius: BorderRadius.circular(18),
//                             ),
//                             errorBorder: OutlineInputBorder(
//                               borderSide: BorderSide(width: 1, color: Colors.redAccent),
//                               borderRadius: BorderRadius.circular(18),
//                             ),
//                             focusedErrorBorder: OutlineInputBorder(
//                               borderSide: BorderSide(width: 1, color: Colors.redAccent),
//                               borderRadius: BorderRadius.circular(18),
//                             ),
//                             floatingLabelBehavior: FloatingLabelBehavior.always,
//                           ),
//                           validator: (value) {
//                             if (value == null || value.trim().isEmpty) {
//                               return 'Please enter your email address';
//                             }
//                             if (!RegExp(r'\S+@\S+\.\S+').hasMatch(value)) {
//                               return 'Please enter a valid email address';
//                             }
//                             return null;
//                           },
//                         ),
//                         const SizedBox(height: 20),
//                         TextFormField(
//                           controller: cubit.passwordController,
//                           obscureText: cubit.isPassword,
//                           decoration: InputDecoration(
//                             labelText: "Password",
//                             labelStyle: TextStyle(color: Colors.grey),
//                             hintText: "Enter your password",
//                             prefixIcon: Icon(Icons.lock_open_outlined, color: Colors.black),
//                             suffixIcon: IconButton(
//                               icon: Icon(cubit.suffixIcon),
//                               onPressed: () {
//                                 cubit.visiblePassword();
//                               },
//                             ),
//                             enabledBorder: OutlineInputBorder(
//                               borderSide: BorderSide(width: 1, color: Colors.black),
//                               borderRadius: BorderRadius.circular(18),
//                             ),
//                             focusedBorder: OutlineInputBorder(
//                               borderSide: BorderSide(width: 1, color: Color(0xFF1C6758)),
//                               borderRadius: BorderRadius.circular(18),
//                             ),
//                             errorBorder: OutlineInputBorder(
//                               borderSide: BorderSide(width: 1, color: Colors.redAccent),
//                               borderRadius: BorderRadius.circular(18),
//                             ),
//                             focusedErrorBorder: OutlineInputBorder(
//                               borderSide: BorderSide(width: 1, color: Colors.redAccent),
//                               borderRadius: BorderRadius.circular(18),
//                             ),
//                             floatingLabelBehavior: FloatingLabelBehavior.always,
//                           ),
//                           validator: (value) {
//                             if (value == null || value.trim().isEmpty) {
//                               return 'Please enter your password';
//                             }
//                             if (value.length < 6) {
//                               return 'Password must be at least 6 characters';
//                             }
//                             return null;
//                           },
//                         ),
//                         const SizedBox(height: 10),
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.end,
//                           children: [
//                             TextButton(
//                               onPressed: () {
//                                 Navigator.push(context, MaterialPageRoute(builder: (_) => ForgotPasswordScreen()));
//                               },
//                               child: const Text(
//                                 "Forgot password?",
//                                 style: TextStyle(color: Colors.grey),
//                               ),
//                             ),
//                           ],
//                         ),
//                         const SizedBox(height: 20),
//                         SizedBox(
//                           width: double.infinity,
//                           height: 50,
//                           child: ElevatedButton(
//                             onPressed: state is LoginLoadingState
//                                 ? null
//                                 : () {
//                               if (_formKey.currentState!.validate()) {
//                                 cubit.login(
//                                   email: cubit.emailController.text,
//                                   password: cubit.passwordController.text,
//                                 );
//                               }
//                             },
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: Color(0xFF1C6758),
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(18),
//                               ),
//                             ),
//                             child: state is LoginLoadingState
//                                 ? CircularProgressIndicator(color: Colors.white)
//                                 : Text("Sign In", style: TextStyle(fontSize: 16, color: Colors.white)),
//                           ),
//                         ),
//                         const SizedBox(height: 20),
//                         Center(
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               const Text("Don't have an account?", style: TextStyle(color: Colors.grey)),
//                               TextButton(
//                                 onPressed: () {
//                                   Navigator.push(context, MaterialPageRoute(builder: (_) => RegisterScreen()));
//                                 },
//                                 child: const Text(
//                                   "Sign Up",
//                                   style: TextStyle(color: Color(0xFF1C6758)),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                         const SizedBox(height: 20),
//                         Row(children: <Widget>[
//                           Expanded(
//                             child: Divider(indent: 40, endIndent: 20),
//                           ),
//                           const SizedBox(width: 20),
//                           const Text("Or"),
//                           const SizedBox(width: 20),
//                           Expanded(
//                             child: Divider(indent: 20, endIndent: 40),
//                           ),
//                         ]),
//                         const SizedBox(height: 20),
//                         // Only Google login button remains:
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             OutlinedButton.icon(
//                               label: const Text('Google'),
//                               style: OutlinedButton.styleFrom(
//                                 foregroundColor: Colors.redAccent,
//                                 side: BorderSide(width: 1.0, color: Colors.redAccent.withAlpha(50)),
//                               ),
//                               icon: const Icon(Icons.g_mobiledata),
//                               onPressed: state is LoginLoadingState
//                                   ? null
//                                   : () {
//                                 cubit.signInWithGoogle(context: context);
//                               },
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:alzytonahh_jobs/core/login_cubbit/login_cubit.dart';
import 'package:alzytonahh_jobs/core/login_cubbit/login_state.dart';
import 'package:alzytonahh_jobs/features/auth/screens/register_screen/register_screen.dart';
import '../user_dashbored/home-layout.dart';
import 'forgot_password.dart';
import 'package:alzytonahh_jobs/utils/Theme.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => LoginCubit(),
      child: BlocConsumer<LoginCubit, LoginStates>(
        listener: (context, state) {
          if (state is LoginSuccessState) {
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => HomeLayout()));
          } else if (state is LoginErrorState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.error), backgroundColor: Colors.red),
            );
          }
        },
        builder: (context, state) {
          var cubit = LoginCubit.get(context);

          return Scaffold(
            body: Center(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25.0),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: Image.asset("images/login.jpg", height: 100),
                        ),
                        const SizedBox(height: 60),
                        TextFormField(
                          controller: cubit.emailController,
                          decoration: InputDecoration(
                            labelText: "Email",
                            hintText: "Enter your email",
                            prefixIcon: Icon(Icons.email_outlined),
                          ),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Please enter your email address';
                            }
                            if (!RegExp(r'\S+@\S+\.\S+').hasMatch(value)) {
                              return 'Please enter a valid email address';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 20),
                        TextFormField(
                          controller: cubit.passwordController,
                          obscureText: cubit.isPassword,
                          decoration: InputDecoration(
                            labelText: "Password",
                            hintText: "Enter your password",
                            prefixIcon: Icon(Icons.lock_open_outlined),
                            suffixIcon: IconButton(
                              icon: Icon(cubit.suffixIcon),
                              onPressed: () {
                                cubit.visiblePassword();
                              },
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Please enter your password';
                            }
                            if (value.length < 6) {
                              return 'Password must be at least 6 characters';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            TextButton(
                              onPressed: () {
                                Navigator.push(context, MaterialPageRoute(builder: (_) => ForgotPasswordScreen()));
                              },
                              child: const Text(
                                "Forgot password?",
                                style: TextStyle(color: Colors.grey),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: state is LoginLoadingState
                                ? null
                                : () {
                              if (_formKey.currentState!.validate()) {
                                cubit.login(
                                  email: cubit.emailController.text,
                                  password: cubit.passwordController.text,
                                );
                              }
                            },
                            child: state is LoginLoadingState
                                ? CircularProgressIndicator(color: Colors.white)
                                : Text("Sign In", style: TextStyle(fontSize: 16)),
                          ),
                        ),
                        const SizedBox(height: 20),
                        Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text("Don't have an account?", style: TextStyle(color: Colors.grey)),
                              TextButton(
                                onPressed: () {
                                  Navigator.push(context, MaterialPageRoute(builder: (_) => RegisterScreen()));
                                },
                                child: const Text(
                                  "Sign Up",
                                  style: TextStyle(color: Color(0xFF1C6758)),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),
                        Row(children: <Widget>[
                          Expanded(child: Divider(indent: 40, endIndent: 20)),
                          const SizedBox(width: 20),
                          const Text("Or"),
                          const SizedBox(width: 20),
                          Expanded(child: Divider(indent: 20, endIndent: 40)),
                        ]),
                        const SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            OutlinedButton.icon(
                              label: const Text('Google'),
                              icon: const Icon(Icons.g_mobiledata),
                              onPressed: state is LoginLoadingState
                                  ? null
                                  : () {
                                cubit.signInWithGoogle(context: context);
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
