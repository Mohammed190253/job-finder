import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:image_picker/image_picker.dart';

import '../../../user_dashbored/home-layout.dart';

class ProfileFormPage extends StatefulWidget {
  @override
  _ProfileFormPageState createState() => _ProfileFormPageState();
}

class _ProfileFormPageState extends State<ProfileFormPage> {
  final formKey = GlobalKey<FormState>();
  final fullNameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final locationController = TextEditingController();

  List<String> selectedInterests = [];
  File? profileImage;
  String? profileImageUrl;
  String? cvFileName;
  String? cvFileUrl; // رابط ملف الـCV في Firebase Storage

  final List<String> allInterests = [
    'Coffee',
    'Coding',
    'Barista',
    'Burger Restaurant',
    'Sales',
    'Fashion',
    'Software Development',
    'Data Science',
    'UI/UX Design',
    'Cybersecurity',
    'Product Management',
    'Marketing',
    'Finance',
    'HR Management',
    'Sales',
    'Project Management',
    'Accounting',
    'Graphic Design',
    'AI & Machine Learning',
    'Cloud Computing',
    'Network Engineering',
    'Customer Support',
    'Business Analysis',
    'Legal Services',
    'Healthcare',
    'Digital Marketing',
    'Consulting',
    'Engineering (Mechanical)',
    'Engineering (Civil)',
    'Supply Chain Management',
    'Education & Training',
    'Writing & Content Creation',
    'Operations Management',
    'Retail Management',
    'Event Planning',
    'Research & Development'
  ];

  Future<void> pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        profileImage = File(picked.path);
      });
    }
  }

  Future<String?> uploadFileToStorage(File file, String path) async {
    try {
      final ref = FirebaseStorage.instance.ref().child(path);
      final uploadTask = ref.putFile(file);
      final snapshot = await uploadTask;
      return await snapshot.ref.getDownloadURL();
    } catch (e) {
      print("Upload error: $e");
      return null;
    }
  }

  Future<void> pickAndUploadCV() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'doc', 'docx'],
    );

    if (result != null && result.files.single.path != null) {
      final file = File(result.files.single.path!);
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('User not logged in')),
        );
        return;
      }
      String path = 'cv_files/${user.uid}/${DateTime.now().millisecondsSinceEpoch}_${result.files.single.name}';
      final url = await uploadFileToStorage(file, path);

      if (url != null) {
        setState(() {
          cvFileName = result.files.single.name;
          cvFileUrl = url;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('CV uploaded successfully')),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to upload CV')),
        );
      }
    }
  }

  Future<String?> uploadProfileImage(String uid) async {
    if (profileImage == null) return null;

    try {
      String path = 'profile_images/$uid.jpg';
      return await uploadFileToStorage(profileImage!, path);
    } catch (e) {
      print("Image upload error: $e");
      return null;
    }
  }

  Future<void> saveToFirebase() async {
    if (!formKey.currentState!.validate()) return;

    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('User not logged in')),
      );
      return;
    }

    try {
      final imageUrl = await uploadProfileImage(user.uid);

      await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
        'fullName': fullNameController.text,
        'email': emailController.text,
        'phone': phoneController.text,
        'location': locationController.text,
        'interests': selectedInterests,
        'cvFileName': cvFileName,
        'cvFileUrl': cvFileUrl,           // تخزين رابط ملف الـCV
        'profileImage': imageUrl,
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Profile saved successfully!')),
      );

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => HomeLayout()),
      );
    } catch (e) {
      print('Saving to Firebase failed: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error saving profile: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Profile Form")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: formKey,
          child: ListView(
            children: [
              if (profileImage != null)
                CircleAvatar(
                  backgroundImage: FileImage(profileImage!),
                  radius: 40,
                ),
              TextButton.icon(
                icon: Icon(Icons.photo),
                label: Text('Choose Profile Picture'),
                onPressed: pickImage,
              ),
              TextFormField(
                controller: fullNameController,
                decoration: InputDecoration(labelText: 'Full Name'),
                validator: (value) => value!.isEmpty ? 'Enter full name' : null,
              ),
              SizedBox(height: 10),
              TextFormField(
                controller: emailController,
                decoration: InputDecoration(labelText: 'Email'),
                keyboardType: TextInputType.emailAddress,
                validator: (value) => value!.isEmpty ? 'Enter email' : null,
              ),
              SizedBox(height: 10),
              TextFormField(
                controller: phoneController,
                decoration: InputDecoration(labelText: 'Phone'),
                keyboardType: TextInputType.phone,
                validator: (value) => value!.isEmpty ? 'Enter phone number' : null,
              ),
              SizedBox(height: 10),
              TextFormField(
                controller: locationController,
                decoration: InputDecoration(labelText: 'Location'),
              ),
              SizedBox(height: 20),
              Text("Select Your Interests", style: TextStyle(fontWeight: FontWeight.bold)),
              Wrap(
                spacing: 10,
                children: allInterests.map((interest) {
                  return FilterChip(
                    label: Text(interest),
                    selected: selectedInterests.contains(interest),
                    onSelected: (selected) {
                      setState(() {
                        if (selected) {
                          selectedInterests.add(interest);
                        } else {
                          selectedInterests.remove(interest);
                        }
                      });
                    },
                  );
                }).toList(),
              ),
              SizedBox(height: 20),
              TextButton.icon(
                icon: Icon(Icons.upload_file),
                label: Text('Upload CV'),
                onPressed: pickAndUploadCV,
              ),
              if (cvFileName != null) Text('Selected File: $cvFileName'),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: saveToFirebase,
                child: Text("Submit"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
