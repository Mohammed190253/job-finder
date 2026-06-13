import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:image_picker/image_picker.dart';
import 'home-layout.dart';

class ProfileFormPage extends StatefulWidget {
  final String userType;
  const ProfileFormPage({Key? key, required this.userType}) : super(key: key);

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

  final List<String> allInterests = [
    'Coffee', 'Coding', 'Barista', 'Burger Restaurant', 'Sales', 'Fashion',
    'Software Development', 'Data Science', 'UI/UX Design', 'Cybersecurity',
    'Product Management', 'Marketing', 'Finance', 'HR Management', 'Sales',
    'Project Management', 'Accounting', 'Graphic Design', 'AI & Machine Learning',
    'Cloud Computing', 'Network Engineering', 'Customer Support', 'Business Analysis',
    'Legal Services', 'Healthcare', 'Digital Marketing', 'Consulting',
    'Engineering (Mechanical)', 'Engineering (Civil)', 'Supply Chain Management',
    'Education & Training', 'Writing & Content Creation', 'Operations Management',
    'Retail Management', 'Event Planning', 'Research & Development'
  ];

  Future<void> pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        profileImage = File(picked.path);
      });
    }
  }

  Future<String?> uploadProfileImage(String uid) async {
    if (profileImage == null) return null;
    try {
      final ref = FirebaseStorage.instance.ref().child('profile_images/$uid.jpg');
      await ref.putFile(profileImage!);
      return await ref.getDownloadURL();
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
        'profileImageUrl': imageUrl,
        'userType': widget.userType,
      });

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

  Future<void> pickCV() async {
    final result = await FilePicker.platform.pickFiles(
        type: FileType.custom, allowedExtensions: ['pdf', 'doc', 'docx']);
    if (result != null && result.files.single.path != null) {
      setState(() {
        cvFileName = result.files.single.name;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text("Profile Form", style: theme.textTheme.titleLarge?.copyWith(color: Colors.white)),
        // الألوان تلقائياً من الثيم
      ),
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
                icon: Icon(Icons.photo, color: theme.primaryColor),
                label: Text('Choose Profile Picture', style: TextStyle(color: theme.primaryColor)),
                onPressed: pickImage,
                style: TextButton.styleFrom(
                  foregroundColor: theme.primaryColor,
                ),
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: fullNameController,
                decoration: InputDecoration(labelText: 'Full Name'),
                validator: (value) => value!.isEmpty ? 'Enter full name' : null,
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: emailController,
                decoration: InputDecoration(labelText: 'Email'),
                keyboardType: TextInputType.emailAddress,
                validator: (value) => value!.isEmpty ? 'Enter email' : null,
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: phoneController,
                decoration: InputDecoration(labelText: 'Phone'),
                keyboardType: TextInputType.phone,
                validator: (value) => value!.isEmpty ? 'Enter phone number' : null,
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: locationController,
                decoration: InputDecoration(labelText: 'Location'),
              ),
              const SizedBox(height: 20),
              Text("Select Your Interests", style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
              Wrap(
                spacing: 10,
                children: allInterests.map((interest) {
                  return FilterChip(
                    label: Text(interest),
                    selected: selectedInterests.contains(interest),
                    selectedColor: theme.primaryColor.withOpacity(0.2),
                    checkmarkColor: theme.primaryColor,
                    onSelected: (selected) {
                      setState(() {
                        selected
                            ? selectedInterests.add(interest)
                            : selectedInterests.remove(interest);
                      });
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),
              TextButton.icon(
                icon: Icon(Icons.upload_file, color: theme.primaryColor),
                label: Text('Upload CV', style: TextStyle(color: theme.primaryColor)),
                onPressed: pickCV,
                style: TextButton.styleFrom(
                  foregroundColor: theme.primaryColor,
                ),
              ),
              if (cvFileName != null)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 5.0),
                  child: Text('Selected File: $cvFileName', style: TextStyle(color: theme.primaryColor)),
                ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: saveToFirebase,
                  child: Text("Submit"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
