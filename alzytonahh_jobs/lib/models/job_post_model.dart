class JobPost {
  final String id;
  final String title;
  final String location;
  final String description;
  final String date;
  final String time;
  final String createdBy;

  JobPost({
    required this.id,
    required this.title,
    required this.location,
    required this.description,
    required this.date,
    required this.time,
    required this.createdBy,
  });

  factory JobPost.fromMap(Map<String , dynamic> map, String id) {
    return JobPost(
        id: id,
        title: map['title'],
        location: map['location'],
        description: map['description'],
        date: map['date'],
        time: map['time'],
        createdBy: map['createdBy'],
    );
  }

  Map< String, dynamic> toMap(){
    return {
      'title' : 'title',
      'location' : 'location',
      'description' : 'dsecription',
      'date' : 'date',
      'time' : 'time',
      'createdBy' : 'createdBy',
    };
  }

}
