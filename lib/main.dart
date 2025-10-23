
import 'package:ewan_mobile_app/app_keys.dart';
import 'package:ewan_mobile_app/presentation/screens/Register_screen.dart';
import 'package:ewan_mobile_app/presentation/screens/courses_screen.dart';
import 'package:ewan_mobile_app/presentation/screens/edit_profile_screen.dart';
import 'package:ewan_mobile_app/presentation/screens/home/home_screen.dart';
import 'package:ewan_mobile_app/presentation/screens/lessons_managements/classes_manage_screen.dart';
import 'package:ewan_mobile_app/presentation/screens/lessons_managements/lessons_manage_screen.dart';
import 'package:ewan_mobile_app/presentation/screens/lessons_managements/levels_manage_screen.dart';
import 'package:ewan_mobile_app/presentation/screens/lessons_managements/subjects_manage_screen.dart';
import 'package:ewan_mobile_app/presentation/screens/lessons_screen.dart';
import 'package:ewan_mobile_app/presentation/screens/my_lessons_screen.dart';
import 'package:ewan_mobile_app/presentation/screens/notifications_screen.dart';
import 'package:ewan_mobile_app/presentation/screens/courses_manage_screen.dart';
import 'package:ewan_mobile_app/presentation/screens/payment_method_manage_screen.dart';
import 'package:ewan_mobile_app/presentation/screens/profite_manage_screen.dart';
import 'package:ewan_mobile_app/presentation/screens/roles_screen.dart';
import 'package:ewan_mobile_app/presentation/screens/schedule_screen.dart';
import 'package:ewan_mobile_app/presentation/screens/send_phone_number_screen.dart';
import 'package:ewan_mobile_app/presentation/screens/set_new_password_screen.dart';
import 'package:ewan_mobile_app/presentation/screens/splash_screen.dart';
import 'package:ewan_mobile_app/presentation/screens/teacher_orders_screen.dart';
import 'package:ewan_mobile_app/presentation/screens/web_view_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/theme/app_theme.dart';
import 'presentation/screens/login_screen.dart';

void main() {
   WidgetsFlutterBinding.ensureInitialized();
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {

  
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
   
    return MaterialApp(
      scaffoldMessengerKey: scaffoldMessengerKey,
      title: 'إيوان العباقرة',
      theme: AppTheme.lightTheme,
      builder: (context, child) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: child!,
    );
  },
      home: SplashScreen(),
      routes: {
        '/home' : (context) => const HomeScreen(),
        '/login': (context) => const LoginScreen(),
        '/splash': (context) => const SplashScreen(),
        '/register': (context) => const RegisterScreen(),
        '/lessons': (context) => const LessonsScreen(),
        '/courses': (context) => const CoursesScreen(),
        '/orders': (context) => const TeacherOrdersScreen(),
        '/my-lessons': (context) => const MyLessonsScreen(),
        '/edit-profile': (context) => const EditProfileScreen(),
        '/edit-password': (context) => const SetNewPasswordScreen(),
        '/roles' : (context) => const RolesScreen(),
        '/levels-manage' : (context) =>  SubjectsManageScreen(),
        // '/classes-manage' : (context) =>  ClassesScreen(),
        // '/subjects-manage' : (context) =>  SubjectsScreen(),
        '/lessons-manage' : (context) =>  LessonsManageScreen(),
        '/schedule-manage' : (context) =>  ScheduleScreen(),
        '/courses-manage' : (context) =>  CoursesManageScreen(),
        '/profite-manage' : (context) =>  ProfiteManageScreen(),
        '/payment-manage' : (context) =>  PaymentMethodManageScreen(),
        '/send-phone' : (context) =>  SendPhoneNumberScreen(),
        '/notifications' : (context) =>  NotificationsScreen(),
        '/webview' : (context) =>  WebViewScreen(),

      },
    );
  }
}
