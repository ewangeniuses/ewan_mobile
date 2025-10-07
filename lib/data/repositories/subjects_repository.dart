import 'package:dio/dio.dart';
import 'package:ewan_mobile_app/data/models/subject_model.dart';

import '../models/user_model.dart';
import '../services/api_service.dart';
import '../../core/constants/api_endpoints.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SubjectsRepository {
  final ApiService _api = ApiService();
  final storage = FlutterSecureStorage();



  Future<List<SubjectModel>> getSubjects() async {
    
   
          try {
              await Future.delayed(const Duration(seconds: 10)); // simulate API call
    // Replace with actual API call
    final response = [
      {
        "id": 1,
        "title": "رياضيات",
      
      },
      {
        "id": 2,
        "title": "فيزياء",
      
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
