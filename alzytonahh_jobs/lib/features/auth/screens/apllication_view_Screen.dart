import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ApplicationViewScreen extends StatefulWidget {
  final String jobId;
  final String jobTitle;

  const ApplicationViewScreen({
    required this.jobId,
    required this.jobTitle,
    super.key,
  });

  @override
  _ApplicationViewScreenState createState() => _ApplicationViewScreenState();
}

class _ApplicationViewScreenState extends State<ApplicationViewScreen> {
  List<Map<String, dynamic>> applications = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchApplications();
  }

  Future<void> fetchApplications() async {
    try {
      print('Fetching applications for jobId: ${widget.jobId}');

      final snapshot = await FirebaseFirestore.instance
          .collection('applications')
          .where('postId', isEqualTo: widget.jobId)
          .get();

      print('Applications found: ${snapshot.docs.length}');

      final apps = await Future.wait(snapshot.docs.map((doc) async {
        final data = doc.data();
        final userId = data['userId'];
        print('Processing application from userId: $userId');

        final userSnapshot = await FirebaseFirestore.instance
            .collection('users')
            .doc(userId)
            .get();

        if (!userSnapshot.exists) {
          print('User document not found for userId: $userId');
        }

        final userData = userSnapshot.data();

        print('User data: $userData');

        return {
          'userName': userData?['fullName'] ?? 'Unknown',
          'email': userData?['email'] ?? '',
          'cvFileName': data['cvFileName'] ?? 'No CV',
          'cvUrl': data['cvUrl'] ?? '',
          'status': data['status'] ?? 'pending',
        };
      }));

      print('Fetched applications data: $apps');

      setState(() {
        applications = apps;
        isLoading = false;
      });
    } catch (e) {
      print('Error fetching applications: $e');
      setState(() => isLoading = false);
    }
  }

  Future<void> _openCvLink(String url) async {
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not open CV link')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Applicants for "${widget.jobTitle}"')),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : applications.isEmpty
          ? Center(child: Text('No applications yet.'))
          : ListView.builder(
        itemCount: applications.length,
        itemBuilder: (context, index) {
          final app = applications[index];
          return Card(
            margin: EdgeInsets.all(8),
            child: ListTile(
              leading: Icon(Icons.person),
              title: Text(app['userName']),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Email: ${app['email']}'),
                  Text('CV: ${app['cvFileName']}'),
                  Text('Status: ${app['status']}'),
                  if (app['cvUrl'] != null &&
                      app['cvUrl'].toString().isNotEmpty)
                    TextButton.icon(
                      onPressed: () =>
                          _openCvLink(app['cvUrl'].toString()),
                      icon: Icon(Icons.picture_as_pdf),
                      label: Text("View CV"),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
