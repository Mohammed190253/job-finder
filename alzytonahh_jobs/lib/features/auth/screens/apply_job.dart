import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:alzytonahh_jobs/utils/Theme.dart'; // تأكد من هذا الاستيراد

class JobDetailsScreen extends StatefulWidget {
  final Map<String, dynamic> jobDetails;

  const JobDetailsScreen({super.key, required this.jobDetails});

  @override
  State<JobDetailsScreen> createState() => _JobDetailsScreenState();
}

class _JobDetailsScreenState extends State<JobDetailsScreen> {
  File? cvFile;
  bool isUploading = false;

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final cityController = TextEditingController();
  final messageController = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadUserData();
  }

  Future<void> loadUserData() async {
    final userId = FirebaseAuth.instance.currentUser?.uid;
    if (userId != null) {
      final userDoc = await FirebaseFirestore.instance.collection('users').doc(userId).get();
      final data = userDoc.data();
      if (data != null) {
        nameController.text = data['fullName'] ?? '';
        emailController.text = data['email'] ?? '';
        phoneController.text = data['phone'] ?? '';
        cityController.text = data['location'] ?? '';
      }
    }
  }

  Future<void> pickCvFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'doc', 'docx'],
    );
    if (result != null && result.files.single.path != null) {
      setState(() {
        cvFile = File(result.files.single.path!);
      });
    }
  }

  Future<String?> uploadCvFile(File file) async {
    try {
      final userId = FirebaseAuth.instance.currentUser?.uid;
      final fileName = 'cv_${DateTime.now().millisecondsSinceEpoch}.pdf';
      final ref = FirebaseStorage.instance.ref().child('cvs/$userId/$fileName');
      await ref.putFile(file);
      return await ref.getDownloadURL();
    } catch (e) {
      print('Error uploading CV: $e');
      return null;
    }
  }

  Future<void> submitApplication() async {
    if (cvFile == null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Please upload your CV')));
      return;
    }

    setState(() => isUploading = true);
    final cvUrl = await uploadCvFile(cvFile!);
    final userId = FirebaseAuth.instance.currentUser?.uid;

    if (cvUrl != null && userId != null) {
      await FirebaseFirestore.instance.collection('applications').add({
        'userId': userId,
        'postId': widget.jobDetails['id'],
        'cvUrl': cvUrl,
        'cvFileName': cvFile!.path.split('/').last,
        'status': 'pending',
        'timestamp': FieldValue.serverTimestamp(),
        'fullName': nameController.text.trim(),
        'email': emailController.text.trim(),
        'phone': phoneController.text.trim(),
        'city': cityController.text.trim(),
        'message': messageController.text.trim(),
        'jobId': widget.jobDetails['id'],
      });

      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Application submitted successfully')));
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Failed to apply. Try again.')));
    }

    setState(() => isUploading = false);
  }

  Widget buildTextField(String label, TextEditingController controller,
      {TextInputType? type, bool readOnly = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: TextFormField(
        controller: controller,
        keyboardType: type ?? TextInputType.text,
        readOnly: readOnly,
        style: readOnly ? TextStyle(color: Colors.grey[700]) : null,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final job = widget.jobDetails;

    return Scaffold(
      appBar: AppBar(title: Text('Job Details')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(job['title'] ?? 'No Title', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Text("Company: ${job['companyName'] ?? 'N/A'}"),
            Text("Location: ${job['location'] ?? 'N/A'}"),
            Text("Job Type: ${job['jobType'] ?? 'N/A'}"),
            Text("Job Description: ${job['description'] ?? 'N/A'}"),

            SizedBox(height: 20),
            Divider(),
            Text("Apply Now", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 16),

            // أول أربع حقول قراءة فقط:
            buildTextField("Full Name*", nameController, readOnly: true),
            buildTextField("Email*", emailController, type: TextInputType.emailAddress, readOnly: true),
            buildTextField("Phone Number*", phoneController, type: TextInputType.phone, readOnly: true),
            buildTextField("City*", cityController, readOnly: true),

            SizedBox(height: 16),
            Text("Resume / CV *", style: TextStyle(fontWeight: FontWeight.bold)),
            ElevatedButton.icon(
              onPressed: pickCvFile,
              icon: Icon(Icons.attach_file, color: mainColor),
              label: Text(cvFile == null ? 'Upload CV' : 'Change CV', style: TextStyle(color: mainColor)),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.white),
            ),
            if (cvFile != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text("Selected: ${cvFile!.path.split('/').last}"),
              ),

            SizedBox(height: 16),
            Text("Message to the Hiring Team", style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            TextField(
              controller: messageController,
              maxLines: 5,
              decoration: InputDecoration(
                hintText: "Let the company know why you're interested...",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 24),
            ElevatedButton(
              onPressed: isUploading ? null : submitApplication,
              child: isUploading
                  ? CircularProgressIndicator(color: Colors.white)
                  : Text("Submit Application"),
              style: ElevatedButton.styleFrom(
                backgroundColor: mainColor,
                minimumSize: Size(double.infinity, 50),
              ),
            )
          ],
        ),
      ),
    );
  }
}
