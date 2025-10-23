import 'package:ewan_mobile_app/presentation/screens/schedule_screen.dart';
import 'package:ewan_mobile_app/presentation/state/auth_provider.dart';
import 'package:ewan_mobile_app/presentation/widgets/OrderBottomSheet.dart';
import 'package:ewan_mobile_app/presentation/widgets/appBarWidget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../widgets/bottom_navbar.dart';
import 'home_sections.dart';
import '../profile_screen.dart';
import '../settings_screen.dart';
import '../lessons_screen.dart';
import '../my_lessons_screen.dart';

class HomeScreen extends ConsumerStatefulWidget {
   // "visitor", "student", "teacher"
  const HomeScreen({super.key, });

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  int _currentIndex = 0;

  List<Widget> _getScreens(role) {
    switch (role) {
      case 2:
        return [
          StudentHomeSection(),
          const MyLessonsScreen(),
          const ProfileScreen(),
        
        ];
      case 3:
        return [
          TeacherHomeSection(),
          const MyLessonsScreen(),
          const ProfileScreen(),
        
        ];
      default: // visitor
        return [
          VisitorHomeSection(),
          const ProfileScreen(),
        
        ];
    }
  }

  List<BottomNavigationBarItem> _getNavItems(role) {
    switch (role) {
      case 2:
        return const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.book), label: "My Lessons"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
         
        ];
      case 3:
        return const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
       BottomNavigationBarItem(icon: Icon(Icons.schedule), label: "My Lessons"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
          // BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Settings"),
        ];
      default: // visitor
        return const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
         
        ];
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);

    return authState.when(
  data: (user) {
    if (user == null) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
    Navigator.of(context).pushNamedAndRemoveUntil('/login', (route) => false);
  });
           return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
      }
      
    final screens = _getScreens(user!.role_id);
    final navItems = _getNavItems(user!.role_id);
    final theme = Theme.of(context);

   return Scaffold(
    backgroundColor: Colors.white,
      appBar: AppBarWidget(
        leading_widget: Container(
          alignment: Alignment(0, 0),

          child: Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            alignment: WrapAlignment.center,
            children: [
           
            
            InkWell(
              onTap: () {
                 Navigator.pushNamed(context, '/notifications');
              },
              child: Stack(
                children: [
                  Icon(Icons.notifications, color: Colors.white, size: 28,),
                  Positioned(child: CircleAvatar(
                    backgroundColor: Colors.red,
                    radius: 8,
                    child: Text("3",style: TextStyle(fontSize: 10,color: Colors.white),),
                  ))
                ],
              ),
            ),
          ],),
        ),
      ),
      body: screens[_currentIndex],
      bottomNavigationBar: CustomBottomNavBar(
         key: ValueKey(user!.role_id),
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
        items: navItems,
      ),
       floatingActionButton:  user!.role_id != 1 ? null : FloatingActionButton.extended(
        backgroundColor: theme.primaryColor,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        onPressed: (){
          // Call it from your TeachRequestCard or anywhere else
          showOrderBottomSheet(context);
        },
        label: Text("إضافة طلب"),
      ),
    );
  },
    loading: () =>   Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          ),
                              error: (err, _) {
                                // show error message
                                WidgetsBinding.instance.addPostFrameCallback((_) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text(err.toString())),
                                  );
                                });
                                // ✅ Must still return a widget
                                return Scaffold(
                                  body: Center(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                    Icon(Icons.error_outline, color: Colors.red, size: 64),
                                    SizedBox(height: 16),
                                    Text(
                                      'Something went wrong!',
                                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                                    ),
                                    SizedBox(height: 8),
                                    Text(
                                      '$err',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(color: Colors.grey),
                                    ),
                                    SizedBox(height: 16),
                                    ElevatedButton(
                                      onPressed: () {
                                      // Retry logic or navigation
                                      ref.refresh(authProvider);
                                      },
                                      child: Text('Retry'),
                                    ),
                                    ],
                                  ),
                                  ),
                                );
                              },
);
    

    
  }
}
