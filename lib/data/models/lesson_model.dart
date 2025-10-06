class LessonModel {
  final String subject;
  final int user_id;
  final String level;
  final String class_name;
  final String type;
  final int student_count;
  final double progress;
  final double price;


  LessonModel({
    required this.subject,
    required this.user_id,
    required this.level,
    required this.class_name,
    required this.type,
    required this.student_count,
    required this.progress,
    required this.price,
  });

  factory LessonModel.fromJson(Map<String, dynamic> json) {
    return LessonModel(
      subject: json['subject'],
      user_id: json['user_id'],
      level: json['level'],
      class_name: json['class_name'],
      type: json['type'],
      student_count: json['student_count'],
      progress: json['progress'],
      price: json['price'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'subject': subject,
      'user_id': user_id,
      'level': level,
      'class_name': class_name,
      'type': type,
      'student_count': student_count,
      'progress': progress,
      'price': price,
    };
  }

  LessonModel copyWith({
    String? subject,
    int? user_id,
    String? level,
    String? class_name,
    String? type,
    int? student_count,
    double? progress,
    double? price,
  }) {
    return LessonModel(
      subject: subject ?? this.subject,
      user_id: user_id ?? this.user_id,
      level: level ?? this.level,
      class_name: class_name ?? this.class_name,
      type: type ?? this.type,
      student_count: student_count ?? this.student_count,
      progress: progress ?? this.progress,
      price: price ?? this.price,
    );
  }
}


  