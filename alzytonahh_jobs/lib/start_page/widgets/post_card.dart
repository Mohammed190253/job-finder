import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../../features/auth/screens/apply_job.dart'; // Your JobDetailsScreen

class JobPostCard extends StatefulWidget {
  final Map<String, dynamic> post;

  const JobPostCard({super.key, required this.post});

  @override
  State<JobPostCard> createState() => _JobPostCardState();
}

class _JobPostCardState extends State<JobPostCard> {
  String userType = ''; // student or company
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    getUserType();
  }

  Future<void> getUserType() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid != null) {
      final doc = await FirebaseFirestore.instance.collection('users').doc(uid).get();
      final data = doc.data();
      setState(() {
        userType = data?['userType'] ?? 'student'; // fallback to student
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final title = widget.post['title'] ?? 'No title';
    final companyName = widget.post['companyName'] ?? 'No company';
    final experienceRequired = widget.post['experienceRequired'] ?? false;
    final Timestamp? createdAtTimestamp = widget.post['createdAt'];
    String timeAgo = '';

    if (createdAtTimestamp != null) {
      final createdAt = createdAtTimestamp.toDate();
      final difference = DateTime.now().difference(createdAt);
      if (difference.inDays > 0) {
        timeAgo = '${difference.inDays} day${difference.inDays > 1 ? 's' : ''} ago';
      } else if (difference.inHours > 0) {
        timeAgo = '${difference.inHours} hour${difference.inHours > 1 ? 's' : ''} ago';
      } else if (difference.inMinutes > 0) {
        timeAgo = '${difference.inMinutes} minute${difference.inMinutes > 1 ? 's' : ''} ago';
      } else {
        timeAgo = 'Just now';
      }
    }

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title,
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                          overflow: TextOverflow.ellipsis),
                      Text(companyName,
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                          overflow: TextOverflow.ellipsis),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.location_on, size: 18),
                SizedBox(width: 4),
                Text(widget.post['location'] ?? 'Location'),
              ],
            ),
            SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.work, size: 18),
                SizedBox(width: 4),
                Text(widget.post['jobType'] ?? 'Job Type'),
              ],
            ),
            SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.work_outline, size: 18),
                SizedBox(width: 4),
                Text(experienceRequired ? "Experience required" : "No experience required"),
              ],
            ),
            SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.access_time, size: 18),
                SizedBox(width: 4),
                Text(timeAgo),
              ],
            ),
            SizedBox(height: 8),

            // Show only if user is student and loading finished
            if (!isLoading && userType == 'student')
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => JobDetailsScreen(jobDetails: widget.post),
                    ),
                  );
                },
                child: Text('Apply'),
              ),
          ],
        ),
      ),
    );
  }
}
