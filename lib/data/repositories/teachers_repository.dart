import 'package:dio/dio.dart';
import 'package:ewan_mobile_app/data/models/TeacherModel.dart';


import '../models/user_model.dart';
import '../services/api_service.dart';
import '../../core/constants/api_endpoints.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class TeachersRepository {
  final ApiService _api = ApiService();
  final storage = FlutterSecureStorage();



  Future<List<TeacherModel>> getTeachers() async {
    
   
          try {
              await Future.delayed(const Duration(seconds: 10)); // simulate API call
    // Replace with actual API call
    final response = [
  {
    "id": 1,
    "first_name": "meido",
    "last_name": "momo",
    "email": "meido@gmail.com",
    "phone_number": "0567390552",
    "email_verified_at": null,
    "role_id": 3,
    "gender": "male",
    "nationality": "Sudanese",
            
    "verification_code": null,
    "social_provider": null,
    "social_provider_id": null,
    "is_active": 0,

    "profile_image": "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150&h=150&fit=crop&crop=face",
    "reviews": [],
    "rating": 4.8,
   
    "bio": "مدرس رياضيات خبرة 8 سنوات، متخصص في المرحلة الثانوية والجامعية",
    
    "total_students": 120,
   
    "verified": true,
    "service": "دروس خصوصية",
    "available_times": [
        
      {
        "id" : 1,
        "day" : "الاحد",
         "times" :   [
            { "id" : 1, "time" : "5:00 PM"},
            { "id" : 1, "time" : "7:00 PM"},
            { "id" : 1, "time" : "9:00 PM"},
           
            ]
        },
      {
        "id" : 1,
        "day" : "الاتنين",
         "times" :   [
            { "id" : 1, "time" : "10:00 AM"},
           
            ]
        },
    ],
     
                "teach_individual": 1,
                "individual_hour_price": 100.00,
                "teach_group": 1,
                "group_hour_price": 80.00,
                "max_group_size": 5,
                "min_group_size": 2,
              "teacher_subjects": [
                {
                    "id": 1,
                    "teacher_id": 5,
                    "title" : "رياضيات",
                    "class_id" : 3,
                    "class_level_id" : 1,
                    "class_level_title" : "المرحلة الابتدائية",
                    "class_title" : "الصف الخامس",
                    "category_id" : 2,
                    "hourly_rate": null,
                    "proficiency": null,
                   
                },
                {
                    "id": 2,
                    "teacher_id": 5,
                    "title" : "رياضيات متقدمة",
                    "class_id" : 4,
                    "class_level_id" : 1,
                    "class_level_title" : "المرحلة المتوسطة",
                    "class_title" : "الصف الاول",
                    "category_id" : 3,
                    "hourly_rate": null,
                    "proficiency": null,
                   
                },
                {
                    "id": 3,
                    "teacher_id": 5,
                    "title" : "علوم",
                    "class_id" : 4,
                    "class_level_id" : 1,
                    "class_level_title" : "المرحلة المتوسطة",
                    "class_title" : "الصف الاول",
                    "category_id" : 3,
                    "hourly_rate": null,
                    "proficiency": null,
                   
                },
                {
                    "id": 4,
                    "teacher_id": 5,
                    "title" : "لغة انجليزية",
                    "class_id" : 4,
                    "class_level_id" : 1,
                    "class_level_title" : "المرحلة المتوسطة",
                    "class_title" : "الصف الاول",
                    "category_id" : 3,
                    "hourly_rate": null,
                    "proficiency": null,
                   
                },
                {
                    "id": 5,
                    "teacher_id": 5,
                    "title" : "مهارات حياتية",
                    "class_id" : 4,
                    "class_level_id" : 1,
                    "class_level_title" : "المرحلة المتوسطة",
                    "class_title" : "الصف الاول",
                    "category_id" : 3,
                    "hourly_rate": null,
                    "proficiency": null,
                   
                },
                
            ]

    },
  
];

    return response.map((e) => TeacherModel.fromJson(e)).toList();
        // Call API to invalidate token
      // final response =  await _api.get(
      //     ApiEndpoints.getTeachers, // replace with your logout endpoint
      //      Options(
      //       headers: {
      //         'Accept': 'application/json',
      //       },
      //     ),
      //   );

        
    // final List data = response.data["data"] as List;
    //   return data.map((e) => TeacherModel.fromJson(e)).toList();
  } on DioException catch (e) {
    final msg = e.response?.data ?? e.message;
    throw Exception("Login failed: $msg");
  }
    
} 
}
