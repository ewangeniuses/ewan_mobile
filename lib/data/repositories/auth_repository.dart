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
    final response = await _api.post(
      ApiEndpoints.login,
      {
        "email": email,
        "password": password,
      },
      Options(
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    // Laravel usually returns { "user": {...}, "token": "..." }
    final user = response.data['user'];
    final data = response.data['user']['data'];
    final token = response.data['token'];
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

Future<int> sendCode(String phone) async {
  try {
      final token = await storage.read(key: 'token');
    final response = await _api.post(
      ApiEndpoints.sendCode,
      {
        "phone_number": phone,
       },
      Options(
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      ),
    );

    // Laravel usually returns { "user": {...}, "token": "..." }
    if(response.statusCode == 200){
    // final token = response.data['token'];
    // await storage.write(key: 'token', value: token);

    return 200;

    }else {
      print("somtthing wrong");
      return 500;
    }
    // final user = UserModel.fromJson(data['user']);

    // Save token locally
    
    
    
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
        // Call API to invalidate token
      final response =  await _api.get(
          ApiEndpoints.getUser, // replace with your logout endpoint
           Options(
            headers: {
              'Accept': 'application/json',
              'Authorization': 'Bearer $token',
            },
          ),
        );

        
    final data = response.data;
    // final user = UserModel.fromJson(data['user']);

    // Save token locally
    
    print("--> daata from Get User response $data");
    final user = UserModel.fromJson(data['data']);
    return user;
  } on DioException catch (e) {
    final msg = e.response?.data ?? e.message;
    throw Exception("Login failed: $msg");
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

 
}
