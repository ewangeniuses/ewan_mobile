import 'package:dio/dio.dart';
import 'package:ewan_mobile_app/data/models/subject_model.dart';

import '../models/user_model.dart';
import '../services/api_service.dart';
import '../../core/constants/api_endpoints.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SubjectsRepository {
  final ApiService _api = ApiService();
  final storage = FlutterSecureStorage();


  Future<void> updateSubject(subject) async {
    try {
      // Call API to update subject
      // final response =  await _api.put(
      //     "${ApiEndpoints.updateSubject}/${subject.id}", // replace with your update subject endpoint
      //      {
      //       "name": subject.name,
      //       "class_id": subject.classId,
      //       "level_id": subject.levelId,
      //      },
      //      Options(
      //       headers: {
      //         'Accept': 'application/json',
      //       },
      //     ),
      //   );

      // if (response.statusCode != 200) {
      //   throw Exception("Failed to update subject");
      // }
      print("Updating subjects: $subject");

      await Future.delayed(const Duration(seconds: 2)); // simulate API call
    } on DioException catch (e) {
      final msg = e.response?.data ?? e.message;
      throw Exception("Update subject failed: $msg");
    }
  }

  Future<List<SubjectModel>> getSubjects() async {
    
   
          try {
              await Future.delayed(const Duration(seconds: 10)); // simulate API call
    // Replace with actual API call
    final response = [
      {
        "id": 1,
        "name": "رياضيات",
         "class_id": 3,
        "level_id": 1,
      },
      {
        "id": 2,
        "name": "فيزياء",
        "class_id": 3,
        "level_id": 1,
      
      },
      {
        "id": 2,
        "name": "فيزياء",
        "class_id": 2,
        "level_id": 1,
      
      },
      {
        "id": 2,
        "name": "فيزياء",
        "class_id": 4,
        "level_id": 2,
      
      },
    ];

    return response.map((e) => SubjectModel.fromJson(e)).toList();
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
}
