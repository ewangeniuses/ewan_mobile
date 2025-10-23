import 'package:dio/dio.dart';
import 'package:ewan_mobile_app/data/models/available_times.dart';
import 'package:ewan_mobile_app/data/models/subject_model.dart';

import '../models/user_model.dart';
import '../services/api_service.dart';
import '../../core/constants/api_endpoints.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AvailableTimesRepository {
  final ApiService _api = ApiService();
  final storage = FlutterSecureStorage();



  Future<List<AvailableTimes>> getAvailableTimes() async {
    
   
          try {
              await Future.delayed(const Duration(seconds: 10)); // simulate API call
    // Replace with actual API call
     final String subject;
  final String level;
  final String lessonClass;
  final int studentCount;
  final int completedLectures;
  final int totalLectures;
  final String price;
  final String studentName;
    final response = [
      {
        "day": 1,
        "time_slots": [
          {"id": 1, "time": "09:00", "lesson": null},
          {"id": 2, "time": "10:00", 
          "lesson": {
            "id": 1,
            "subject": "رياضيات",
             "lesson_class": "الصف الثالث",
            "level": " المرحلة الابتدائية",
            "url" : null,
            "student_count": 5,
            "price": "50",
            "completedLectures": 5,
          }
          
          },
          {"id": 3, "time": "11:00", "lesson": null},
        ]
      },
      {
        "day": 2,
        "time_slots": [
          {"id": 4, "time": "09:00", "lesson": null},
          {"id": 5, "time": "10:00", "lesson": null},
          {"id": 6, "time": "11:00", "lesson": null},
        ]
      },
      {
        "day": 3,
        "time_slots": [
          {"id": 7, "time": "09:00", "lesson": null},
          {"id": 8, "time": "10:00", "lesson": null},
          {"id": 9, "time": "11:00", "lesson": null},
        ]
      },
      {
        "day": 4,
        "time_slots": [
          {"id": 10, "time": "09:00", "lesson": null},
          {"id": 11, "time": "10:00", "lesson": null},
          {"id": 12, "time": "11:00", "lesson": null},
        ]
      },
      {
        "day": 5,
        "time_slots": [
          {"id": 13, "time": "09:00", "lesson": null},
          {"id": 14, "time": "14:00",
            "lesson": {
            "id": 1,
            "subject": "رياضيات",
             "lesson_class": "الصف الثالث",
            "level": " المرحلة الابتدائية",
            "url" : "https://zoom.us/join?confno=1234567890",
            "student_count": 5,
            "price": "50",
            "completedLectures": 5,
          }
          
          },
          {"id": 15, "time": "11:00", "lesson": null},
        ]
      },
      {
        "day": 6,
        "time_slots": [
          {"id": 16, "time": "09:00", "lesson": null},
          {"id": 17, "time": "16:00",
           "lesson": {
            "id": 1,
            "subject": "رياضيات",
             "lesson_class": "الصف الثالث",
            "level": " المرحلة الابتدائية",
            "url" : "https://zoom.us/join?confno=1234567890",
            "student_count": 5,
            "price": "50",
            "completedLectures": 5,
          }
          },
          {"id": 18, "time": "11:00", "lesson": null},
        ]
      },
      {
        "day": 7,
        "time_slots": [
          {"id": 19, "time": "09:00", "lesson": null},
          {"id": 20, "time": "10:00", "lesson": null},
          {"id": 21, "time": "11:00", "lesson": null},
        ]
      },
    ];

    return response.map((e) => AvailableTimes.fromJson(e)).toList();
        // Call API to invalidate token
    //   final response =  await _api.get(
    //       ApiEndpoints.getubjects, // replace with your logout endpoint
    //        Options(
    //         headers: {
    //           'Accept': 'application/json',
    //         },
    //       ),
    //     );

        
    // final List data = response.data as List;
    //   return data.map((e) => SubjectModel.fromJson(e)).toList();
  } on DioException catch (e) {
    final msg = e.response?.data ?? e.message;
    throw Exception("Login failed: $msg");
  }
    
} 

  Future<void> updateAvailableTimes(requestBody) async {
    try {
      // Simulate network delay
      await Future.delayed(const Duration(seconds: 2));

      // // Convert AvailableTimes list to JSON
      // final List<Map<String, dynamic>> jsonList =
      //     requestBody.map((e) => e.toJson()).toList();

      // Make API call to update available times
      // Replace with actual API call
      print("Updated Available Times: ${requestBody}");
    } on DioException catch (e) {
      final msg = e.response?.data ?? e.message;
      throw Exception("Update available times failed: $msg");
    }
  }
}
