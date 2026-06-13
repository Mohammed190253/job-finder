import 'package:cloud_firestore/cloud_firestore.dart';

class jopApplication{
  final String id;
  final String userId;
  final String postId;
  final String status;
  final DateTime appliedAt;

  jopApplication({
    required this.id,
    required this.userId,
    required this.postId,
    required this.status,
    required  this.appliedAt,
});
  factory jopApplication.fromMap(Map<String , dynamic> map , String id) {
    return jopApplication(
        id: id,
        userId: map['userId'],
        postId: map['postId'],
        status: map['status'],
        appliedAt: (map['appliedAt'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> tomap() {
    return{
      'userId' : 'userId',
      'postId' : 'postId',
      'status' : 'status',
      'appliedAt' : Timestamp.fromDate(appliedAt),
    };
  }
}