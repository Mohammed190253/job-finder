import 'package:cloud_firestore/cloud_firestore.dart';

class JobModel {
  final String title;
  final String company;
  final String location;
  final String jobType;
  final String experience;
  final DateTime postDate;
  final bool isNew;
  final String requirements;
  final String companyPhotoUrl;
  final String companyEmail;

  JobModel({
    required this.title,
    required this.company,
    required this.location,
    required this.jobType,
    required this.experience,
    required this.postDate,
    required this.isNew,
    required this.requirements,
    required this.companyPhotoUrl,
    required this.companyEmail
  });

  factory JobModel.fromMap(Map<String, dynamic> map) {
    return JobModel(
      title: map['title'],
      company: map['company'],
      location: map['location'],
      jobType: map['job_type'],
      experience: map['experience'],
      postDate: (map['post_date'] as Timestamp).toDate(),
      isNew: map['is_new'],
      requirements: map['description'],
      companyPhotoUrl: map['companyPhotoUrl'] ?? '',
      companyEmail:   map['companuEmail'] ?? '',
    );
  }
}
