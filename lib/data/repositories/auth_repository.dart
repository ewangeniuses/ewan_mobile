import 'package:dio/dio.dart';

import '../models/user_model.dart';
import '../services/api_service.dart';
import '../../core/constants/api_endpoints.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthRepository {
  final ApiService _api = ApiService();
  final storage = FlutterSecureStorage();

Future<UserModel> login(String email, String password) async {
  try {
    // final response = await _api.post(
    //   ApiEndpoints.login,
    //   {
    //     "email": email,
    //     "password": password,
    //   },
    //   Options(
    //     headers: {
    //       'Content-Type': 'application/json',
    //       'Accept': 'application/json',
    //     },
    //   ),
    // );
    // Simulated response for testing
     await Future.delayed(const Duration(seconds: 2)); // simulate network delay
   final response = {
    "user": {
        "role": "teacher",
        "data": {
        "id": 5,
        "first_name": "abooody updated now",
        "last_name": "tooot",
        "email": "teacher@example.com",
        "phone_number": "+966-573838872",
        "email_verified_at": null,
        "role_id": 3,
        "gender": "male",
        "nationality": "Saudi",
        "verification_code": null,
        "social_provider": null,
        "social_provider_id": null,
        "is_active": 0,
        "profile_photo": {
            "file_path": "http://myewanlaravelapp.loca.lt/storage/profile_photos/y0jot2HdcxWJEtrRs90GcbOcL50N24POiudV9cKp.jpg"
        },
        "resume": {
            "file_path": "http://myewanlaravelapp.loca.lt/storage/profile_photos/y0jot2HdcxWJEtrRs90GcbOcL50N24POiudV9cKp.jpg"
        },
        "certificate": {
            "file_path": "http://myewanlaravelapp.loca.lt/storage/profile_photos/y0jot2HdcxWJEtrRs90GcbOcL50N24POiudV9cKp.jpg"
        },
        "reviews": [],
        "rating": 0,
        "bio": "this s a bio",
        "total_students": 0,
        "verified": false,
        "service": "دروس خصوصية",
        "teach_individual": 1,
        "individual_hour_price": 12,
        "teach_group": 1,
        "group_hour_price": 20,
        "max_group_size": 4,
        "min_group_size": 1,
        
        "teacher_services": [
            {
                "id": 7,
                "teacher_id": 5,
                "service_id": 4,
                "created_at": "2025-10-13T12:36:30.000000Z",
                "updated_at": "2025-10-13T12:36:30.000000Z"
            },
            {
                "id": 8,
                "teacher_id": 5,
                "service_id": 5,
                "created_at": "2025-10-13T12:36:30.000000Z",
                "updated_at": "2025-10-13T12:36:30.000000Z"
            }
        ]
        },
    },
    "token": "26|DKHFnMmqLJ4seKs1C4Esv2YqkgoXtXQwX1K7nyJd"
};

    // Laravel usually returns { "user": {...}, "token": "..." }
    final user = response['user'];
    final data = (response['user'] as Map<String, dynamic>?)?['data'] as Map<String, dynamic>? ?? {};

    final token = response['token'] as String;
    // final user = UserModel.fromJson(data['user']);

    // Save token locally
    print("user => $user");
    print("data => $data");
    print("token => $token");
    await storage.write(key: 'token', value: token);
    
    final userModel = UserModel.fromJson({
      ...data,
      "token": token,
    });

    return userModel;
    
  } on DioException catch (e) {
    final msg = e.response?.data ?? e.message;
    throw Exception("Login failed: $msg");
  }
}

