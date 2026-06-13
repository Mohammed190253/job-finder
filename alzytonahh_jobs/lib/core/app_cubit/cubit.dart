
import 'package:alzytonahh_jobs/bottom_bar/job_page.dart';
import 'package:alzytonahh_jobs/bottom_bar/profile_page.dart';
import 'package:alzytonahh_jobs/core/app_cubit/states.dart' show ApplicationError, ApplicationLoading, ApplicationSuccess, BottomNavState, CameFromRegisterState, ChangeEditLoadingState, CreateUserErrorState, CreateUserLoadingState, CreateUserSuccessState, GetCompanyDataEmptyState, GetCompanyDataErrorState, GetCompanyDataSuccessState, GetCompanyPostsErrorState, GetCompanyPostsLoadingState, GetCompanyPostsSuccessState, GetUserErrorState, GetUserSuccessState, JobsMatchedState, LogInChangePasswordVisibilityState, LogInErrorState, LogInInitialState, LogInLoadingState, LogInStates, LogInSuccessState, PostCreatedState, PostCreationNotAllowedState, PostUpdatedState, PostsUpdatedState, RegisterErrorState, RegisterLoadingState, RegisterSuccessState, ShowInfoPromptState, UserInfoUpdatedState, profiledataLoaded;
import 'package:alzytonahh_jobs/models/user_model.dart';
import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bottom_bar/home_page.dart';
import '../../models/job_model.dart';
import '../share/cahce_helper.dart';
import '../share/components.dart';
import '../../models/login_model.dart';
import '../../models/student.dart';
import 'dart:io';

import '../../start_page/login_screen.dart';
import '../../user_dashbored/setting.dart';


class LogInCubit extends Cubit<LogInStates> {
  LogInCubit() : super(LogInInitialState());

  List<Map<String, dynamic>> posts = [];

  final GlobalKey<FormState> postFormKey = GlobalKey<FormState>();
  final TextEditingController jobTitleController = TextEditingController();
  final TextEditingController jobDescriptionController = TextEditingController();
  final TextEditingController jobLocationController = TextEditingController();
  String? jobType;
  bool isExperienceRequired = false;
  TextEditingController experienceController = TextEditingController();
  TextEditingController opportunityTitleController = TextEditingController();
  TextEditingController opportunityLocationController = TextEditingController();
  TextEditingController opportunityTimeController = TextEditingController();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  final loginFormKey = GlobalKey<FormState>();
  final loginEmailController = TextEditingController();
  final loginPasswordController = TextEditingController();


  final TextEditingController postTitleController = TextEditingController();
  final TextEditingController postDescriptionController = TextEditingController();
  final TextEditingController postLocationController = TextEditingController();
  final TextEditingController companyNameController = TextEditingController();

  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController locationController = TextEditingController();

  bool isEditable = true;


  get userInfoFormKey => null;

  Map<String , dynamic>? userData;
  Map<String , dynamic>? companyData;

  List<Map<String, dynamic>> matchedJobs = [];

  static LogInCubit get(context) => BlocProvider.of(context);




  LoginModel? logModel;
  List<String> userInterests = [];

  void toggleInterest(String interest) {
    if (userInterests.contains(interest)) {
      userInterests.remove(interest);
    } else {
      userInterests.add(interest);
    }
    emit(UserInfoUpdatedState());
  }

  // Save User Info
  void saveUserInfo() {
    // Save user info to Firebase or local storage
    print('Saving user info...');
    var fullNameController;
    print('Full Name: ${fullNameController.text}');
    var phoneController;
    print('Phone: ${phoneController.text}');
    var emailController;
    print('Email: ${emailController.text}');
    var locationController;
    print('Location: ${locationController.text}');
    print('Interests: $userInterests');
    emit(UserInfoUpdatedState());
  }


  bool isPassword = true;
  IconData suffix = Icons.visibility_off;

  void PasswordVisibilityState() {
    isPassword = !isPassword;
    suffix = isPassword ? Icons.visibility_off : Icons.visibility;
    emit(LogInChangePasswordVisibilityState());
  }

  // Terms Agreement Checkbox
  bool isChecked = false;

  void toggleCheckbox(bool? value) {
    isChecked = value ?? false;
    emit(LogInChangePasswordVisibilityState());
  }


