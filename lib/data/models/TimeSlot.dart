// models/day_availability.dart
import 'package:flutter/material.dart';

class TimeSlot {
  final int id;
  final Lesson? lesson;
  final TimeOfDay time; // 0-23
  TimeSlot({required this.id,required this.time,this.lesson});


  factory TimeSlot.fromJson(Map<String, dynamic> json) {
    final timeParts = json['time'].split(':');
    final hour = int.parse(timeParts[0]);
    final minute = int.parse(timeParts[1]);
    return TimeSlot(
      id: json['id'],
      time: TimeOfDay(hour: hour, minute: minute),
      lesson: json['lesson'] != null
          ? Lesson.fromJson(json['lesson'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final hour = time.hour.toString().padLeft(2, '0');
    final minute = time.minute.toString().padLeft(2, '0');
    return {
      'id': id,
      'time': '$hour:$minute',
      'lesson': lesson != null
          ? lesson!.toJson()
          : null,
    };
  }
}

class Lesson {
  final String subject;
  final String level;
  final String? url;
  final String lessonClass;
  final int studentCount;
  final int completedLectures;

  final String price;



  Lesson({
    required this.subject,
    required this.level,
    required this.lessonClass,
    required this.studentCount,
    required this.completedLectures,
    this.url,
    required this.price,

  });

  factory Lesson.fromJson(Map<String, dynamic> json) {
    return Lesson(
      subject: json['subject'] ?? '',
      level: json['level'] ?? '',
      lessonClass: json['lesson_class']?? '0',
      studentCount: json['student_count'] ?? 0,
      completedLectures: json['completedLectures'] ?? 0,
      url: json['url'],
      price: json['price'] ?? '0.0',
     
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'subject': subject,
      'level': level,
      'lesson_class': lessonClass,
      'student_count': studentCount,
      'completedLectures': completedLectures,
      'url': url,
      'price': double.tryParse(price) ?? 0.0,
      
    };
  }
}