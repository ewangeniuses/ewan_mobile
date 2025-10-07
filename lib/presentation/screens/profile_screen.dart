import 'package:ewan_mobile_app/data/models/user_model.dart';
import 'package:ewan_mobile_app/presentation/state/auth_provider.dart';
import 'package:ewan_mobile_app/presentation/widgets/setting_item_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {

  File? _pickedImage;
final ImagePicker _picker = ImagePicker();

Future<void> _pickImage(ImageSource source) async {
  final authNotifier = ref.read(authProvider.notifier);
  final user = ref.read(authProvider).value;
  final pickedFile = await _picker.pickImage(source: source);
  if (pickedFile != null) {
    setState(()  {
     
      _pickedImage = File(pickedFile.path);
      
    });

     if (user != null) {
      final updatedUser = user.copyWith(
        profile: user!.profile!.copyWith(
          profile_photo: pickedFile.path
        )
      );
      await authNotifier.updateUser(updatedUser);
    }
  }
}

  Widget _buildProfileImage(UserModel? user) {
  if (_pickedImage != null) {
    // Local file just picked
    return CircleAvatar(
      radius: MediaQuery.of(context).size.width * 0.2,
      backgroundImage: FileImage(_pickedImage!),
    );
  } else if (user?.profile?.profile_photo != null &&
             user!.profile!.profile_photo!.isNotEmpty) {
    final photo = user.profile!.profile_photo!;
    
    // If it's a local file path
    if (photo.startsWith('/')) {
      return CircleAvatar(
        radius: MediaQuery.of(context).size.width * 0.2,
        backgroundImage: FileImage(File(photo)),
      );
    }
    
    // If it's a URL
    return CircleAvatar(
      radius: MediaQuery.of(context).size.width * 0.2,
      backgroundImage: AssetImage(photo),
    );
  } else {
    // Fallback placeholder
    return  CircleAvatar(
      radius: MediaQuery.of(context).size.width * 0.2,
      child: Icon(Icons.person),
    );
  }
}

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);

    return authState.when(data: (user) {

        final theme = Theme.of(context);
    return SafeArea(child: Container(
      height: MediaQuery.of(context).size.height * 0.9,
      child: SingleChildScrollView(
        child: Column(
          children: [
            
            Container(
              
              height: MediaQuery.of(context).size.height * 0.3,
              width: double.infinity,
              child: Center(
                child: Column(
                  children: [
                    Stack(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: InkWell(
                          
                            onTap: () {
                              print("pcked");
          
        },
                            child: _buildProfileImage(user)
                          ),
                        ),
        
                       
                      ],
                    ),
        
                  SizedBox(height: 12,),
                    Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(user!.first_name+" "+user!.last_name,
                                  style: const  TextStyle(
                                    fontWeight: FontWeight.w800, 
                                    fontSize: 20,
                                    color: Colors.black45),
                                  ),
                                 const SizedBox(width: 10,),
                                  Icon(Icons.verified,color:theme.primaryColor,size: 30,),
                      ],
                    ),
        
                  const SizedBox(height: 20,),
                    Container(
                        width: double.infinity,
                        height: 2,
                        decoration: BoxDecoration(
                          color: Colors.grey.withOpacity(0.3)
                        ),
                    )
                  ],
                ),
              ),
            ),
        
            const SizedBox(height: 2,),
        
            SettingItemWidget(
              title: "تعديل الملف الشخصي", 
              icon: Icons.edit,
              onPressed: (){
                user!.role_id != 2 && user!.role_id != 1 ? Navigator.pushNamed(context,'/roles')
                : Navigator.pushNamed(context,'/edit-profile');
              },
              ),
            SettingItemWidget(
              title: "تعديل  كلمة المرور", 
              icon: Icons.edit,
              onPressed: (){
                 Navigator.pushNamed(context,'/edit-password');
              },
              ),
           user!.role_id != 2 ? Container() : SettingItemWidget(
              onPressed: () {
                Navigator.pushNamed(context, '/levels-manage');
              },
              title: "إدارة المراحل الدراسية والمواد", 
              icon: Icons.class_),
            user!.role_id != 2 ? Container() :SettingItemWidget(
              onPressed: () {
                Navigator.pushNamed(context, '/schedule-manage');
              },
              title: "جدول دروسي", 
              icon: Icons.schedule),
           user!.role_id != 2 ? Container() : SettingItemWidget(
              onPressed: () {
                Navigator.pushNamed(context, '/courses-manage');
              },
              title: "إدارة الدورات التدريبية", 
              icon: Icons.class_outlined),
           user!.role_id != 2 ? Container() : SettingItemWidget(
               onPressed: () {
                Navigator.pushNamed(context, '/profite-manage');
              },
              title: "إدارة الأرباح", 
              icon: Icons.money),
          user!.role_id != 2 && user!.role_id != 1 ? Container() :  SettingItemWidget(
               onPressed: () {
                Navigator.pushNamed(context, '/payment-manage');
              },
              title: "إدارة طرق الدفع", 
              icon: Icons.payment_sharp),
            SettingItemWidget(
               onPressed: () {
                Navigator.pushNamed(context, '/notifications');
              },
              title: "الاشعارات", 
              icon: Icons.notifications),
            SettingItemWidget(
          onPressed: () async {
            // Show confirmation dialog
            final shouldLogout = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text('تسجيل الخروج'),
          content: const Text('هل أنت متأكد من تسجيل الخروج؟'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('إلغاء'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(context, true),
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).primaryColor,
              ),
              child: const Text(
                'تسجيل الخروج',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
            );
        
            if (shouldLogout == true && context.mounted) {
        await ref.read(authProvider.notifier).logout(context);
            }
          },
          title: "تسجيل الخروج",
          icon: Icons.logout,
        )
            
            
            
          ],
        ),
      ),
    ));
    }, 
          loading: () => const SizedBox.shrink(),
                              error: (err, _) {
                                // show error message
                                WidgetsBinding.instance.addPostFrameCallback((_) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text(err.toString())),
                                  );
                                });
                                // ✅ Must still return a widget
                                return const SizedBox.shrink();
                              },
    );
    
    
  }
}