// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:project/start_page/widgets/custom-text-filed.dart';
// import '../core/app_cubit/cubit.dart';
// import '../core/app_cubit/states.dart';
// import '../user_dashbored/info-layout.dart';
// import 'terms.dart';
//
// class RegisterScreen extends StatelessWidget {
//
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocConsumer<LogInCubit, LogInStates>(
//       listener: (context, state) {
//         if (state is LogInSuccessState) {
//           Navigator.pushAndRemoveUntil(
//             context,
//             MaterialPageRoute(builder: (context) => ProfileFormPage()),
//                 (route) => false,
//           );
//         } else if (state is LogInErrorState) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(content: Text(state.error)),
//           );
//         }
//       },
//       builder: (context, state) {
//         var cubit = LogInCubit.get(context);
//
//         return Scaffold(
//           appBar: AppBar(
//             title: const Text('Create Account'),
//             centerTitle: true,
//           ),
//           body: SingleChildScrollView(
//             child: Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Form(
//                 key: formKey,
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.stretch,
//                   children: [
//                     // Email Field
//                     CustomTextField(
//                       controller: emailController,
//                       type: TextInputType.emailAddress,
//                       validate: (value) {
//                         if (value!.isEmpty) {
//                           return 'Email must not be empty';
//                         }
//                         return null;
//                       },
//                       label: 'Email',
//                       prefixIcon: Icons.email,
//                     ),
//                     const SizedBox(height: 20),
//
//                     // Password Field
//                     CustomTextField(
//                       controller: passwordController,
//                       type: TextInputType.visiblePassword,
//                       validate: (value) {
//                         if (value!.isEmpty) {
//                           return 'Password is too short';
//                         }
//                         return null;
//                       },
//                       label: 'Password',
//                       isPassword: LogInCubit.get(context).isPassword,
//                       onSuffixPressed: () {
//                         LogInCubit.get(context).PasswordVisibilityState(); // Toggle visibility
//                       },
//                       prefixIcon: Icons.lock,
//                       suffixIcon: LogInCubit.get(context).suffix, // Pass the current suffix icon
//                     ),
//                     const SizedBox(height: 20),
//
//                     // Confirm Password Field
//                     CustomTextField(
//                       controller: confirmPasswordController, // Use separate controller
//                       type: TextInputType.visiblePassword,
//                       validate: (value) {
//                         if (value == null || value.isEmpty) {
//                           return 'Confirm password is required';
//                         }
//                         if (value != passwordController.text) {
//                           return 'Passwords do not match';
//                         }
//                         return null;
//                       },
//                       label: 'Confirm Password',
//                       isPassword: LogInCubit.get(context).isPassword,
//                       onSuffixPressed: () {
//                         LogInCubit.get(context).PasswordVisibilityState();
//                       },
//                       onSubmit: (value) {
//                         if (formKey.currentState!.validate()) {
//                           LogInCubit.get(context).userLogin(
//                             email: emailController.text,
//                             password: passwordController.text,
//                           );
//                         }
//                       },
//                       prefixIcon: Icons.lock,
//                       suffixIcon: LogInCubit.get(context).suffix,
//                       toggleVisibility: cubit.PasswordVisibilityState,
//
//                     ),
//
//                     const SizedBox(height: 20),
//
//                     // Terms Agreement
//                     Row(
//                       children: [
//                         Checkbox(
//                           value: cubit.isChecked,
//                           onChanged: (value) {
//                             cubit.toggleCheckbox(value!); // Update isChecked
//                           },
//                         ),
//                         const Text(
//                           'I agree to the',
//                           style: TextStyle(fontSize: 7.0),
//                         ),
//                         TextButton(
//                           onPressed: () => Navigator.push(
//                             context,
//                             MaterialPageRoute(builder: (context) => const Terms()),
//                           ),
//                           child: const Text(
//                             'Terms & Conditions',
//                             style: TextStyle(fontSize: 7.0),
//                           ),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 20),
//
//                     // Registration Button
//                     state is LogInLoadingState
//                         ? const Center(child: CircularProgressIndicator())
//                         : defaultButton(
//                       text: 'Create Account',
//                       onPressed: () {
//                         if (formKey.currentState!.validate() && cubit.isChecked) {
//                           cubit.registerUser(
//                             email: emailController.text,
//                             password: passwordController.text,
//                           );
//                         } else if (!cubit.isChecked) {
//                           ScaffoldMessenger.of(context).showSnackBar(
//                             const SnackBar(content: Text('Please accept terms & conditions')),
//                           );
//                         }
//                       },
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }
// }