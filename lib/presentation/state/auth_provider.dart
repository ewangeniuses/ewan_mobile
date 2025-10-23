import 'package:dio/dio.dart';
import 'package:ewan_mobile_app/core/utils/error_handler.dart';
import 'package:ewan_mobile_app/data/models/user_profile_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/user_model.dart';
import '../../data/repositories/auth_repository.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

// final easyLevel = StateProvider<int>((ref) => 1);

final authProvider = StateNotifierProvider<AuthNotifier, AsyncValue<UserModel?>>(
  (ref) => AuthNotifier(AuthRepository()),
);

class AuthNotifier extends StateNotifier<AsyncValue<UserModel?>> {
  final AuthRepository _repository;
   final storage = FlutterSecureStorage();

  AuthNotifier(this._repository) : super(const AsyncValue.data(null));

  // set user
  void setUser(UserModel? user) {
    state = AsyncValue.data(user);
  }
  // Update user
Future<void> updateUser({required int role_id, required UserModel updatedUser}) async {
  print("Updating user in notifier...");
  print("Updated User: $updatedUser");

  state = const AsyncValue.loading();

  try {
    final formData = FormData.fromMap({
      'first_name': updatedUser.first_name,
      'last_name': updatedUser.last_name,
      'nationality': updatedUser.nationality,
      'phone_number': updatedUser.phone_number,
      "terms_accepted" : true,
      'bio': updatedUser.profile?.user_bio ?? '',
      
      'teach_individual': updatedUser.profile?.teach_individual ?? false,
      'individual_hour_price': updatedUser.profile?.individual_hour_price ?? 0.0,
      'teach_group': updatedUser.profile?.teach_group ?? false,
      'group_hour_price': updatedUser.profile?.group_hour_price ?? 0.0,
      'max_group_size': updatedUser.profile?.max_group_size ?? 0,
      'min_group_size': updatedUser.profile?.min_group_size ?? 0,
      // Add other fields as necessary
      // only send image if user picked one
      if (updatedUser.profile?.profile_photo != null && updatedUser.profile!.profile_photo!.isNotEmpty) 
          'profile_photo': updatedUser.profile!.profile_photo!.startsWith('/') ? await MultipartFile.fromFile(
        updatedUser.profile!.profile_photo!,
        filename: 'profile_${updatedUser.id}.jpg',
          ) : updatedUser.profile!.profile_photo,
        
      
      if (updatedUser.profile?.certificate != null && updatedUser.profile!.certificate!.isNotEmpty) 
          'certificate': updatedUser.profile!.certificate!.startsWith('/') ? await MultipartFile.fromFile(
        updatedUser.profile!.certificate!,
        filename: 'certificate_${updatedUser.id}.${updatedUser.profile!.certificate!.split('.').last}',
          ) : updatedUser.profile!.certificate,
       
      if (updatedUser.profile?.resume != null && updatedUser.profile!.resume!.isNotEmpty) 
        
          'resume': updatedUser.profile!.resume!.startsWith('/') ? await MultipartFile.fromFile(
        updatedUser.profile!.resume!,
        filename: 'resume_${updatedUser.id}.${updatedUser.profile!.resume!.split('.').last}',
          ) : updatedUser.profile!.resume,
       
      'role_id': role_id,
      'services_id': updatedUser.profile?.teacher_services != null
          ? updatedUser.profile!.teacher_services!.map((s) => s['service_id']).toList()
          : [],
        
    });

    final newUser = await _repository.updateUser(formData);
    // update provider state
    state = AsyncValue.data(newUser);
  } on DioException catch (e, st) {
    print("Update failed: ${e.response?.data}");
    state = AsyncValue.error(e, st);
  } catch (e, st) {
    print("Unexpected error: $e");
    state = AsyncValue.error(e, st);
  }
}
  Future<void> login(String email, String password) async {
    state = const AsyncValue.loading();
    
    try {
      // await storage.write(key: 'token', value: "18|adlfbdfbkirv;gv;igvfaih.ab");
      print("login in auth notifier");
      final user = await _repository.login(email, password);
      print("logged in auth notifier");
      state = AsyncValue.data(user);
      // state = AsyncValue.data(UserModel(
      //   id: 1, 
      //   first_name: "عبدالرحمن", 
      //   last_name: "حامد", 
      //   email: "abody@gmail.com", 
      //   gender: "male",
      //   nationality: "sudan",
      //   password: "123456",
      //   phone_number: "+966-71198610",
      //   role_id: 3,
      // token: "18|adlfbdfbkirv;gv;igvfaih.ab",
      // profile: UserProfileModel(
      //   id: 1, 
      //   user_id: 1, 
      //   user_bio: "معا لغداَافضل", 
      //   user_description: "سأساعدك على تجاوز كل الصعوبات", 
      //   profile_photo: "assets/images/abody.jpg", 
      //   verified: true)
      // ));
      print("state set in auth notifier");
    } catch (e, st) {
      print("errrrrorr heerrr   $e");
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> verify(int otp,int user_id) async {
    state = const AsyncValue.loading();
    
    try {
      // await storage.write(key: 'token', value: "18|adlfbdfbkirv;gv;igvfaih.ab");
      // print("verify notifier");
      print("verify notifier here  ===> ${user_id}");
      final user = await _repository.verifyCode(otp,user_id);
      print("logged in auth notifier after verification");
      

      state = AsyncValue.data(user);
      
      
      print("verififed");
    } catch (e, st) {
       final message = ErrorHandler.getErrorMessage(e);
      print("❌Verify  code error: $e");
      state = AsyncValue.error(message, st);
    }
  }
  Future<void> sendOtpCode(String phone) async {
    state = const AsyncValue.loading();
    
    try {
      // await storage.write(key: 'token', value: "18|adlfbdfbkirv;gv;igvfaih.ab");
    
     final user =  await _repository.sendCode(phone);

        state = AsyncValue.data(user);
      
      
      
      print("not verififed");
    } catch (e, st) {
       final message = ErrorHandler.getErrorMessage(e);
      print("❌ Send otp code error: $message");
      state = AsyncValue.error(message, st);
      // print("Send otp code error  $e");
      // state = AsyncValue.error(e, st);
    }
  }

  Future<void> register(
    String first_name, 
    String last_name,
    String email,
    String phone_number,
    String? gender,
    String? nationality,


    ) async {
    state = const AsyncValue.loading();
    
    try {
      // await storage.write(key: 'token', value: "18|adlfbdfbkirv;gv;igvfaih.ab");
      print("login in auth notifier");
      final user = await _repository.register(
        first_name,
        last_name,
        email,
        phone_number,
        gender!,
        nationality!
        );
      print("logged in auth notifier");
      state = AsyncValue.data(user);
     
      print("state set in auth notifier");
    } catch (e, st) {
   final message = ErrorHandler.getErrorMessage(e);
      print("❌ Registration error: $message");
      state = AsyncValue.error(message, st);
    }
  }

    // Logout
 // Alternative approach - better handling
Future<void> logout(BuildContext context) async {
  try {
    // Show loading indicator if needed
    state = const AsyncValue.loading();
    
    // Call repository logout
    await _repository.logout();
    
  } catch (e, st) {
    print('Logout error: $e');
  } finally {
    // Always clear state and navigate, regardless of success/failure
    state = const AsyncValue.data(null);
    
    if (context.mounted) {
      // Use pushReplacementNamed with a slight delay to ensure state updates
      Future.microtask(() {
        Navigator.of(context).pushNamedAndRemoveUntil(
          '/login',
          (route) => false,
        );
      });
    }
  }
}
    // Logout
  Future<void> getUser(String token) async {
    state = const AsyncValue.loading();
    try {
      

      final user = await _repository.getUser(token); // call repository logout
      state =  AsyncValue.data(user); // clear user

    // Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);  
    } catch (e, st) {
      print(e);
      state = AsyncValue.error(e, st);
    }
  }
}
