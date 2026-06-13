import 'package:alzytonahh_jobs/user_dashbored/home-layout.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class CompanyProfilePage extends StatefulWidget {
  const CompanyProfilePage({Key? key}) : super(key: key);

  @override
  _CompanyProfilePageState createState() => _CompanyProfilePageState();
}

class _CompanyProfilePageState extends State<CompanyProfilePage> {
  final _formKey = GlobalKey<FormState>();
  final _companyNameController = TextEditingController();
  final phoneNumber = TextEditingController();
  final _companyEmailController = TextEditingController();
  final _companyAddressController = TextEditingController();
  final _industryController = TextEditingController();
  File? _companyImage;
  final ImagePicker _picker = ImagePicker();


  // Pick an image from the gallery or camera
  Future<void> _pickImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _companyImage = File(pickedFile.path);
      });
    }
  }

  // Upload the image to Firebase Storage and return the URL
  Future<String> _uploadImage(File imageFile) async {
    try {
      // Create a reference to Firebase Storage
      final storageRef = FirebaseStorage.instance.ref().child('company_images').child('company_image_${DateTime.now().millisecondsSinceEpoch}.jpg');
      final uploadTask = storageRef.putFile(imageFile);
      final snapshot = await uploadTask.whenComplete(() => null);
      final downloadUrl = await snapshot.ref.getDownloadURL();
      return downloadUrl;
    } catch (e) {
      print("Image upload error: $e");
      return '';
    }
  }


  Future<void> _saveProfile() async {
    if (_formKey.currentState!.validate()) {
      try {
        String imageUrl = '';
        if (_companyImage != null) {
          imageUrl = await _uploadImage(_companyImage!);
        }

        final uid = FirebaseAuth.instance.currentUser?.uid;
        if (uid == null) {
          ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('User not logged in'))
          );
          return;
        }

        await FirebaseFirestore.instance.collection('users').doc(uid).set({
          'companyName': _companyNameController.text,
          'companyEmail': _companyEmailController.text,
          'companyAddress': _companyAddressController.text,
          'industry': _industryController.text,
          'companyImage': imageUrl,
          'createdAt': FieldValue.serverTimestamp(),
          'userType': 'company',
          'phone' : phoneNumber.text,
        });

        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Profile saved successfully!'))
        );

        Navigator.pushReplacement(context,
          MaterialPageRoute(builder: (context) => HomeLayout()),
        );
      } catch (e) {
        print("Error saving profile: $e");
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error saving profile'))
        );
      }
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Company Profile'),
      ),
      resizeToAvoidBottomInset: true,

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                // Image Picker
                GestureDetector(
                  onTap: _pickImage,
                  child: CircleAvatar(
                    radius: 50,
                    backgroundImage: _companyImage != null ? FileImage(_companyImage!) : null,
                    child: _companyImage == null
                        ? Icon(Icons.camera_alt, size: 40)
                        : null,
                  ),
                ),
                SizedBox(height: 20),

                // Company Name Field
                TextFormField(
                  controller: _companyNameController,
                  decoration: InputDecoration(labelText: 'Company Name'),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'Company name is required';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),

                TextFormField(
                  controller: phoneNumber,
                  decoration: InputDecoration(labelText: 'phone number'),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'phone number is reguired';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),

                // Company Email Field
                TextFormField(
                  controller: _companyEmailController,
                  decoration: InputDecoration(labelText: 'Company Email'),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'Email is required';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),

                // Company Address Field
                TextFormField(
                  controller: _companyAddressController,
                  decoration: InputDecoration(labelText: 'Company Address'),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'Address is required';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),

                // Industry Field (e.g., coding, food, etc.)
                TextFormField(
                  controller: _industryController,
                  decoration: InputDecoration(labelText: 'Industry'),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'Industry is required';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),

                // Save Profile Button
                ElevatedButton(
                  onPressed: _saveProfile,
                  child: Text('Save Profile'),

                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