  // User Login
  void userLogin({
    required String email,
    required String password,
  }) async {
    emit(LogInLoadingState());

    try {
      UserCredential userCredential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email, password: password);

      final user = userCredential.user;
      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(user!.uid)
          .get();
      final userType = doc.data()?['userType'] ?? 'student';

      final loginData = LoginModel(
        status: true,
        message: 'Login successful',
        data: LoginData(uid: user.uid, email: user.email),
        userType: userType,
      );


      // Make sure loginData is not null before emitting LogInSuccessState
      if (loginData != null) {
        emit(LogInSuccessState(loginData, userType));
      } else {
        emit(LogInErrorState('Failed to load user data.'));
      }
    } catch (error) {
      emit(LogInErrorState(error.toString()));
    }
  }


  Future<void> fetchUserData() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) {
      emit(GetUserErrorState("User not logged in"));
      return;
    }

    try {
      final userDoc = await FirebaseFirestore.instance.collection('users').doc(uid).get();
      if (userDoc.exists) {
        userData = userDoc.data() as Map<String, dynamic>;
        print("User data fetched: $userData");

        if (userData!['userType'] == 'company' && userData!['email'] != null) {
          await fetchCompanyDataByEmail(userData!['email']);
        }

        emit(GetUserSuccessState());
      } else {
        emit(GetUserErrorState("User data does not exist"));
      }
    } catch (e) {
      emit(GetUserErrorState(e.toString()));
    }
  }

  Future<void> fetchCompanyDataByEmail(String email) async {
    try {
      final querySnapshot = await FirebaseFirestore.instance
          .collection('users')
          .where('companyEmail', isEqualTo: email)
          .limit(1)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        companyData = querySnapshot.docs.first.data();
        emit(GetCompanyDataSuccessState());
      } else {
        companyData = null;
        emit(GetCompanyDataEmptyState());
      }
    } catch (e) {
      emit(GetCompanyDataErrorState(e.toString()));
    }
  }



  List<dynamic> Job = [];
  List<dynamic> Home = [];
  List<dynamic> profile = [];

  void getHome() {}

  void getJob() {}

  void getProfile() {}


  int currentIndex = 1;

  List<BottomNavigationBarItem> bottomItems = [
    BottomNavigationBarItem(icon: Icon(Icons.work),
      label: 'job',
    ),
    BottomNavigationBarItem(icon: Icon(Icons.home),
      label: 'home',
    ),
    BottomNavigationBarItem(icon: Icon(Icons.person),
      label: 'profile',
    ),
  ];



  List<Widget> screens = [
    JobPage(),
    HomePage(),
    ProfilePage(),
  ];


  void changeBottomNavBar(int index) {
    currentIndex = index;

    if (index == 0) getJob();
    if (index == 1) {
      getHome();
      if (cameFromRegister) {
        emit(ShowInfoPromptState());
        cameFromRegister = false; // Only show once
      }
    }
    if (index == 2) getProfile();

    emit(BottomNavState());
  }






  void updateProfileData({
    required String newName,
    required String newPhone,
    required String newEmail,
  }) {

    emit(LogInSuccessState(logModel!  , 'student')); // You can also create a ProfileUpdateState
  }


  void navigateToSettings(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => SettingsPage()),
    );
  }

  void signOut(BuildContext context) async {
    await CacheHelper.clearData(key: 'token');
    navigateAndFinish(context, LoginScreen());
  }


  // Method to add a new post
  Future<void> addPost(String title, String description, String userName, String userPhoto, String category) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;

    final post = {
      'title': title,
      'description': description,
      'userName': userName,
      'userPhoto': userPhoto,
      'category': category,
      'timestamp': FieldValue.serverTimestamp(),
      'userId' : uid,
    };

    await FirebaseFirestore.instance.collection('posts').add(post);
    emit(PostsUpdatedState());
  }



  // Method to get all posts
  List<Map<String, dynamic>> getPosts() {
    return posts;
  }



  void setJobType(String type) {
    jobType = type;
    emit(PostUpdatedState());
  }

  void setExperienceRequirement(bool value) {
    isExperienceRequired = value;
    emit(PostUpdatedState());
  }

  void createPost() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) {
      print('No user logged in');
      return;
    }

    final userDoc = await FirebaseFirestore.instance.collection('Users').doc(uid).get();
    final userType = userDoc.data()?['userType'];

    if (userType != 'company') {
      print('Only company users can create posts');
      emit(PostCreationNotAllowedState());
      return;
    }

    // Proceed with creating the post...
    print('Creating post...');
    emit(PostCreatedState());
  }



  void matchInterestsWithJobs(Student student) {
    // Logic to match student interests with job postings
    print('Matching interests with jobs...');
    emit(JobsMatchedState());
  }

  File? cvFile;




  // Set CV File
  void setCvFile(File file) {
    cvFile = file;
    emit(UserInfoUpdatedState());
  }

  bool cameFromRegister = false;

  void setCameFromRegister(bool value) {
    cameFromRegister = value;
    emit(CameFromRegisterState());
  }

  Future<void> registerUser({
    required String email,
    required String password,
    required String userType,
    String? fullName,
    String? phoneNumber,
    List<String>? interests,
    String? location,
    String? cvFile,
    String? imageUrl,
    String? companyName,
    List<String>? fields,
  }) async {
    emit(RegisterLoadingState());

    try {
      // Create Firebase account
      UserCredential userCredential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);

      final uid = userCredential.user?.uid;

      if (uid == null) {
        emit(RegisterErrorState("Failed to get user ID."));
        return;
      }

      Map<String, dynamic> userData = {
        'uid': uid,
        'email': email,
        'userType': userType,
        'imageUrl': imageUrl ?? '',
      };

      if (userType == 'student') {
        userData.addAll({
          'fullName': fullName ?? '',
          'phone': phoneNumber ?? '',
          'interests': interests ?? [],
          'location': location ?? '',
          'cvFile': cvFile ?? '',
          'userType' : userType ?? '',
        });
      }

      // Add company-specific fields
      else if (userType == 'company') {
        userData.addAll({
          'companyName': companyName ?? '',
          'fields': fields ?? [],
          'location': location ?? '',
          'userType' : userType ?? '',
        });
      }

      await FirebaseFirestore.instance.collection('users').doc(uid).set(userData);

      emit(RegisterSuccessState());

    } catch (error) {
      emit(RegisterErrorState(error.toString()));
    }
  }





  void createUser({
    required String email,
    required String userId,
    required String userType
  }) {
    UsersModel model = UsersModel(
      userId: userId,
      userEmail: email,
      userType: userType ,
    );
    emit(CreateUserLoadingState());
    FirebaseFirestore.instance
        .collection("Users")
        .doc(userId)
        .set(model.toMap())
        .then((value) {
      emit(CreateUserSuccessState());
    }).catchError((error) {
      emit(CreateUserErrorState(error.toString()));
    });
  }


  String? name;
  String? email;
  String? phone;

  Future<void> getUserProfile() async{
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid != null) {
    final doc =  await FirebaseFirestore.instance.collection('users').doc(uid).get();
    if (doc.exists){
      final data = doc.data()!;
     name = data['fullName'];
     email = data['email'];
     phone = data['phone'];
     emit(profiledataLoaded());

     }
    }
  }




  Future<void> updateApplicationStatus(String applicationId , String status) async{
    await FirebaseFirestore.instance
        .collection('applications').doc(applicationId).update({'status' : 'status'});
  }


  String selectedUserType = 'student';

  void setUserType(String type) {
    selectedUserType = type;
    emit(UserInfoUpdatedState());
  }


  List<Map<String, dynamic>> jobPosts = [];
  List<Map<String, dynamic>> homePosts = [];

  Future<void> fetchAndFilterPosts() async {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    final userDoc = await FirebaseFirestore.instance.collection('users').doc(uid).get();
    final interests = List<String>.from(userDoc.data()?['interests'] ?? []);

    final snapshot = await FirebaseFirestore.instance.collection('posts').get();

    jobPosts.clear();
    homePosts.clear();

    for (var doc in snapshot.docs) {
      final post = doc.data();
      final postCategory = post['category'];

      if (interests.contains(postCategory)) {
        jobPosts.add(post);
      } else {
        homePosts.add(post);
      }
    }

    emit(PostsUpdatedState());
  }


