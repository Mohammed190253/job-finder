class studentinfo{
  String fullName;
  String email;
  String phoneNumber;
  List <String> interests;
  String location;
  String? cvFile;
  String? imageUrl;
  String? userType;

  studentinfo({
    required this.fullName,
  required this.email,
  required this.phoneNumber,
  required this.interests,
  required this.location,
   this.cvFile,
   this.imageUrl,
    this.userType
});

  Map<String , dynamic>toMap() {
    return {
      'fullName' : fullName,
      'email' : email,
      'phoneNumber' : phoneNumber,
      'interests' : interests,
      'location' : location,
      'cvFile' : cvFile,
      'imageUrl' : imageUrl,
    };
  }
  factory studentinfo.fromMap(Map<String, dynamic> map) {
    return studentinfo(
      fullName: map['fullName'],
      email: map['email'],
      phoneNumber: map['phoneNumber'],
      interests: List<String>.from(map['interests']),
      location: map['location'],
      cvFile: map['cvFile'],
      imageUrl: map['imageUrl'],
      userType: map['userType'],
    );
  }

}