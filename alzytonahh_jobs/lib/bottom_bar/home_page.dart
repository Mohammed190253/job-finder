import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../start_page/widgets/post_card.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Map<String, dynamic>> jobList = [];

  // Fetch job posts from Firestore
  Future<void> fetchJobs() async {
    try {
      QuerySnapshot snapshot = await FirebaseFirestore.instance.collection('jobs').get();
      List<Map<String, dynamic>> fetchedJobs = snapshot.docs.map((doc) {
        return doc.data() as Map<String, dynamic>;
      }).toList();

      setState(() {
        jobList = fetchedJobs;
      });
    } catch (e) {
      print('Error fetching jobs: $e');
    }
  }

  @override
  void initState() {
    super.initState();
    fetchJobs(); // Fetch job posts when the page is loaded
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Recommended Jobs')),
      body: jobList.isEmpty
          ? Center(child: CircularProgressIndicator()) // Show loading while fetching jobs
          : Padding(
            padding: const EdgeInsets.all(8.0),
            child: ListView.builder(
                    itemCount: jobList.length,
                    itemBuilder: (context, index) {
            return JobPostCard(post: jobList[index]);
                    },
                  ),
          ),
    );
  }
}
