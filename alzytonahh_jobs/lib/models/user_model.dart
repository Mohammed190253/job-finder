class UsersModel {
  String? userId;
  String? userEmail;
  String? userType;
  String? imageUrl;
  String? fullName;

  UsersModel({
    this.userId,
    this.userEmail,
    this.userType,
    this.imageUrl,
    this.fullName
  });

  factory UsersModel.fromJson(Map<String, dynamic> json) {
    return UsersModel(
      userId: json['userId'],
      userEmail: json['userEmail'],
      userType: json['userType'],
      fullName: json['fullName'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'userEmail': userEmail,
      'userType': userType,
      'imageUrl': imageUrl,
      'fullName' : fullName,
    };
  }
}
