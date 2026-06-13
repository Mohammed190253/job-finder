class LoginModel {
  final bool status;
  final String message;
  final LoginData? data;
  final String userType;

  LoginModel({
    required this.status,
    required this.message,
    this.data,
    required this.userType,
  });
}

class LoginData {
  final String? uid;
  final String? email;

  LoginData({this.uid, this.email});
}



