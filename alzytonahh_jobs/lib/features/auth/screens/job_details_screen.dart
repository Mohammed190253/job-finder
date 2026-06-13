import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../models/job_model.dart';

class JobDetailsScreen extends StatelessWidget {
  final JobModel job;
  const JobDetailsScreen({required this.job});

  // Function to open email app
  Future<void> _applyJob() async {
    final Uri emailLaunchUri = Uri(
        scheme: 'mailto',
        path: job.companyEmail,
        queryParameters: {
          'subject': 'Application for Job: ${job.title}',
          'body': 'Dear Hiring Manager,\n\nI am interested in applying for the position of ${job.title}. Please find my CV attached.\n\nBest regards,\n[Your Name]'
        }
    );

    final url = emailLaunchUri.toString();

    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch email client';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(job.title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Text(job.requirements),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _applyJob,
              child: Text('Apply for this Job'),
            ),
          ],
        ),
      ),
    );
  }
}
