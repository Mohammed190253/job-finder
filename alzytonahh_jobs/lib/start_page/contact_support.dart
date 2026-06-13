import 'package:flutter/material.dart';
import '../core/app_cubit/contact_support_page.dart';

class Terms extends StatelessWidget {
  const Terms({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final mainColor = theme.primaryColor;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Terms & Conditions"),
        centerTitle: true,
        // باقي الخصائص (الألوان/الأيقونات) تلقائيًا من الثيم
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Terms and Conditions",
              style: theme.textTheme.headlineSmall?.copyWith(
                color: mainColor,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            const Expanded(
              child: SingleChildScrollView(
                child: Text(
                  '''
Welcome to AL-ZAYTOONAH COMPANY's application!

Please read these terms and conditions carefully before using this app. By accessing or using the app, you agree to be bound by these terms. If you disagree with any part of these terms, please do not use our application.

1. Account Registration
- You must provide accurate, current, and complete information during the registration process.
- You are responsible for maintaining the confidentiality of your account credentials.

2. User Responsibilities
- You agree not to misuse the app or help anyone else to do so.
- You are solely responsible for any activity that occurs through your account.

3. Content
- You retain ownership of any content you upload, but grant us a license to use it as necessary for app functionality.
- AL-ZAYTOONAH COMPANY reserves the right to remove any content that violates our guidelines.

4. Privacy
- Your use of the app is also governed by our Privacy Policy. We value your privacy and strive to protect your personal information.

5. Termination
- AL-ZAYTOONAH COMPANY reserves the right to terminate or suspend access to our app immediately, without prior notice, for conduct that we believe violates these terms.

6. Modifications to Terms
- AL-ZAYTOONAH COMPANY reserves the right to modify these terms at any time. We will notify you of any changes by updating this page.

If you have any questions, please contact support.

Thank you for using our application!
                  ''',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
            Row(
              children: [
                const Text(
                  "If you have any questions, ",
                  style: TextStyle(fontSize: 16),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const ContactSupportPage()),
                    );
                  },
                  style: TextButton.styleFrom(
                    foregroundColor: mainColor,
                    textStyle: const TextStyle(
                      decoration: TextDecoration.underline,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  child: const Text("please contact support"),
                ),
                const Text(
                  ".",
                  style: TextStyle(fontSize: 16),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
