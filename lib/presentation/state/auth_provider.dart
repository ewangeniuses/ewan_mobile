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
  Future<void> updateUser(UserModel updatedUser) async {
    state = const AsyncValue.loading();
    try {
      // final user = await _repository.updateUser(updatedUser); // call repository update
      state = AsyncValue.data(updatedUser); // update state with new user data
    } catch (e, st) {
      print(e);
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
