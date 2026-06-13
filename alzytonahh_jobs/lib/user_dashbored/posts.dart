import 'dart:io';
import 'package:alzytonahh_jobs/core/app_cubit/cubit.dart';
import 'package:alzytonahh_jobs/core/app_cubit/states.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'home-layout.dart';
import 'package:alzytonahh_jobs/utils/Theme.dart';

class PostScreen extends StatefulWidget {
  @override
  _PostScreenState createState() => _PostScreenState();
}

class _PostScreenState extends State<PostScreen> {
  Map<String, dynamic>? userData;
  String? companyName;
  File? _imageFile;
  String? jobType;

  Future<void> fetchUserData() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid != null) {
      try {
        DocumentSnapshot snapshot = await FirebaseFirestore.instance.collection('users').doc(uid).get();
        if (snapshot.exists) {
          setState(() {
            userData = snapshot.data() as Map<String, dynamic>;
            if (userData!['userType'] == 'company') {
              companyName = userData!['companyName'];
            }
          });
        }
      } catch (e) {
        print('Error fetching user data: $e');
      }
    }
  }

  Future<void> _pickAndUploadImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        _imageFile = File(picked.path);
      });
    }
  }

  @override
  void initState() {
    super.initState();
    fetchUserData();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = LogInCubit.get(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Post'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomeLayout()));
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: BlocBuilder<LogInCubit, LogInStates>(
          builder: (context, state) {
            if (userData == null) return const Center(child: CircularProgressIndicator());

            return SingleChildScrollView(
              child: Form(
                key: cubit.postFormKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ---------------------------
                    // أول ثلاث TextField منسقة بالثيم
                    // ---------------------------
                    TextFormField(
                      controller: cubit.postTitleController,
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        labelText: 'Job Title',
                        prefixIcon: const Icon(Icons.title, color: mainColor),
                        // بقية الخصائص من الثيم تلقائياً
                      ),
                      validator: (value) => value == null || value.isEmpty ? 'Please enter a job title' : null,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: cubit.postDescriptionController,
                      keyboardType: TextInputType.multiline,
                      minLines: 3,
                      maxLines: 5,
                      decoration: InputDecoration(
                        labelText: 'Description',
                        prefixIcon: const Icon(Icons.description, color: mainColor),
                      ),
                      validator: (value) => value == null || value.isEmpty ? 'Please enter a description' : null,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: cubit.postLocationController,
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        labelText: 'Location',
                        prefixIcon: const Icon(Icons.location_on, color: mainColor),
                      ),
                      validator: (value) => value == null || value.isEmpty ? 'Please enter the job location' : null,
                    ),
                    const SizedBox(height: 16),

                    // باقي عناصر الصفحة (دروبداون، تشيك بوكس، إلخ)
                    DropdownButtonFormField<String>(
                      value: jobType,
                      onChanged: (newValue) {
                        setState(() {
                          jobType = newValue;
                        });
                      },
                      decoration: InputDecoration(
                        labelText: 'Job Type',
                        prefixIcon: const Icon(Icons.work, color: mainColor),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(18),
                          borderSide: const BorderSide(color: mainColor),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(18),
                          borderSide: const BorderSide(color: mainColor, width: 2),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(18),
                          borderSide: const BorderSide(color: mainColor),
                        ),
                      ),
                      iconEnabledColor: mainColor,
                      items: ['Full-time', 'Part-time', 'Freelance', 'Internship']
                          .map((value) => DropdownMenuItem(
                        value: value,
                        child: Text(value),
                      ))
                          .toList(),
                      validator: (value) => value == null ? 'Please select a job type' : null,
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Checkbox(
                          value: cubit.isExperienceRequired,
                          onChanged: (value) => cubit.setExperienceRequirement(value ?? false),
                          activeColor: mainColor,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                        ),
                        const Text('Experience Required', style: TextStyle(fontWeight: FontWeight.w500)),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        if (_imageFile != null)
                          Padding(
                            padding: const EdgeInsets.only(right: 12),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.file(_imageFile!, width: 50, height: 50, fit: BoxFit.cover),
                            ),
                          ),
                        OutlinedButton.icon(
                          onPressed: _pickAndUploadImage,
                          icon: const Icon(Icons.image, color: mainColor),
                          label: const Text('Add Image', style: TextStyle(color: mainColor)),
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: mainColor),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(18),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 28),
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () async {
                          if (cubit.postFormKey.currentState!.validate()) {
                            final uid = FirebaseAuth.instance.currentUser?.uid;
                            final docRef = FirebaseFirestore.instance.collection('jobs').doc();

                            await docRef.set({
                              'id': docRef.id,
                              'title': cubit.postTitleController.text,
                              'description': cubit.postDescriptionController.text,
                              'location': cubit.postLocationController.text,
                              'companyId': uid,
                              'companyName': companyName,
                              'companyPhotoUrl': userData!['profileImageUrl'] ?? '',
                              'createdAt': FieldValue.serverTimestamp(),
                              'experienceRequired': cubit.isExperienceRequired,
                              'jobType': jobType,
                              'imageUrl': _imageFile?.path,
                              'tags': [
                                'Software Development', 'Data Science', 'UI/UX Design', 'Cybersecurity',
                                'Product Management', 'Marketing', 'Finance', 'HR Management', 'Sales',
                                'Project Management', 'Accounting', 'Graphic Design', 'AI & Machine Learning',
                                'Cloud Computing', 'Network Engineering', 'Customer Support', 'Business Analysis',
                                'Legal Services', 'Healthcare', 'Digital Marketing', 'Consulting',
                                'Engineering (Mechanical)', 'Engineering (Civil)', 'Supply Chain Management',
                                'Education & Training', 'Writing & Content Creation', 'Operations Management',
                                'Retail Management', 'Event Planning', 'Research & Development', 'coffee', 'barista',
                              ],
                            });

                            cubit.clearPost();
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Post Created Successfully')),
                            );

                            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomeLayout()));
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: mainColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),
                        child: const Text('Submit Post', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
