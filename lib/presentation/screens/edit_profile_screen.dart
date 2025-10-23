import 'dart:io';
import 'package:dotted_border/dotted_border.dart';
import 'package:ewan_mobile_app/presentation/widgets/build_files_uploads_widget.dart';
import 'package:ewan_mobile_app/presentation/widgets/build_resume_uploads_widget.dart';
import 'package:ewan_mobile_app/presentation/widgets/service_checkbox_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:open_filex/open_filex.dart';

import '../../../core/theme/app_theme.dart';
import '../../../data/models/user_model.dart';
import '../widgets/TextFieldWidget.dart';
import '../widgets/LoginRegisterButton.dart';
import '../widgets/PhoneNumberFieldWidget.dart';
import '../widgets/NationalityFieldWidget.dart';
import '../widgets/ballsWidget.dart';

import '../state/auth_provider.dart';

class EditProfileScreen extends ConsumerStatefulWidget {
  const EditProfileScreen({super.key});

  @override
  ConsumerState<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends ConsumerState<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _pageController = PageController();

  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _bioController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _singleLessonPriceController = TextEditingController();
  final _groupLessonPriceController = TextEditingController();
  final _minGroupSizeController = TextEditingController();
  final _maxGroupSizeController = TextEditingController();

  String? _selectedCode = "+966";
  String? _selectedNationality;
  String? _selectedGender;
  int? _selectedRole;

  bool _teachSingleLesson = false;
  bool _teachGroupLesson = false;
  bool _isUpdating = false;

  File? _pickedImage;
  final ImagePicker _picker = ImagePicker();
  
  // Two separate certificates
  dynamic? _graduationCertificate;
  dynamic? _cvCertificate;

  List<Map<String, dynamic>> _teacherServices = [
    {
      "id": 4,
      "title": "دروس خصوصية",
      "description": "دروس خصوصية فردية",
      "icon": Icons.person,
    },
    {
      "id": 5,
      "title": "قدرات وتحصيل",
      "description": "دروس لمجموعات صغيرة",
      "icon": Icons.group,
    },
    {
      "id": 2,
      "title": "تعليم لغات",
      "description": "ورش عمل تعليمية",
      "icon": Icons.work,
    },
    {
      "id": 1,
      "title": "دورات تدريبية",
      "description": "دورات تدريبية متخصصة",
      "icon": Icons.school,
    },
  ];

