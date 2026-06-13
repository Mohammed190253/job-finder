import 'dart:io';
import 'package:alzytonahh_jobs/core/app_cubit/states.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import '../core/app_cubit/cubit.dart';
import '../features/auth/screens/apply_job.dart';
import '../user_dashbored/posts.dart';

class ProfilePage extends StatefulWidget {
  @override
  _ProfilePageState createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  File? _imageFile;
  Map<String, dynamic>? userData;
  Map<String, dynamic>? companyData;
  List<QueryDocumentSnapshot> companyPosts = [];

  bool isEditable = false;

  final fullNameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final locationController = TextEditingController();

  final companyNameController = TextEditingController();
  final companyEmailController = TextEditingController();
  final companyAddressController = TextEditingController();

  @override
  void initState() {
    super.initState();
    fetchUserData();
    fetchCompanyPosts();
  }

  Future<void> fetchUserData() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;

    try {
      final userDoc =
      await FirebaseFirestore.instance.collection('users').doc(uid).get();
      if (userDoc.exists) {
        final data = userDoc.data() as Map<String, dynamic>;
        setState(() {
          userData = data;
          fullNameController.text = data['fullName'] ?? '';
          emailController.text = data['email'] ?? '';
          phoneController.text = data['phone'] ?? '';
          locationController.text = data['location'] ?? '';
        });

        if (data['userType'] == 'company') {
          await fetchCompanyData(uid);
        }
      }
    } catch (e) {
      print('Error fetching user data: $e');
    }
  }

  Future<void> fetchCompanyData(String uid) async {
    try {
      final companyDoc =
      await FirebaseFirestore.instance.collection('users').doc(uid).get();
      if (companyDoc.exists) {
        final data = companyDoc.data() as Map<String, dynamic>;
        setState(() {
          companyData = data;
          // Update company controllers with fetched data
          companyNameController.text = data['companyName'] ?? '';
          companyEmailController.text = data['companyEmail'] ?? '';
          companyAddressController.text = data['companyAddress'] ?? '';
        });
      } else {
        print('Company document for this user does not exist.');
      }
    } catch (e) {
      print('Error fetching company data: $e');
    }
  }

  Future<void> saveProfileData() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;

    try {
      final userType = userData?['userType'] ?? 'student';

      if (userType == 'company') {
        await FirebaseFirestore.instance.collection('users').doc(uid).update({
          'companyName': companyNameController.text.isEmpty ? 'N/A' : companyNameController.text,
          'companyEmail': companyEmailController.text.isEmpty ? 'N/A' : companyEmailController.text,
          'companyAddress': companyAddressController.text.isEmpty ? 'N/A' : companyAddressController.text,
          'phone': phoneController.text.isEmpty ? 'N/A' : phoneController.text,
        });
      } else {
        await FirebaseFirestore.instance.collection('users').doc(uid).update({
          'fullName': fullNameController.text.isEmpty ? 'N/A' : fullNameController.text,
          'email': emailController.text.isEmpty ? 'N/A' : emailController.text,
          'phone': phoneController.text.isEmpty ? 'N/A' : phoneController.text,
          'location': locationController.text.isEmpty ? 'N/A' : locationController.text,
        });
      }

      setState(() {
        isEditable = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Profile updated successfully')),
      );
    } catch (e) {
      print("Error saving profile data $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error updating profile')),
      );
    }
  }



  Future<void> fetchCompanyPosts() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;

    try {
      final snapshot = await FirebaseFirestore.instance
          .collection('jobs')
          .where('companyId', isEqualTo: uid)
          .get();

      setState(() {
        companyPosts = snapshot.docs;
      });
    } catch (e) {
      print('Error fetching company posts: $e');
    }
  }

  Future<void> deletePost(String postId) async {
    try {
      await FirebaseFirestore.instance.collection('jobs').doc(postId).delete();
      await fetchCompanyPosts();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Post deleted successfully')),
      );
    } catch (e) {
      print('Error deleting post: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to delete post')),
      );
    }
  }

  Future<void> _pickAndUploadImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);

    if (picked != null) {
      setState(() {
        _imageFile = File(picked.path);
      });

      final uid = FirebaseAuth.instance.currentUser?.uid;
      final storageRef =
      FirebaseStorage.instance.ref().child('profile_pics/$uid.jpg');
      await storageRef.putFile(_imageFile!);
      final downloadURL = await storageRef.getDownloadURL();

      await FirebaseFirestore.instance.collection('users').doc(uid).update({
        'profileImageUrl': downloadURL,
      });

      setState(() {
        userData?['profileImageUrl'] = downloadURL;
      });

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Profile photo updated")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Profile")),
      body: BlocBuilder<LogInCubit, LogInStates>(
        builder: (context, state) {
          if (userData == null) {
            return Center(child: CircularProgressIndicator());
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                GestureDetector(
                  onTap: _pickAndUploadImage,
                  child: CircleAvatar(
                    radius: 60,
                    backgroundImage: userData?['profileImageUrl'] != null
                        ? NetworkImage(userData!['profileImageUrl'])
                        : AssetImage('images/login.jpg') as ImageProvider,
                  ),
                ),
                SizedBox(height: 10),
                Text("Tap to change profile photo",
                    style: TextStyle(color: Colors.grey)),
                SizedBox(height: 20),

                if (userData!['userType'] == 'student') ...[
                  Text('Welcome, ${userData!['fullName'] ?? 'N/A'}',
                      style: TextStyle(fontSize: 18)),
                  profileCard([
                    buildReadOnlyField("Name", fullNameController),
                    buildReadOnlyField("Email", emailController),
                    buildReadOnlyField("Phone", phoneController),
                    buildReadOnlyField(
                        "Interests",
                        TextEditingController(
                            text: (userData!['interests'] as List?)
                                ?.join(", ") ??
                                'N/A')),
                    buildReadOnlyField("Location", locationController),
                  ]),
                  SizedBox(height: 16,),

                  ElevatedButton(onPressed: saveProfileData, child: Text('Save Changes')),
                ] else if (userData!['userType'] == 'company' &&
                    companyData != null) ...[
                  Text('Welcome, ${companyData!['companyName'] ?? 'N/A'}',
                      style: TextStyle(fontSize: 18)),
                  profileCard([
                    buildReadOnlyField("Company Name", companyNameController),
                    buildReadOnlyField("Company Email", companyEmailController),
                    buildReadOnlyField("Phone Number", phoneController),
                    buildReadOnlyField("Company Address", companyAddressController),
                  ]),
                  SizedBox(height: 16),

                  ElevatedButton(
                    onPressed: saveProfileData,
                    child: Text('Save Changes'),
                  ),

                  SizedBox(height: 16),

                  ElevatedButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => PostScreen()),
                      );
                    },
                    child: Text('Create Post'),
                  ),

                  SizedBox(height: 24),

                  if (companyPosts.isEmpty)
                    Text('No posts found.')
                  else
                    ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: companyPosts.length,
                      itemBuilder: (context, index) {
                        final post =
                        companyPosts[index].data() as Map<String, dynamic>;
                        final postId = companyPosts[index].id;

                        return Card(
                          margin: EdgeInsets.symmetric(vertical: 8),
                          child: ListTile(
                            title: Text(post['title'] ?? 'No title'),
                            subtitle: Text(post['location'] ?? 'No location'),
                            trailing: IconButton(
                              icon: Icon(Icons.delete, color: Colors.red),
                              onPressed: () async {
                                final confirm = await showDialog<bool>(
                                  context: context,
                                  builder: (context) => AlertDialog(
                                    title: Text('Delete Post'),
                                    content:
                                    Text('Are you sure you want to delete this post?'),
                                    actions: [
                                      TextButton(
                                        onPressed: () => Navigator.pop(context, false),
                                        child: Text('Cancel'),
                                      ),
                                      TextButton(
                                        onPressed: () => Navigator.pop(context, true),
                                        child: Text('Delete'),
                                      ),
                                    ],
                                  ),
                                );

                                if (confirm == true) {
                                  await deletePost(postId);
                                }
                              },
                            ),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => JobDetailsScreen(
                                    jobDetails: post,
                                  ),
                                ),
                              );
                            },
                          ),
                        );
                      },
                    ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }

  Widget profileCard(List<Widget> children) {
    return Card(
      margin: EdgeInsets.only(top: 12),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(children: children),
      ),
    );
  }

  Widget buildReadOnlyField(String label, TextEditingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BlocBuilder<LogInCubit, LogInStates>(
          builder: (context, state) {
            return TextFormField(
              controller: controller,
              readOnly: !LogInCubit.get(context).isEditable,
              decoration: InputDecoration(
                labelText: label,
                border: InputBorder.none,
              ),
            );
          },
        ),
        Divider(),
      ],
    );
  }
}