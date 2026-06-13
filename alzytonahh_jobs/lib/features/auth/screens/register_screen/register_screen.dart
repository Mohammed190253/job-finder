// // Updated to match login theme colors with custom checkbox and white Sign Up text
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
//
// import 'package:alzytonahh_jobs/core/share/components.dart';
// import '../../../../core/app_cubit/cubit.dart';
// import '../../../../core/app_cubit/states.dart';
// import '../../../../user_dashbored/info-layout.dart';
// import '../company_screen.dart';
// import 'package:alzytonahh_jobs/start_page/terms.dart';
// import 'package:alzytonahh_jobs/utils/Theme.dart';
//
// class RegisterScreen extends StatefulWidget {
//   const RegisterScreen({super.key});
//
//   @override
//   State<RegisterScreen> createState() => _RegisterScreenState();
// }
//
// class _RegisterScreenState extends State<RegisterScreen> {
//   bool agree = false;
//
//   @override
//   Widget build(BuildContext context) {
//     final cubit = LogInCubit.get(context);
//
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Registration', style: TextStyle(color: Colors.white)),
//         centerTitle: true,
//         backgroundColor: Color(0xFF1C6758),
//         elevation: 0,
//         iconTheme: IconThemeData(color: Colors.white),
//       ),
//       body: BlocConsumer<LogInCubit, LogInStates>(
//         listener: (context, state) {
//           if (state is RegisterSuccessState) {
//             cubit.emailController.clear();
//             cubit.passwordController.clear();
//             cubit.confirmPasswordController.clear();
//             cubit.fullNameController.clear();
//             cubit.phoneController.clear();
//             cubit.locationController.clear();
//             cubit.companyNameController.clear();
//
//             if (cubit.selectedUserType == 'student') {
//               Navigator.pushReplacement(
//                 context,
//                 MaterialPageRoute(
//                     builder: (context) => ProfileFormPage(userType: cubit.selectedUserType)),
//               );
//             } else if (cubit.selectedUserType == 'company') {
//               Navigator.pushReplacement(
//                 context,
//                 MaterialPageRoute(builder: (context) => CompanyProfilePage()),
//               );
//             }
//           }
//
//           if (state is RegisterErrorState) {
//             showToast(
//               text: state.error.contains('email-already-in-use')
//                   ? 'This email is already registered.'
//                   : 'Registration failed. Please try again.',
//               state: ToastStates.ERROR,
//             );
//           }
//         },
//         builder: (context, state) {
//           return Center(
//             child: SingleChildScrollView(
//               child: Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 25.0),
//                 child: Form(
//                   key: cubit.formKey,
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Text(
//                         "Let's Get Started",
//                         style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500, color: Color(0xFF1C6758)),
//                       ),
//                       Text("Create an account to get all features", style: TextStyle(color: Colors.grey)),
//                       const SizedBox(height: 20),
//
//                       buildTextField(cubit.fullNameController, "Full Name", Icons.person_outline),
//                       const SizedBox(height: 20),
//
//                       buildTextField(cubit.emailController, "Email", Icons.email_outlined),
//                       const SizedBox(height: 20),
//
//                       buildPasswordField(cubit),
//                       const SizedBox(height: 20),
//
//                       buildConfirmPasswordField(cubit),
//                       const SizedBox(height: 20),
//
//                       DropdownButtonFormField<String>(
//                         value: cubit.selectedUserType,
//                         items: ['student', 'company'].map((type) {
//                           return DropdownMenuItem(
//                             value: type,
//                             child: Text(type[0].toUpperCase() + type.substring(1)),
//                           );
//                         }).toList(),
//                         onChanged: (value) => cubit.setUserType(value!),
//                         decoration: InputDecoration(
//                           labelText: 'Register as',
//                           prefixIcon: Icon(Icons.account_circle),
//                           enabledBorder: OutlineInputBorder(
//                             borderSide: BorderSide(color: Colors.black),
//                             borderRadius: BorderRadius.circular(18),
//                           ),
//                           focusedBorder: OutlineInputBorder(
//                             borderSide: BorderSide(color: Color(0xFF1C6758)),
//                             borderRadius: BorderRadius.circular(18),
//                           ),
//                         ),
//                       ),
//                       const SizedBox(height: 20),
//
//                       Row(
//                         children: [
//                           Checkbox(
//                             value: cubit.isChecked,
//                             onChanged: (value) => cubit.toggleCheckbox(value!),
//                             activeColor: Color(0xFF1C6758),
//                           ),
//                           Expanded(
//                             child: Wrap(
//                               crossAxisAlignment: WrapCrossAlignment.center,
//                               children: [
//                                 const Text(
//                                   'Agree to our privacy & policy ',
//                                   overflow: TextOverflow.ellipsis,
//                                   style: TextStyle(fontSize: 12),
//                                 ),
//                                 TextButton(
//                                   onPressed: () => Navigator.push(
//                                     context,
//                                     MaterialPageRoute(builder: (context) => const Terms()),
//                                   ),
//                                   child: const Text(
//                                     'Terms & Conditions',
//                                     style: TextStyle(fontSize: 12, color: Color(0xFF1C6758)),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),
//                       const SizedBox(height: 20),
//
//                       SizedBox(
//                         width: double.infinity,
//                         height: 50,
//                         child: state is RegisterLoadingState
//                             ? const Center(child: CircularProgressIndicator())
//                             : ElevatedButton(
//                           onPressed: cubit.isChecked && cubit.formKey.currentState!.validate()
//                               ? () => cubit.registerUser(
//                             email: cubit.emailController.text,
//                             password: cubit.passwordController.text,
//                             userType: cubit.selectedUserType,
//                           )
//                               : null,
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: Color(0xFF1C6758),
//                           ),
//                           child: const Text("Sign Up", style: TextStyle(color: Colors.white)),
//                         ),
//                       ),
//                       const SizedBox(height: 20),
//
//                       Center(
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             const Text("Already have an account? ", style: TextStyle(color: Colors.grey)),
//                             GestureDetector(
//                               onTap: () => Navigator.pop(context),
//                               child: const Text("Sign In", style: TextStyle(color: Color(0xFF1C6758))),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   Widget buildTextField(TextEditingController controller, String label, IconData icon) {
//     return TextFormField(
//       controller: controller,
//       decoration: InputDecoration(
//         labelText: label,
//         labelStyle: TextStyle(color: Colors.grey),
//         hintText: "Enter your $label",
//         prefixIcon: Icon(icon, color: Colors.black),
//         enabledBorder: OutlineInputBorder(
//           borderSide: BorderSide(width: 1, color: Colors.black),
//           borderRadius: BorderRadius.circular(18),
//         ),
//         focusedBorder: OutlineInputBorder(
//           borderSide: BorderSide(width: 1.5, color: Color(0xFF1C6758)),
//           borderRadius: BorderRadius.circular(18),
//         ),
//         floatingLabelBehavior: FloatingLabelBehavior.always,
//       ),
//       validator: (value) {
//         if (value == null || value.trim().isEmpty) {
//           return 'Please enter your $label';
//         }
//         return null;
//       },
//     );
//   }
//
//   Widget buildPasswordField(LogInCubit cubit) {
//     return TextFormField(
//       controller: cubit.passwordController,
//       obscureText: cubit.isPassword,
//       decoration: InputDecoration(
//         labelText: "Password",
//         labelStyle: TextStyle(color: Colors.grey),
//         hintText: "Enter your Password",
//         prefixIcon: Icon(Icons.lock_open_outlined, color: Colors.black),
//         suffixIcon: IconButton(
//           icon: Icon(cubit.isPassword ? Icons.visibility_off : Icons.visibility, color: Color(0xFF1C6758)),
//           onPressed: cubit.PasswordVisibilityState,
//         ),
//         enabledBorder: OutlineInputBorder(
//           borderSide: BorderSide(width: 1, color: Colors.black),
//           borderRadius: BorderRadius.circular(18),
//         ),
//         focusedBorder: OutlineInputBorder(
//           borderSide: BorderSide(width: 1.5, color: Color(0xFF1C6758)),
//           borderRadius: BorderRadius.circular(18),
//         ),
//         floatingLabelBehavior: FloatingLabelBehavior.always,
//       ),
//       validator: (value) {
//         if (value == null || value.trim().isEmpty) {
//           return 'Please enter your password';
//         }
//         if (value.length < 6) {
//           return 'Password must be at least 6 characters';
//         }
//         return null;
//       },
//     );
//   }
//
//   Widget buildConfirmPasswordField(LogInCubit cubit) {
//     return TextFormField(
//       controller: cubit.confirmPasswordController,
//       obscureText: cubit.isPassword,
//       decoration: InputDecoration(
//         labelText: "Confirm Password",
//         labelStyle: TextStyle(color: Colors.grey),
//         hintText: "Re-enter Your password",
//         prefixIcon: Icon(Icons.lock_open_outlined, color: Colors.black),
//         enabledBorder: OutlineInputBorder(
//           borderSide: BorderSide(width: 1, color: Colors.black),
//           borderRadius: BorderRadius.circular(18),
//         ),
//         focusedBorder: OutlineInputBorder(
//           borderSide: BorderSide(width: 1.5, color: Color(0xFF1C6758)),
//           borderRadius: BorderRadius.circular(18),
//         ),
//         floatingLabelBehavior: FloatingLabelBehavior.always,
//       ),
//       validator: (value) {
//         if (value == null || value.trim().isEmpty) {
//           return 'Please confirm your password';
//         }
//         if (value != cubit.passwordController.text) {
//           return 'Passwords do not match';
//         }
//         return null;
//       },
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:alzytonahh_jobs/core/share/components.dart';
import '../../../../core/app_cubit/cubit.dart';
import '../../../../core/app_cubit/states.dart';
import '../../../../user_dashbored/info-layout.dart';
import '../company_screen.dart';
import 'package:alzytonahh_jobs/start_page/terms.dart';
import 'package:alzytonahh_jobs/utils/Theme.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  @override
  Widget build(BuildContext context) {
    final cubit = LogInCubit.get(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Registration'),
        centerTitle: true,
      ),
      body: BlocConsumer<LogInCubit, LogInStates>(
        listener: (context, state) {
          if (state is RegisterSuccessState) {
            cubit.emailController.clear();
            cubit.passwordController.clear();
            cubit.confirmPasswordController.clear();
            cubit.fullNameController.clear();
            cubit.phoneController.clear();
            cubit.locationController.clear();
            cubit.companyNameController.clear();

            if (cubit.selectedUserType == 'student') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                    builder: (context) => ProfileFormPage(userType: cubit.selectedUserType)),
              );
            } else if (cubit.selectedUserType == 'company') {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => CompanyProfilePage()),
              );
            }
          }

          if (state is RegisterErrorState) {
            showToast(
              text: state.error.contains('email-already-in-use')
                  ? 'This email is already registered.'
                  : 'Registration failed. Please try again.',
              state: ToastStates.ERROR,
            );
          }
        },
        builder: (context, state) {
          return Center(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25.0),
                child: Form(
                  key: cubit.formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Let's Get Started",
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500, color: mainColor),
                      ),
                      Text("Create an account to get all features", style: TextStyle(color: Colors.grey)),
                      const SizedBox(height: 20),

                      // Text Fields - No border styling needed!
                      buildTextField(cubit.fullNameController, "Full Name", Icons.person_outline),
                      const SizedBox(height: 20),

                      buildTextField(cubit.emailController, "Email", Icons.email_outlined),
                      const SizedBox(height: 20),

                      buildPasswordField(cubit),
                      const SizedBox(height: 20),

                      buildConfirmPasswordField(cubit),
                      const SizedBox(height: 20),

                      DropdownButtonFormField<String>(
                        value: cubit.selectedUserType,
                        items: ['student', 'company'].map((type) {
                          return DropdownMenuItem(
                            value: type,
                            child: Text(type[0].toUpperCase() + type.substring(1)),
                          );
                        }).toList(),
                        onChanged: (value) => cubit.setUserType(value!),
                        decoration: InputDecoration(
                          labelText: 'Register as',
                          prefixIcon: Icon(Icons.account_circle),
                          // لا داعي لتعريف الحدود هنا أيضاً
                        ),
                      ),
                      const SizedBox(height: 20),

                      Row(
                        children: [
                          Checkbox(
                            value: cubit.isChecked,
                            onChanged: (value) => cubit.toggleCheckbox(value!),
                            activeColor: mainColor,
                          ),
                          Expanded(
                            child: Wrap(
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                const Text(
                                  'Agree to our privacy & policy ',
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(fontSize: 12),
                                ),
                                TextButton(
                                  onPressed: () => Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (context) => const Terms()),
                                  ),
                                  child: const Text(
                                    'Terms & Conditions',
                                    style: TextStyle(fontSize: 12, color: mainColor),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),

                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: state is RegisterLoadingState
                            ? const Center(child: CircularProgressIndicator())
                            : ElevatedButton(
                          onPressed: cubit.isChecked && cubit.formKey.currentState!.validate()
                              ? () => cubit.registerUser(
                            email: cubit.emailController.text,
                            password: cubit.passwordController.text,
                            userType: cubit.selectedUserType,
                          )
                              : null,
                          child: const Text("Sign Up"),
                        ),
                      ),
                      const SizedBox(height: 20),

                      Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text("Already have an account? ", style: TextStyle(color: Colors.grey)),
                            GestureDetector(
                              onTap: () => Navigator.pop(context),
                              child: const Text("Sign In", style: TextStyle(color: mainColor)),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget buildTextField(TextEditingController controller, String label, IconData icon) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        hintText: "Enter your $label",
        prefixIcon: Icon(icon),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'Please enter your $label';
        }
        return null;
      },
    );
  }

  Widget buildPasswordField(LogInCubit cubit) {
    return TextFormField(
      controller: cubit.passwordController,
      obscureText: cubit.isPassword,
      decoration: InputDecoration(
        labelText: "Password",
        hintText: "Enter your Password",
        prefixIcon: Icon(Icons.lock_open_outlined),
        suffixIcon: IconButton(
          icon: Icon(cubit.isPassword ? Icons.visibility_off : Icons.visibility, color: mainColor),
          onPressed: cubit.PasswordVisibilityState,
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
    );
  }

  Widget buildConfirmPasswordField(LogInCubit cubit) {
    return TextFormField(
      controller: cubit.confirmPasswordController,
      obscureText: cubit.isPassword,
      decoration: InputDecoration(
        labelText: "Confirm Password",
        hintText: "Re-enter Your password",
        prefixIcon: Icon(Icons.lock_open_outlined),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'Please confirm your password';
        }
        if (value != cubit.passwordController.text) {
          return 'Passwords do not match';
        }
        return null;
      },
    );
  }
}
