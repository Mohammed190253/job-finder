// import 'package:flutter/material.dart';
// import 'package:alzytonahh_jobs/utils/Theme.dart';
//
// class ContactSupportPage extends StatelessWidget {
//   const ContactSupportPage({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final nameController = TextEditingController();
//     final emailController = TextEditingController();
//     final messageController = TextEditingController();
//
//     const borderColor = Color(0xFF1C6758);
//
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Contact Support", style: TextStyle(color: Colors.black)),
//         centerTitle: true,
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//         iconTheme: IconThemeData(color: Colors.black),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 16.0),
//         child: Card(
//           elevation: 2,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(18),
//           ),
//           child: Padding(
//             padding: const EdgeInsets.all(18.0),
//             child: SingleChildScrollView(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     "We're here to help!",
//                     style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                       color: borderColor,
//                     ),
//                   ),
//                   SizedBox(height: 10),
//                   Text(
//                     "Fill out the form below and we'll get back to you as soon as possible.",
//                     style: TextStyle(color: AppColors.grey, fontSize: 14),
//                   ),
//                   SizedBox(height: 20),
//                   TextFormField(
//                     controller: nameController,
//                     decoration: InputDecoration(
//                       labelText: "Full Name",
//                       prefixIcon: Icon(Icons.person, color: borderColor),
//                       enabledBorder: OutlineInputBorder(
//                         borderSide: BorderSide(color: borderColor),
//                         borderRadius: BorderRadius.circular(18),
//                       ),
//                       focusedBorder: OutlineInputBorder(
//                         borderSide: BorderSide(color: borderColor, width: 2),
//                         borderRadius: BorderRadius.circular(18),
//                       ),
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(18),
//                       ),
//                     ),
//                   ),
//                   SizedBox(height: 16),
//                   TextFormField(
//                     controller: emailController,
//                     decoration: InputDecoration(
//                       labelText: "Email",
//                       prefixIcon: Icon(Icons.email, color: borderColor),
//                       enabledBorder: OutlineInputBorder(
//                         borderSide: BorderSide(color: borderColor),
//                         borderRadius: BorderRadius.circular(18),
//                       ),
//                       focusedBorder: OutlineInputBorder(
//                         borderSide: BorderSide(color: borderColor, width: 2),
//                         borderRadius: BorderRadius.circular(18),
//                       ),
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(18),
//                       ),
//                     ),
//                     keyboardType: TextInputType.emailAddress,
//                   ),
//                   SizedBox(height: 16),
//                   TextFormField(
//                     controller: messageController,
//                     decoration: InputDecoration(
//                       labelText: "Message",
//                       prefixIcon: Icon(Icons.message, color: borderColor),
//                       enabledBorder: OutlineInputBorder(
//                         borderSide: BorderSide(color: borderColor),
//                         borderRadius: BorderRadius.circular(18),
//                       ),
//                       focusedBorder: OutlineInputBorder(
//                         borderSide: BorderSide(color: borderColor, width: 2),
//                         borderRadius: BorderRadius.circular(18),
//                       ),
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(18),
//                       ),
//                     ),
//                     maxLines: 5,
//                   ),
//                   SizedBox(height: 20),
//                   SizedBox(
//                     width: double.infinity,
//                     height: 50,
//                     child: ElevatedButton(
//                       onPressed: () {
//                         ScaffoldMessenger.of(context).showSnackBar(
//                           SnackBar(content: Text('Your message has been sent!')),
//                         );
//                       },
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: borderColor,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(18),
//                         ),
//                       ),
//                       child: Text(
//                         "Send",
//                         style: TextStyle(fontSize: 16, color: Colors.white),
//                       ),
//                     ),
//                   )
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:alzytonahh_jobs/utils/Theme.dart';

class ContactSupportPage extends StatelessWidget {
  const ContactSupportPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final nameController = TextEditingController();
    final emailController = TextEditingController();
    final messageController = TextEditingController();

    // استخدم اللون الأساسي من الثيم
    final borderColor = theme.primaryColor;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Contact Support",
          style: theme.appBarTheme.titleTextStyle ??
              TextStyle(
                color: theme.appBarTheme.foregroundColor ?? theme.primaryColor,
                fontWeight: FontWeight.bold,
              ),
        ),
        centerTitle: true,
        backgroundColor: theme.appBarTheme.backgroundColor ?? theme.primaryColor,
        elevation: theme.appBarTheme.elevation ?? 0,
        iconTheme: theme.appBarTheme.iconTheme ??
            IconThemeData(color: theme.primaryColor),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 16.0),
        child: Card(
          color: theme.cardColor,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          child: Padding(
            padding: const EdgeInsets.all(18.0),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "We're here to help!",
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: borderColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Fill out the form below and we'll get back to you as soon as possible.",
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.hintColor,
                    ),
                  ),
                  SizedBox(height: 20),
                  TextFormField(
                    controller: nameController,
                    decoration: InputDecoration(
                      labelText: "Full Name",
                      prefixIcon: Icon(Icons.person, color: borderColor),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: borderColor),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: borderColor, width: 2),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                  ),
                  SizedBox(height: 16),
                  TextFormField(
                    controller: emailController,
                    decoration: InputDecoration(
                      labelText: "Email",
                      prefixIcon: Icon(Icons.email, color: borderColor),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: borderColor),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: borderColor, width: 2),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                    keyboardType: TextInputType.emailAddress,
                  ),
                  SizedBox(height: 16),
                  TextFormField(
                    controller: messageController,
                    decoration: InputDecoration(
                      labelText: "Message",
                      prefixIcon: Icon(Icons.message, color: borderColor),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: borderColor),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: borderColor, width: 2),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                    maxLines: 5,
                  ),
                  SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Your message has been sent!')),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: borderColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),
                      child: Text(
                        "Send",
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ) ??
                            TextStyle(fontSize: 16, color: Colors.white),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
