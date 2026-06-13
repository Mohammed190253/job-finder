import 'dart:convert';

import 'package:alzytonahh_jobs/core/share/cach_keys.dart';
import 'package:alzytonahh_jobs/core/share/cahce_helper.dart';
import 'package:alzytonahh_jobs/models/user_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'login_state.dart';
import 'package:google_sign_in/google_sign_in.dart';


class LoginCubit extends Cubit<LoginStates> {
  LoginCubit() : super(LoginInitialState()) {
    getUserFromDB();
  }

  static LoginCubit get(context) => BlocProvider.of(context);

  bool isPassword = true;
  IconData suffixIcon = Icons.visibility_off_outlined;
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  UsersModel usersModel = UsersModel();

  void getUserFromDB() {
    if (CacheHelper.getData(key: spUser) != null) {
      Map<String, dynamic> userJsonData =
      json.decode(CacheHelper.getData(key: spUser));
      UsersModel tempUserModel = UsersModel.fromJson(userJsonData);

      if (userJsonData.isNotEmpty) {
        usersModel = tempUserModel;
        emit(GetUserInfoSuccessState(tempUserModel));
      }
    }
  }

  void visiblePassword() {
    if (isPassword) {
      isPassword = !isPassword;
      suffixIcon = Icons.remove_red_eye_outlined;
    } else {
      isPassword = !isPassword;
      suffixIcon = Icons.visibility_off_outlined;
    }
    emit(SuffixIsPasswordState());
  }

  Future<bool> login({
    required String email,
    required String password,
  }) async {
    emit(LoginLoadingState());
    return await FirebaseAuth.instance
        .signInWithEmailAndPassword(email: email, password: password)
        .then((value) {
      if (value.user?.uid != null) {
        emit(LoginSuccessState());
        return true;
      }
      return false;
    }).catchError((error) {
      emit(LoginErrorState(error.toString()));
      return false;
    });
  }

  Future<void> firebaseLogout() async {
    await FirebaseAuth.instance.signOut();
  }

  String? userTypeName = '';
  List<UsersModel> userInfoList = [];

  Future<void> getUserInfos({required BuildContext context}) async {
    final user = FirebaseAuth.instance.currentUser;

    if (user != null) {
      emit(GetUserInfoLoadingState());

      try {
        await FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .get()
            .then((DocumentSnapshot documentSnapshot) {
          if (documentSnapshot.exists) {
            final userModel =
            UsersModel.fromJson(documentSnapshot.data() as Map<String, dynamic>);

            String userStr = json.encode(userModel.toMap());
            CacheHelper.saveData(key: spUser, value: userStr);

            emit(GetUserInfoSuccessState(userModel));
          } else {
            emit(GetUserInfoErrorState('User data not found'));
          }
        });
      } catch (e) {
        emit(GetUserInfoErrorState('Error retrieving user info'));
      }
    } else {
      emit(GetUserInfoErrorState('User not logged in'));
    }
  }

  Future<void> storeUserSignInState(bool isSignedIn) =>
      CacheHelper.saveData(key: spIsSignedIn, value: isSignedIn);

  bool getUserSignInState() => CacheHelper.getData(key: spIsSignedIn) ?? false;

  void checkUserAuth() {
    FirebaseAuth.instance.authStateChanges().listen((User? user) async {
      if (user == null) {
        await storeUserSignInState(false);
      } else {
        await storeUserSignInState(true);
      }
    });
  }

  /// Google Sign-In only!
  Future<void> signInWithGoogle({required BuildContext context}) async {
    emit(LoginLoadingState());
    try {
      final GoogleSignIn googleSignIn = GoogleSignIn();
      // نسجل الخروج من أي حساب Google موجود مسبقاً لإجبار ظهور نافذة اختيار الحساب
      await googleSignIn.signOut();

      final GoogleSignInAccount? googleUser = await googleSignIn.signIn();

      if (googleUser == null) {
        emit(LoginErrorState("تم إلغاء العملية من قبل المستخدم"));
        return;
      }
      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final userCredential = await FirebaseAuth.instance.signInWithCredential(credential);

      // إذا كان المستخدم جديد أضف بياناته لقاعدة البيانات
      if (userCredential.additionalUserInfo?.isNewUser ?? false) {
        await FirebaseFirestore.instance.collection('users').doc(userCredential.user!.uid).set({
          'fullName': userCredential.user?.displayName ?? '',
          'email': userCredential.user?.email ?? '',
          'profileImageUrl': userCredential.user?.photoURL ?? '',
          'userType': 'student',
          'createdAt': FieldValue.serverTimestamp(),
        });
      }

      await getUserInfos(context: context);
      emit(LoginSuccessState());
    } catch (e) {
      emit(LoginErrorState(e.toString()));
    }
  }



  Future<void> loginButtonOnTap({required GlobalKey<FormState> formKey, required BuildContext context}) async {
    await login(
      email: emailController.text,
      password: passwordController.text,
    ).then((bool isSuccess) => isSuccess
        ? {
      storeUserSignInState(true),
      getUserInfos(context: context),
    }
        : null);
  }
}