  Future<void> _pickImage(ImageSource source) async {
    final pickedFile = await _picker.pickImage(source: source);
    if (pickedFile != null) {
      setState(() {
        _pickedImage = File(pickedFile.path);
      });
    }
  }

Future<void> _pickCertificate() async {
  try {
    final authState = ref.read(authProvider).value;
    final pickedFile = await _picker.pickMedia();
    if (pickedFile != null) {

      final file = File(pickedFile.path);
      
      // Verify file exists
      if (await file.exists()) {
        setState(() {
       
            _graduationCertificate = file;
            // _cvCertificate = authState?.profile?.resume; // keep existing CV if any
      
        });
      } else {
        // Show error - file doesn't exist
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('فشل في قراءة الملف')),
          );
        }
      }
    }
  } catch (e) {
    debugPrint('Error picking certificate: $e');
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('حدث خطأ أثناء اختيار الملف')),
      );
    }
  }
}
Future<void> _pickResume() async {
  try {
    final authState = ref.read(authProvider).value;
    final pickedFile = await _picker.pickMedia();
    if (pickedFile != null) {

      final file = File(pickedFile.path);
      
      // Verify file exists
      if (await file.exists()) {
        setState(() {
         
            _cvCertificate = file;
            // _graduationCertificate = authState?.profile?.certificate; // keep existing certificate if any
          
        });
      } else {
        // Show error - file doesn't exist
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('فشل في قراءة الملف')),
          );
        }
      }
    }
  } catch (e) {
    debugPrint('Error picking certificate: $e');
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('حدث خطأ أثناء اختيار الملف')),
      );
    }
  }
}

  Widget _buildProfileImage(UserModel? user) {
    final authState = ref.read(authProvider).value;
    
    if (_pickedImage != null) {
      return CircleAvatar(
        radius: 80,
        backgroundImage: FileImage(_pickedImage!),
      );
    }

    if (authState?.profile?.profile_photo != null) {
      return CircleAvatar(
        radius: 80,
        backgroundImage: NetworkImage(authState!.profile!.profile_photo!),
      );
    }
    
    return const CircleAvatar(
      radius: 80,
      child: Icon(Icons.person, size: 40),
    );
  }

  Future<void> _performUpdate(UserModel user) async {
    setState(() {
      _isUpdating = true;
    });

    try {
      // Prepare certificates list
      // List<String> certificates = [];
      // if (_graduationCertificate != null) {
      //   certificates.add(_graduationCertificate!.path);
      // }
      // if (_cvCertificate != null) {
      //   certificates.add(_cvCertificate!.path);
      // }
  print("##> certicates : ${_graduationCertificate}, ${_cvCertificate}");
      await ref.read(authProvider.notifier).updateUser(
        role_id: user.role_id,
        updatedUser: user.copyWith(
          first_name: _firstNameController.text,
          last_name: _lastNameController.text,
          phone_number: (_selectedCode ?? "") + "-" + _phoneController.text,
          nationality: _selectedNationality,
          profile: user.profile?.copyWith(
            profile_photo: _pickedImage != null ? _pickedImage!.path : user.profile?.profile_photo,
            certificate: _graduationCertificate  is File ? _graduationCertificate.path : _graduationCertificate,
            resume: _cvCertificate is File ? _cvCertificate.path : _cvCertificate,
            teacher_services: user.profile?.teacher_services,
            user_bio: _bioController.text,
         
            is_active: user.profile?.is_active ?? true,
            teach_individual: _teachSingleLesson,
            individual_hour_price: _singleLessonPriceController.text.isNotEmpty 
                ? double.parse(_singleLessonPriceController.text) 
                : 0.0,
            teach_group: _teachGroupLesson,
            group_hour_price: _groupLessonPriceController.text.isNotEmpty 
                ? double.parse(_groupLessonPriceController.text) 
                : 0.0,
            max_group_size: _maxGroupSizeController.text.isNotEmpty 
                ? int.parse(_maxGroupSizeController.text) 
                : 0,
            min_group_size: _minGroupSizeController.text.isNotEmpty 
                ? int.parse(_minGroupSizeController.text) 
                : 0,
          ),
        ),

      );
      
      setState(() {
        _isUpdating = false;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("تم الحفظ بنجاح", textAlign: TextAlign.center),
            backgroundColor: Colors.green,
            duration: Duration(seconds: 2),
          ),
        );
        
        // Navigate back or close
        Navigator.of(context).pop();
      }
    } catch (error) {
      setState(() {
        _isUpdating = false;
      });
      
      if (mounted) {
        print("Error updating profile: $error");
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("فشل الحفظ: ${error.toString()}"),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 10),
          ),
        );
      }
    }
  }

  @override
  void initState() {
    super.initState();
    final authState = ref.read(authProvider).value;
  
    
    if (authState != null) {
        print("teacher services init: ${authState.profile?.teacher_services}");
      _firstNameController.text = authState.first_name;
      _lastNameController.text = authState.last_name;
      _phoneController.text = authState.phone_number;
      _bioController.text = authState.profile?.user_bio ?? "";
  
      _teachSingleLesson = authState.profile?.teach_individual ?? false;
      _teachGroupLesson = authState.profile?.teach_group ?? false;
      _singleLessonPriceController.text = authState.profile?.individual_hour_price != 0.0 
          ? (authState.profile?.individual_hour_price.toString() ?? "") 
          : "";
      _groupLessonPriceController.text = authState.profile?.group_hour_price != 0.0 
          ? (authState.profile?.group_hour_price.toString() ?? "") 
          : "";
      _minGroupSizeController.text = authState.profile?.min_group_size != 0 
          ? (authState.profile?.min_group_size.toString() ?? "") 
          : "";
      _maxGroupSizeController.text = authState.profile?.max_group_size != 0 
          ? (authState.profile?.max_group_size.toString() ?? "") 
          : "";
      _selectedNationality = authState.nationality;
      _cvCertificate = authState.profile?.resume;
      _graduationCertificate = authState.profile?.certificate;
    }
  }


  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    final theme = Theme.of(context);

    return authState.when(
      data: (user) {
        if (user == null) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }
        
        return Scaffold(
          appBar: AppBar(
            backgroundColor: theme.primaryColor,
            foregroundColor: Colors.white,
            title: const Text(
              "تعديل الملف الشخصي",
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
          body: SafeArea(
            child: Stack(
              children: [
                BallsWidget(
                  size: 100,
                  alignment: const Alignment(1.2, 0.2),
                  opacity: 0.2,
                  color: theme.primaryColor,
                ),
                BallsWidget(
                  size: 100,
                  alignment: const Alignment(-1.2, 0.9),
                  opacity: 0.2,
                  color: theme.primaryColor,
                ),

                PageView(
                  controller: _pageController,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    // ---------------- Page 1 ----------------
                    SingleChildScrollView(
                      padding: const EdgeInsets.all(16.0),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          children: [
                            Stack(
                              alignment: Alignment.bottomRight,
                              children: [
                                _buildProfileImage(user),
                                Positioned(
                                  child: InkWell(
                                    onTap: () {
                                      showModalBottomSheet(
                                        context: context,
                                        builder: (_) => Wrap(
                                          children: [
                                            ListTile(
                                              leading: const Icon(Icons.photo),
                                              title: const Text("Gallery"),
                                              onTap: () {
                                                Navigator.pop(context);
                                                _pickImage(ImageSource.gallery);
                                              },
                                            ),
                                            ListTile(
                                              leading: const Icon(Icons.camera_alt),
                                              title: const Text("Camera"),
                                              onTap: () {
                                                Navigator.pop(context);
                                                _pickImage(ImageSource.camera);
                                              },
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                    child: CircleAvatar(
                                      backgroundColor: theme.primaryColor,
                                      child: const Icon(Icons.edit, color: Colors.white),
                                    ),
                                  ),
                                )
                              ],
                            ),
                            const SizedBox(height: 20),

                            Row(
                              children: [
                                Expanded(
                                  child: TextFieldWidget(
                                    label: "First Name",
                                    controller: _firstNameController,
                                    prefixIcon: Icons.person,
                                    validator: (v) => v!.isEmpty ? "Required" : null,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: TextFieldWidget(
                                    label: "Last Name",
                                    controller: _lastNameController,
                                    prefixIcon: Icons.person_2,
                                    validator: (v) => v!.isEmpty ? "Required" : null,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),

                            PhoneNumberFieldWidget(
                              controller: _phoneController,
                              selectedCode: _selectedCode,
                              validator: (v) =>
                                  v == null || v.isEmpty ? "Enter phone" : null,
                              onCodeChanged: (code) {
                                setState(() {
                                  _selectedCode = code;
                                });
                              },
                            ),
                            const SizedBox(height: 16),

                            NationalityFieldWidget(
                              selectedNationality: _selectedNationality,
                              validator: (v) =>
                                  v == null ? "Select nationality" : null,
                              onChanged: (n) {
                                setState(() {
                                  _selectedNationality = n;
                                });
                              },
                            ),
                            const SizedBox(height: 16),

                            user.role_id != 3 ? Container() : TextFieldWidget(
                              label: "Bio",
                              controller: _bioController,
                              maxLines: 3,
                            ),
                            const SizedBox(height: 16),

                            // container for services
                            user.role_id != 3 ? Container() : SizedBox(
                              height: MediaQuery.of(context).size.height * 0.35,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Text(
                                    "الخدمات التعليمية",
                                    style: theme.textTheme.titleMedium?.copyWith(
                                      fontWeight: FontWeight.bold,
                                      color: theme.primaryColor,
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  Expanded(
                                    child: ListView.separated(
                                      scrollDirection: Axis.vertical,
                                      itemCount: _teacherServices.length,
                                      separatorBuilder: (_, __) => const SizedBox(width: 12),
                                      itemBuilder: (context, index) {
                                        final service = _teacherServices[index];
                                        final isSelected = user.profile?.teacher_services != null &&
                                            user.profile!.teacher_services!.any((s) => s['service_id'] == service['id']);
                                        return ServiceCheckboxWidget(
                                          serviceName: service['title'],
                                          
                                          isChecked: isSelected,
                                          onChanged: (selected) {
                                            setState(() {
                                              if (selected!) {
                                                user.profile?.teacher_services?.add({
                                                  "id": DateTime.now().millisecondsSinceEpoch, // temporary id
                                                  "teacher_id": user!.id,
                                                  "service_id": service['id'],
                                                  "created_at": DateTime.now().toIso8601String(),
                                                  "updated_at": DateTime.now().toIso8601String(),
                                                });
                                              } else {
                                                user.profile?.teacher_services?.removeWhere((s) => s['service_id'] == service['id']);
                                              }
                                            });
                                          },
                                        );
                                      },
                                    ),
                                  ),
                                 
                                ],
                              ),
                            ),
                            // Lesson Type Section for Teachers
                            if (user.role_id == 3) ...[
                              Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: theme.primaryColor.withOpacity(0.05),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: theme.primaryColor.withOpacity(0.2),
                                    width: 1.5,
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Icon(
                                          Icons.school_outlined,
                                          color: theme.primaryColor,
                                          size: 24,
                                        ),
                                        const SizedBox(width: 8),
                                        Text(
                                          "نوع الدروس المقدمة",
                                          style: theme.textTheme.titleMedium!.copyWith(
                                            fontWeight: FontWeight.bold,
                                            color: theme.primaryColor,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 16),

                                    // Single Lesson Checkbox
                                    InkWell(
                                      onTap: () {
                                        setState(() {
                                          _teachSingleLesson = !_teachSingleLesson;
                                          if (!_teachSingleLesson) {
                                            _singleLessonPriceController.clear();
                                          }
                                        });
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.all(12),
                                        decoration: BoxDecoration(
                                          color: _teachSingleLesson
                                              ? theme.primaryColor.withOpacity(0.1)
                                              : Colors.white,
                                          borderRadius: BorderRadius.circular(10),
                                          border: Border.all(
                                            color: _teachSingleLesson
                                                ? theme.primaryColor
                                                : Colors.grey.shade300,
                                            width: 2,
                                          ),
                                        ),
                                        child: Row(
                                          children: [
                                            Container(
                                              width: 24,
                                              height: 24,
                                              decoration: BoxDecoration(
                                                color: _teachSingleLesson
                                                    ? theme.primaryColor
                                                    : Colors.transparent,
                                                borderRadius: BorderRadius.circular(6),
                                                border: Border.all(
                                                  color: _teachSingleLesson
                                                      ? theme.primaryColor
                                                      : Colors.grey.shade400,
                                                  width: 2,
                                                ),
                                              ),
                                              child: _teachSingleLesson
                                                  ? const Icon(
                                                      Icons.check,
                                                      color: Colors.white,
                                                      size: 16,
                                                    )
                                                  : null,
                                            ),
                                            const SizedBox(width: 12),
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    "دروس فردية",
                                                    style: theme.textTheme.titleSmall!.copyWith(
                                                      fontWeight: FontWeight.bold,
                                                    ),
                                                  ),
                                                  Text(
                                                    "درس خاص واحد لواحد",
                                                    style: theme.textTheme.bodySmall!.copyWith(
                                                      color: Colors.grey.shade600,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Icon(
                                              Icons.person_outline,
                                              color: theme.primaryColor,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),

                                    // Single Lesson Price Field
                                    AnimatedCrossFade(
                                      duration: const Duration(milliseconds: 300),
                                      crossFadeState: _teachSingleLesson
                                          ? CrossFadeState.showSecond
                                          : CrossFadeState.showFirst,
                                      firstChild: const SizedBox.shrink(),
                                      secondChild: Padding(
                                        padding: const EdgeInsets.only(top: 12),
                                        child: TextFormField(
                                          controller: _singleLessonPriceController,
                                          keyboardType: TextInputType.number,
                                          inputFormatters: [
                                            FilteringTextInputFormatter.digitsOnly,
                                          ],
                                          decoration: InputDecoration(
                                            labelText: "سعر الساعة (ريال)",
                                            prefixIcon: Icon(
                                              Icons.attach_money,
                                              color: theme.primaryColor,
                                            ),
                                            filled: true,
                                            fillColor: Colors.white,
                                            border: OutlineInputBorder(
                                              borderRadius: BorderRadius.circular(10),
                                              borderSide: BorderSide(
                                                color: Colors.grey.shade300,
                                              ),
                                            ),
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius: BorderRadius.circular(10),
                                              borderSide: BorderSide(
                                                color: Colors.grey.shade300,
                                              ),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderRadius: BorderRadius.circular(10),
                                              borderSide: BorderSide(
                                                color: theme.primaryColor,
                                                width: 2,
                                              ),
                                            ),
                                          ),
                                          validator: (v) {
                                            if (_teachSingleLesson && (v == null || v.isEmpty)) {
                                              return "يرجى إدخال السعر";
                                            }
                                            return null;
                                          },
                                        ),
                                      ),
                                    ),

                                    const SizedBox(height: 12),

                                    // Group Lesson Checkbox
                                    InkWell(
                                      onTap: () {
                                        setState(() {
                                          _teachGroupLesson = !_teachGroupLesson;
                                          if (!_teachGroupLesson) {
                                            _groupLessonPriceController.clear();
                                            _minGroupSizeController.clear();
                                            _maxGroupSizeController.clear();
                                          }
                                        });
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.all(12),
                                        decoration: BoxDecoration(
                                          color: _teachGroupLesson
                                              ? theme.primaryColor.withOpacity(0.1)
                                              : Colors.white,
                                          borderRadius: BorderRadius.circular(10),
                                          border: Border.all(
                                            color: _teachGroupLesson
                                                ? theme.primaryColor
                                                : Colors.grey.shade300,
                                            width: 2,
                                          ),
                                        ),
                                        child: Row(
                                          children: [
                                            Container(
                                              width: 24,
                                              height: 24,
                                              decoration: BoxDecoration(
                                                color: _teachGroupLesson
                                                    ? theme.primaryColor
                                                    : Colors.transparent,
                                                borderRadius: BorderRadius.circular(6),
                                                border: Border.all(
                                                  color: _teachGroupLesson
                                                      ? theme.primaryColor
                                                      : Colors.grey.shade400,
                                                  width: 2,
                                                ),
                                              ),
                                              child: _teachGroupLesson
                                                  ? const Icon(
                                                      Icons.check,
                                                      color: Colors.white,
                                                      size: 16,
                                                    )
                                                  : null,
                                            ),
                                            const SizedBox(width: 12),
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    "دروس جماعية",
                                                    style: theme.textTheme.titleSmall!.copyWith(
                                                      fontWeight: FontWeight.bold,
                                                    ),
                                                  ),
                                                  Text(
                                                    "درس لمجموعة من الطلاب",
                                                    style: theme.textTheme.bodySmall!.copyWith(
                                                      color: Colors.grey.shade600,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Icon(
                                              Icons.groups_outlined,
                                              color: theme.primaryColor,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),

                                    // Group Lesson Fields
                                    AnimatedCrossFade(
                                      duration: const Duration(milliseconds: 300),
                                      crossFadeState: _teachGroupLesson
                                          ? CrossFadeState.showSecond
                                          : CrossFadeState.showFirst,
                                      firstChild: const SizedBox.shrink(),
                                      secondChild: Padding(
                                        padding: const EdgeInsets.only(top: 12),
                                        child: Column(
                                          children: [
                                            TextFormField(
                                              controller: _minGroupSizeController,
                                              keyboardType: TextInputType.number,
                                              inputFormatters: [
                                                FilteringTextInputFormatter.digitsOnly,
                                              ],
                                              decoration: InputDecoration(
                                                labelText: "الحد الأدنى لحجم المجموعة",
                                                prefixIcon: Icon(
                                                  Icons.group_add,
                                                  color: theme.primaryColor,
                                                ),
                                                filled: true,
                                                fillColor: Colors.white,
                                                border: OutlineInputBorder(
                                                  borderRadius: BorderRadius.circular(10),
                                                  borderSide: BorderSide(
                                                    color: Colors.grey.shade300,
                                                  ),
                                                ),
                                                enabledBorder: OutlineInputBorder(
                                                  borderRadius: BorderRadius.circular(10),
                                                  borderSide: BorderSide(
                                                    color: Colors.grey.shade300,
                                                  ),
                                                ),
                                                focusedBorder: OutlineInputBorder(
                                                  borderRadius: BorderRadius.circular(10),
                                                  borderSide: BorderSide(
                                                    color: theme.primaryColor,
                                                    width: 2,
                                                  ),
                                                ),
                                              ),
                                              validator: (v) {
                                                if (_teachGroupLesson && (v == null || v.isEmpty)) {
                                                  return "يرجى إدخال الحد الأدنى";
                                                }
                                                return null;
                                              },
                                            ),
                                            const SizedBox(height: 12),
                                            TextFormField(
                                              controller: _maxGroupSizeController,
                                              keyboardType: TextInputType.number,
                                              inputFormatters: [
                                                FilteringTextInputFormatter.digitsOnly,
                                              ],
                                              decoration: InputDecoration(
                                                labelText: "الحد الأقصى لحجم المجموعة",
                                                prefixIcon: Icon(
                                                  Icons.group,
                                                  color: theme.primaryColor,
                                                ),
                                                filled: true,
                                                fillColor: Colors.white,
                                                border: OutlineInputBorder(
                                                  borderRadius: BorderRadius.circular(10),
                                                  borderSide: BorderSide(
                                                    color: Colors.grey.shade300,
                                                  ),
                                                ),
                                                enabledBorder: OutlineInputBorder(
                                                  borderRadius: BorderRadius.circular(10),
                                                  borderSide: BorderSide(
                                                    color: Colors.grey.shade300,
                                                  ),
                                                ),
                                                focusedBorder: OutlineInputBorder(
                                                  borderRadius: BorderRadius.circular(10),
                                                  borderSide: BorderSide(
                                                    color: theme.primaryColor,
                                                    width: 2,
                                                  ),
                                                ),
                                              ),
                                              validator: (v) {
                                                if (_teachGroupLesson && (v == null || v.isEmpty)) {
                                                  return "يرجى إدخال الحد الأقصى";
                                                }
                                                return null;
                                              },
                                            ),
                                            const SizedBox(height: 12),
                                            TextFormField(
                                              controller: _groupLessonPriceController,
                                              keyboardType: TextInputType.number,
                                              inputFormatters: [
                                                FilteringTextInputFormatter.digitsOnly,
                                              ],
                                              decoration: InputDecoration(
                                                labelText: "سعر الساعة (ريال)",
                                                prefixIcon: Icon(
                                                  Icons.attach_money,
                                                  color: theme.primaryColor,
                                                ),
                                                filled: true,
                                                fillColor: Colors.white,
                                                border: OutlineInputBorder(
                                                  borderRadius: BorderRadius.circular(10),
                                                  borderSide: BorderSide(
                                                    color: Colors.grey.shade300,
                                                  ),
                                                ),
                                                enabledBorder: OutlineInputBorder(
                                                  borderRadius: BorderRadius.circular(10),
                                                  borderSide: BorderSide(
                                                    color: Colors.grey.shade300,
                                                  ),
                                                ),
                                                focusedBorder: OutlineInputBorder(
                                                  borderRadius: BorderRadius.circular(10),
                                                  borderSide: BorderSide(
                                                    color: theme.primaryColor,
                                                    width: 2,
                                                  ),
                                                ),
                                              ),
                                              validator: (v) {
                                                if (_teachGroupLesson && (v == null || v.isEmpty)) {
                                                  return "يرجى إدخال السعر";
                                                }
                                                return null;
                                              },
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 16),
                            ],

                            const SizedBox(height: 30),

                            LoginRigisterButton(
                              text: user.role_id != 3 ? "حفظ" : "التالي →",
                              onPressed: _isUpdating ? null : () {
                                if (_formKey.currentState!.validate()) {
                                  if (user.role_id == 3) {
                                    _pageController.nextPage(
                                      duration: const Duration(milliseconds: 500),
                                      curve: Curves.easeInOut,
                                    );
                                  } else {
                                    _performUpdate(user);
                                  }
                                }
                              },
                            ),
                          ],
                        ),
                      ),
                    ),

                    // ---------------- Page 2 ----------------
                    SingleChildScrollView(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.file_upload_outlined,
                                color: theme.primaryColor,
                                size: 28,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "رفع المستندات",
                                      style: theme.textTheme.headlineSmall!.copyWith(
                                        color: theme.primaryColor,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      "يرجى رفع شهادة التخرج والسيرة الذاتية",
                                      style: theme.textTheme.bodyMedium?.copyWith(
                                        color: Colors.grey.shade600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 24),

                          // Graduation Certificate Card
                          CertificateCard(
                            key: const ValueKey('graduation_cert'), // Add this
                            title: "شهادة التخرج",
                            description: "شهادة التخرج الجامعية",
                            icon: Icons.school,
                            certificate: _graduationCertificate,
                            onTap: () => _pickCertificate(),
                            onRemove: () {
                              // setState(() {
                              //   _graduationCertificate = null;
                              // });
                            },
                            theme: theme,
                          ),

                          const SizedBox(height: 20),

                          // CV Certificate Card
                          ResumeCard(
                             key: const ValueKey('cv_cert'), // Add this
                            title: "السيرة الذاتية",
                            description: "السيرة الذاتية أو ملف الإنجازات",
                            icon: Icons.description,
                           certificate: _cvCertificate,
                            onTap: () => _pickResume(),
                            onRemove: () {
                              // setState(() {
                              //   _cvCertificate = null;
                              // });
                            },
                            theme: theme,
                          ),

                          const SizedBox(height: 32),

                          // Navigation buttons
                          Row(
                            children: [
                              Expanded(
                                child: ElevatedButton.icon(
                                  onPressed: _isUpdating ? null : () {
                                    _pageController.previousPage(
                                      duration: const Duration(milliseconds: 500),
                                      curve: Curves.easeInOut,
                                    );
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.grey.shade400,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 20,
                                      vertical: 16,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    elevation: 0,
                                  ),
                                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                                  label: const Text(
                                    "رجوع",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                flex: 2,
                                child: ElevatedButton.icon(
                                  onPressed: _isUpdating ? null : () {
                                    if (_graduationCertificate == null && user.profile?.certificate == null) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          backgroundColor: Colors.red,
                                          content: const Text(
                                            "يجب رفع شهادة التخرج",
                                            textAlign: TextAlign.center,
                                          ),
                                          behavior: SnackBarBehavior.floating,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(10),
                                          ),
                                        ),
                                      );
                                      return;
                                    }
                                    if (_cvCertificate == null && user.profile?.resume == null) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          backgroundColor: Colors.orange,
                                          content: const Text(
                                            "يجب رفع السيرة الذاتية",
                                            textAlign: TextAlign.center,
                                          ),
                                          behavior: SnackBarBehavior.floating,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(10),
                                          ),
                                        ),
                                      );
                                      return;
                                    }
                                    _performUpdate(user!);
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: theme.primaryColor,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 20,
                                      vertical: 16,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    elevation: 2,
                                  ),
                                  icon: _isUpdating
                                      ? const SizedBox(
                                          width: 20,
                                          height: 20,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                            color: Colors.white,
                                          ),
                                        )
                                      : const Icon(Icons.check_circle, color: Colors.white),
                                  label: Text(
                                    _isUpdating ? "جاري الحفظ..." : "حفظ الملف الشخصي",
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 16),

                          // Info card
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.blue.shade50,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: Colors.blue.shade200,
                                width: 1,
                              ),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.info_outline,
                                  color: Colors.blue.shade700,
                                  size: 24,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    "يجب رفع كلا الملفين لإكمال عملية التحديث",
                                    style: TextStyle(
                                      color: Colors.blue.shade900,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
                
                // Loading overlay
                if (_isUpdating)
                  Container(
                    color: Colors.black54,
                    child: Center(
                      child: Card(
                        margin: const EdgeInsets.all(32),
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              CircularProgressIndicator(
                                color: theme.primaryColor,
                              ),
                              const SizedBox(height: 16),
                              Text(
                                "جاري حفظ البيانات...",
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                "يرجى الانتظار",
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: Colors.grey.shade600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
      loading: () => const Scaffold(
        body: Center(
          child: CircularProgressIndicator.adaptive(),
        ),
      ),
      error: (err, stack) => Scaffold(
        appBar: AppBar(
          backgroundColor: theme.primaryColor,
          foregroundColor: Colors.white,
          title: const Text(
            "خطأ",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.error_outline, color: Colors.red.shade700, size: 60),
                const SizedBox(height: 16),
                Text(
                  "عذراً! حدث خطأ ما",
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: Colors.red.shade700,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  "حدث خطأ أثناء تحميل البيانات. يرجى المحاولة مرة أخرى",
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: Colors.grey.shade600,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: () {
                    ref.invalidate(authProvider);
                  },
                  icon: const Icon(Icons.refresh, color: Colors.white),
                  label: const Text("إعادة المحاولة", style: TextStyle(color: Colors.white)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: theme.primaryColor,
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  maxLines: 3,
                  "تفاصيل الخطأ: $err",
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: Colors.grey.shade500,
                    fontStyle: FontStyle.italic,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  bool _checkIFSelected(int id, List<Map<String, dynamic>>? services) {
    if (services == null || services.isEmpty) return false;
    for (var service in services) {
      if (service['id'] == id) {
        return true;
      }
    }
    return false;
  }

  String _getServiceTitle(int id,List<Map<String, dynamic>>? services) {
    final service = services!.firstWhere((s) => s['id'] == id, orElse: () => {});
    return service['title'] ?? 'Unknown';
  }
  
  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _phoneController.dispose();
    _bioController.dispose();
    _descriptionController.dispose();
    _singleLessonPriceController.dispose();
    _groupLessonPriceController.dispose();
    _minGroupSizeController.dispose();
    _maxGroupSizeController.dispose();
    _pageController.dispose();
    super.dispose();
  }
}