Future<UserModel> verifyCode(int otp,int user_id) async {
  try {
    final response = await _api.post(
      ApiEndpoints.verify,
      {
        "user_id": user_id,
       
        "code" : otp,
       
      },
      Options(
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    // Laravel usually returns { "user": {...}, "token": "..." }
    
    final token = response.data['token'];
    final user = response.data['user'];
    await storage.write(key: 'token', value: token);

    return UserModel.fromJson(user);


    // final user = UserModel.fromJson(data['user']);

    // Save token locally
    
    
    
  } on DioException catch (e) {
    final msg = e.response?.data ?? e.message;
    throw Exception("Login failed: $msg");
  }
}

Future<UserModel> sendCode(String phone) async {
  try {
      // final token = await storage.read(key: 'token');
    final response = await _api.post(
      ApiEndpoints.sendCode,
      {
        "phone_number": phone,
       },
      Options(
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );


    final data = response.data;
    final user = UserModel.fromJson(data['user']);

    // Save token locally
    
    return user;
    
  } on DioException catch (e) {
    final msg = e.response?.data ?? e.message;
    throw Exception("Login failed: $msg");
  }
}

Future<UserModel> register(
    String first_name, 
    String last_name,
    String email,
    String phone_number,
    String gender,
    String nationality,
  ) async {
  try {
    final response = await _api.post(
      ApiEndpoints.register,
      {
        "email": email,
        "first_name" : first_name,
        "last_name" : last_name,
        "phone_number" : phone_number,
        "gender" : gender,
        "nationality" : nationality,
        "role_id" : 2
      },
      Options(
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    // Laravel usually returns { "user": {...}, "token": "..." }
    final data = response.data;
    // final user = UserModel.fromJson(data['user']);

    // Save token locally
    await storage.write(key: 'token', value: data['token']);
    print("--> daata from register response $data");
    final user = UserModel.fromJson(data['user']);
    return user;
  } on DioException catch (e) {
    final msg = e.response?.data ?? e.message;
    throw Exception("Login failed: $msg");
  }
}

Future<UserModel> getUser(String token) async {
  try {
    // final response = await _api.get(
    //   ApiEndpoints.getUser,
    //   Options(
    //     headers: {
    //       'Accept': 'application/json',
    //       'Authorization': 'Bearer $token',
    //     },
    //   ),
    // );
 await Future.delayed(const Duration(seconds: 2)); // simulate network delay
       final response = {

        "data": {
        "id": 5,
        "first_name": "abooody updated now",
        "last_name": "tooot",
        "email": "teacher@example.com",
        "phone_number": "+966-573838872",
        "email_verified_at": null,
        "role_id": 2,
        "gender": "male",
        "nationality": "Saudi",
        "verification_code": null,
        "social_provider": null,
        "social_provider_id": null,
        
        "profile" :{
          "id":1,
        "user_id":5,
        "profile_photo": "https://images.unsplash.com/photo-1512941937669-90a1b58e7e9c?w=400",
        "resume": "https://www.sbs.ox.ac.uk/sites/default/files/2019-01/cv-template.pdf",
        "certificate": "https://careerdevelopment.princeton.edu/sites/g/files/toruqf1041/files/media/cv_vs._resume_guide_1.pdf",
        "reviews": [],
        "rating": 0,
        "bio": "this s a bio",
        "total_students": 0,
        "verified": 0,
        "is_active": 0,
        "service": "دروس خصوصية",
        "teach_individual": 1,
        "individual_hour_price": 12,
        "teach_group": 1,
        "group_hour_price": 20,
        "max_group_size": 4,
        "min_group_size": 1,
        
        "teacher_services": [
            {
                "id": 7,
                "teacher_id": 5,
                "service_id": 4,
                "created_at": "2025-10-13T12:36:30.000000Z",
                "updated_at": "2025-10-13T12:36:30.000000Z"
            },
            {
                "id": 8,
                "teacher_id": 5,
                "service_id": 5,
                "created_at": "2025-10-13T12:36:30.000000Z",
                "updated_at": "2025-10-13T12:36:30.000000Z"
            }
        ]
        }
       
        },
    
   
};

    final data = response;

    print("--> Data from Get User response: $data");

    // Ensure the 'data' key exists
    final userData = Map<String, dynamic>.from(data['data'] ?? {});


 


  // print(  "--> Complete user data for model: $userData");
    // Now safely convert to model
    final user = UserModel.fromJson(userData);
    print("---> User model: ${user.toJson()}");
    return user;
  } on DioException catch (e) {
    final msg = e.response?.data ?? e.message;
    throw Exception("Get user failed: $msg");
  }
}
// logout method
Future<void> logout() async {
    // Read token
    final token = await storage.read(key: 'token');

    if (token != null) {
      try {
        // Call API to invalidate token
        await _api.post(
          ApiEndpoints.logout,{}, // replace with your logout endpoint
           Options(
            headers: {
              'Accept': 'application/json',
              'Authorization': 'Bearer $token',
            },
          ),
        );
      await storage.delete(key: 'token');
      } catch (e) {
        print("Logout API error: $e");
        // ignore API error, still clear local token
      }

      // Delete token from secure storage
    }
  }

Future<UserModel> updateUser(FormData formData) async {
  print("==>> Updating user with formData: ${formData.fields}, files: ${formData.files.map((f) => f.value.filename).toList()}");
  final token = await storage.read(key: 'token');
  try {
    // final response = await  _api.put(
    //   ApiEndpoints.updateProfile,
    //   formData,
    //   Options(
    //     headers: {
    //       'Accept': 'application/json',
    //       'Authorization': 'Bearer $token',
    //     },  
    //   ),
    // );

    await Future.delayed(const Duration(seconds: 2)); // simulate network delay
       final response = {

        "data": {
        "id": 5,
        "first_name": "abooody updated now",
        "last_name": "tooot",
        "email": "teacher@example.com",
        "phone_number": "+966-573838872",
        "email_verified_at": null,
        "role_id": 3,
        "gender": "male",
        "nationality": "Saudi",
        "verification_code": null,
        "social_provider": null,
        "social_provider_id": null,
        
        "profile" :{
          "id":1,
        "user_id":5,
        "profile_photo": "https://images.unsplash.com/photo-1512941937669-90a1b58e7e9c?w=400",
        "resume": "https://www.sbs.ox.ac.uk/sites/default/files/2019-01/cv-template.pdf",
        "certificate": "https://careerdevelopment.princeton.edu/sites/g/files/toruqf1041/files/media/cv_vs._resume_guide_1.pdf",
        "reviews": [],
        "rating": 0,
        "bio": "this s a bio",
        "total_students": 0,
        "verified": 0,
        "is_active": 0,
        "service": "دروس خصوصية",
        "teach_individual": 1,
        "individual_hour_price": 12,
        "teach_group": 1,
        "group_hour_price": 20,
        "max_group_size": 4,
        "min_group_size": 1,
        
        "teacher_services": [
            {
                "id": 7,
                "teacher_id": 5,
                "service_id": 4,
                "created_at": "2025-10-13T12:36:30.000000Z",
                "updated_at": "2025-10-13T12:36:30.000000Z"
            },
            {
                "id": 8,
                "teacher_id": 5,
                "service_id": 5,
                "created_at": "2025-10-13T12:36:30.000000Z",
                "updated_at": "2025-10-13T12:36:30.000000Z"
            }
        ]
        }
       
        },
    
   
};


    final data = response;

    print("==>> Data from Update User response: $data");
    final userData = Map<String, dynamic>.from(data['data'] ?? {});
    
    final updatedUser = UserModel.fromJson(userData);
    return updatedUser;
  } on DioException catch (e) {
    final msg = e.response?.data ?? e.message;
    throw Exception("Update failed: $msg");

}}
 
}
