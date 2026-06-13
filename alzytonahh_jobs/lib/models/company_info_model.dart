class CompanyInfo {
  String companyName;
  String email;
  List<String> fields;
  String location;
  String? userType;
  String? phone;

  CompanyInfo({
    required this.companyName,
    required this.email,
    required this.fields,
    required this.location,
    this.userType,
    this.phone,
  });

  Map<String, dynamic> toMap() {
    return {
      'companyName': companyName,
      'email': email,
      'fields': fields,
      'location': location,
      'userType' : userType,
      'phone' : phone,
    };
  }
}
