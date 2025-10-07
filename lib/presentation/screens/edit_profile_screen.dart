import 'dart:io';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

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

  String? _selectedCode;
  String? _selectedNationality;
  String? _selectedGender;
  int? _selectedRole;

  bool _teachSingleLesson = false;
  bool _teachGroupLesson = false;

  File? _pickedImage;
  final ImagePicker _picker = ImagePicker();
  List<File> _certificates = [];

  Future<void> _pickImage(ImageSource source) async {
    final pickedFile = await _picker.pickImage(source: source);
    if (pickedFile != null) {
      setState(() {
        _pickedImage = File(pickedFile.path);
      });
    }
  }

  Future<void> _pickCertificate() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _certificates.add(File(pickedFile.path));
      });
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

  if( authState!.profile != null && authState!.profile!.profile_photo != null){
       return CircleAvatar(
        radius: 80,
        backgroundImage: AssetImage(authState!.profile!.profile_photo),
      );
  }
    
    return const CircleAvatar(
      radius: 80,
      child: Icon(Icons.person, size: 40),
    );
  }

  @override
  void initState() {
      final authState = ref.read(authProvider).value;
      _firstNameController.text = authState!.first_name;
      _lastNameController.text = authState!.last_name;
      _phoneController.text = authState!.phone_number;
      _bioController.text = authState!.profile != null ? authState!.profile!.user_bio : "";
      _descriptionController.text =  authState!.profile != null ? authState!.profile!.user_description : "";

      // _selectedCode = authState!.phone_number.split("-")[0];
      _selectedNationality = authState!.nationality;
    // TODO: implement initState

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    final theme = Theme.of(context);

    return authState.when(
      data: (user) {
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
                // Background balls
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

                           user!.role_id != 2 ? Container() : TextFieldWidget(
                              label: "Bio",
                              controller: _bioController,
                              maxLines: 3,
                            ),
                            const SizedBox(height: 16),

                            user!.role_id != 2 ? Container() : TextFieldWidget(
                              label: "Description",
                              controller: _descriptionController,
                              maxLines: 3,
                            ),
                            const SizedBox(height: 16),

                            // Lesson Type Section for Teachers
                            if (user!.role_id == 2) ...[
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

                                    // Group Lesson Price Field
                                    AnimatedCrossFade(
                                      duration: const Duration(milliseconds: 300),
                                      crossFadeState: _teachGroupLesson
                                          ? CrossFadeState.showSecond
                                          : CrossFadeState.showFirst,
                                      firstChild: const SizedBox.shrink(),
                                      secondChild: Padding(
                                        padding: const EdgeInsets.only(top: 12),
                                        child: TextFormField(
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
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 16),
                            ],

                            const SizedBox(height: 30),

                            LoginRigisterButton(
                              text: user!.role_id != 2 ? "حفظ" : "التالي →",
                              onPressed: () {
                                if (_formKey.currentState!.validate()) {
                                user!.role_id != 2 ? 
                                 ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          "تم الحفظ بنجاح   ",
                                          textAlign: TextAlign.center,
                                        ),
                                        backgroundColor: Colors.green,
                                        duration: const Duration(seconds: 3),
                                      ),
                                    )
                                                    
                                 :   _pageController.nextPage(
                                    duration: const Duration(milliseconds: 500),
                                    curve: Curves.easeInOut,
                                  );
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
      Text(
        "ارفع شهاداتك",
        style: theme.textTheme.headlineSmall!.copyWith(
          color: theme.primaryColor,
          fontWeight: FontWeight.bold,
        ),
      ),
      const SizedBox(height: 16),

      // Certificates grid
      AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: _certificates.isEmpty
            ? Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: theme.primaryColor.withOpacity(0.5),
                    style: BorderStyle.solid,
                    width: 2,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Icon(Icons.file_present,
                        size: 40, color: theme.primaryColor),
                    const SizedBox(height: 10),
                    Text(
                      "لم تقم برفع أي شهادة بعد",
                      style: theme.textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton.icon(
                      onPressed: _pickCertificate,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: theme.primaryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      icon: const Icon(Icons.upload_file, color: Colors.white),
                      label: const Text(
                        "رفع شهادة",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              )
            : Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  ..._certificates.map(
                    (file) => Stack(
                      children: [
                        Card(
                          elevation: 3,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.file(
                              file,
                              width: 100,
                              height: 100,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Positioned(
                          top: -8,
                          right: -8,
                          child: IconButton(
                            icon: const Icon(Icons.cancel, color: Colors.red),
                            onPressed: () {
                              setState(() {
                                _certificates.remove(file);
                              });
                            },
                          ),
                        )
                      ],
                    ),
                  ),
                  // Add more button
                  InkWell(
                    onTap: _pickCertificate,
                    borderRadius: BorderRadius.circular(12),
                    child: DottedBorder(
                      
                      borderType: BorderType.RRect,
                      radius: const Radius.circular(12),
                      dashPattern: const [6, 3],
                      color: theme.primaryColor,
                      strokeWidth: 2,
                      child: Container(
                        width: 100,
                        height: 100,
                        alignment: Alignment.center,
                        child: Icon(Icons.add,
                            size: 32, color: theme.primaryColor),
                      ),
                    ),
                  ),
                ],
              ),
      ),

      const SizedBox(height: 40),

      // Navigation buttons
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          ElevatedButton.icon(
            onPressed: () {
              _pageController.previousPage(
                duration: const Duration(milliseconds: 500),
                curve: Curves.easeInOut,
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.grey.shade400,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            label: const Text("رجوع", style: TextStyle(color: Colors.white)),
          ),
          ElevatedButton.icon(
            onPressed: () {
              if (_certificates.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    backgroundColor: Colors.red,
                    content: Text("يجب رفع شهادة التخرج على الأقل"),
                  ),
                );
                return;
              }
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  backgroundColor: Colors.greenAccent,
                  content: Text("تم حفظ الملف الشخصي",
                      style: TextStyle(color: Colors.black)),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: theme.primaryColor,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            icon: const Icon(Icons.check, color: Colors.white),
            label: const Text("حفظ", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    ],
  ),
)

                  ],
                ),
              ],
            ),
          ),
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, stack) => Center(child: Text("Error: $err")),
    );
  }
}