UsersModel? userModel;



  void clearPost() {
    postTitleController.clear();
    postDescriptionController.clear();
    postLocationController.clear();
    jobType = null;
    isExperienceRequired = false;
    emit(PostUpdatedState());
  }


  bool isPostFormValid() {
    return postTitleController.text.isNotEmpty &&
            postDescriptionController.text.isNotEmpty &&
            postLocationController.text.isNotEmpty;
  }

  String? userType; // Add this in your cubit

  void getUserData() {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) {
      emit(GetUserErrorState("User is not logged in."));
      return;
    }
    FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .get()
        .then((value) {
      userModel = UsersModel.fromJson(value.data()!);
      selectedUserType = userModel!.userType!;
      emit(GetUserSuccessState());
    }).catchError((error) {
      emit(GetUserErrorState(error.toString()));
    });
  }


  Future<void> getUserDataAsync() async {
    emit(LogInLoadingState());
    try {
      final uid = FirebaseAuth.instance.currentUser?.uid;
      final doc = await FirebaseFirestore.instance.collection('users').doc(uid).get();
      userModel = UsersModel.fromJson(doc.data()!);
      selectedUserType = userModel!.userType!;
      emit(GetUserSuccessState());
    } catch (e) {
      emit(GetUserErrorState(e.toString()));
    }
  }





  List<Map<String, dynamic>> companyPosts = [];

  Future<void> getCompanyPosts() async {
    emit(GetCompanyPostsLoadingState());
    try {
      final uid = FirebaseAuth.instance.currentUser?.uid;
      if (uid == null) {
        emit(GetCompanyPostsErrorState("User not logged in."));
        return;
      }

      final snapshot = await FirebaseFirestore.instance
          .collection('jobs')
          .where('companyId', isEqualTo: uid)
          .get();

      companyPosts = snapshot.docs.map((doc) {
        final data = doc.data();
        data['id'] = doc.id;
        return data;
      }).toList();

      emit(GetCompanyPostsSuccessState());
    } catch (e) {
      emit(GetCompanyPostsErrorState(e.toString()));
    }
  }


  void changeEdit(){
    emit(ChangeEditLoadingState());
    isEditable = !isEditable;
    emit(ChangeEditLoadingState());
  }

  Future<List<Map<String, dynamic>>> getAllPosts() async {
    try {
      // Reference to your Firestore collection
      CollectionReference postsRef = FirebaseFirestore.instance.collection('posts');

      // Fetch all documents from the 'posts' collection
      QuerySnapshot querySnapshot = await postsRef.get();

      // Convert the fetched documents into a list of maps
      List<Map<String, dynamic>> postsList = querySnapshot.docs.map((doc) {
        return doc.data() as Map<String, dynamic>;
      }).toList();

      return postsList;
    } catch (e) {
      print("Error fetching posts: $e");
      return [];
    }
  }


  Future<List<JobModel>> fetchJobs() async {
    QuerySnapshot snapshot = await FirebaseFirestore.instance.collection('jobs').get();

    return snapshot.docs.map((doc) => JobModel.fromMap(doc.data() as Map<String, dynamic>)).toList();
  }


  Future<void> fetchMatchedJobs() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;

    try {
      final userDoc = await FirebaseFirestore.instance.collection('users').doc(uid).get();

      if (!userDoc.exists) return;

      final interests = List<String>.from(userDoc.data()?['interests'] ?? []);

      final jobsSnapshot = await FirebaseFirestore.instance.collection('jobs').get();

      matchedJobs.clear();

      for (var doc in jobsSnapshot.docs) {
        final job = doc.data();

        if (interests.contains(job['category'] ?? job['field'])) {
          matchedJobs.add(job);
        }
      }

      emit(PostsUpdatedState());
    } catch (e) {
      print("Error fetching matched jobs: $e");
    }
  }



  Future<void> fetchUserInterestsAndPosts() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;

    try {
      final userDoc = await FirebaseFirestore.instance.collection('users').doc(uid).get();
      userInterests = List<String>.from(userDoc.data()?['interests'] ?? []);
      print('User interests loaded: $userInterests');

      final postsSnapshot = await FirebaseFirestore.instance.collection('jobs').get();
      posts = postsSnapshot.docs.map((doc) => doc.data() as Map<String, dynamic>).toList();
      print('Posts loaded count: ${posts.length}');

      emit(PostsUpdatedState());
    } catch (e) {
      print("Error fetching interests and posts: $e");
    }
  }




}


