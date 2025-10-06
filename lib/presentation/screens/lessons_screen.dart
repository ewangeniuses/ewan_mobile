import 'package:ewan_mobile_app/presentation/widgets/ballsWidget.dart';
import 'package:flutter/material.dart';

// Dummy data for teachers
final List<Map<String, dynamic>> dummyTeachers = [
  {
    "id": 1,
    "name": "أحمد محمد علي",
    "profile_image": "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150&h=150&fit=crop&crop=face",
    "price_hour": 45.0,
    "rating": 4.8,
    "nationality": "saudi",
    "bio": "مدرس رياضيات خبرة 8 سنوات، متخصص في المرحلة الثانوية والجامعية",
    "subject_category": "رياضيات",
    "education_level": "الثانوية",
    "classes": ["الصف الأول الثانوي", "الصف الثاني الثانوي", "الصف الثالث الثانوي"],
    "total_students": 120,
    "years_experience": 8,
    "verified": true,
    "service": "دروس خصوصية",
    "available_times": {
      "الأحد": ["5:00 PM", "7:00 PM", "9:00 PM"],
      "الثلاثاء": ["4:00 PM", "6:00 PM", "8:00 PM"],
      "الخميس": ["5:00 PM", "7:00 PM"],
      "السبت": ["10:00 AM", "12:00 PM", "2:00 PM"]
    }
  },
  {
    "id": 2,
    "name": "فاطمة أحمد السالم",
    "profile_image": "https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=150&h=150&fit=crop&crop=face",
    "price_hour": 38.0,
    "rating": 4.6,
    "nationality": "kuwait",
    "bio": "معلمة لغة إنجليزية، حاصلة على شهادة TESOL، متخصصة في تحسين مهارات المحادثة",
    "subject_category": "إنجليزي",
    "education_level": "المتوسطة",
    "classes": ["الصف الأول المتوسط", "الصف الثاني المتوسط", "الصف الثالث المتوسط"],
    "total_students": 89,
    "years_experience": 5,
    "verified": true,
    "service": "تعلم لغات",
    "available_times": {
      "الاثنين": ["3:00 PM", "5:00 PM", "7:00 PM"],
      "الأربعاء": ["4:00 PM", "6:00 PM"],
      "الجمعة": ["8:00 AM", "10:00 AM", "12:00 PM"],
      "السبت": ["9:00 AM", "11:00 AM"]
    }
  },
  {
    "id": 3,
    "name": "محمد عبدالله الراشد",
    "profile_image": "https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=150&h=150&fit=crop&crop=face",
    "price_hour": 52.0,
    "rating": 4.9,
    "nationality": "uae",
    "bio": "دكتور في الفيزياء، خبرة 12 سنة في التدريس الجامعي والثانوي",
    "subject_category": "فيزياء",
    "education_level": "الثانوية",
    "classes": ["الصف الثاني الثانوي", "الصف الثالث الثانوي"],
    "total_students": 156,
    "years_experience": 12,
    "verified": true,
    "service": "تطوير قدرات",
    "available_times": {
      "الأحد": ["6:00 PM", "8:00 PM"],
      "الثلاثاء": ["7:00 PM", "9:00 PM"],
      "الخميس": ["5:00 PM", "7:00 PM", "9:00 PM"],
      "الجمعة": ["2:00 PM", "4:00 PM"]
    }
  },
  {
    "id": 4,
    "name": "سارة حسن المطيري",
    "profile_image": "https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=150&h=150&fit=crop&crop=face",
    "price_hour": 35.0,
    "rating": 4.4,
    "nationality": "saudi",
    "bio": "معلمة كيمياء، متخصصة في تبسيط المفاهيم الصعبة للطلاب",
    "subject_category": "كيمياء",
    "education_level": "المتوسطة",
    "classes": ["الصف الثالث المتوسط"],
    "total_students": 67,
    "years_experience": 6,
    "verified": false,
    "service": "دروس خصوصية",
    "available_times": {
      "الاثنين": ["4:00 PM", "6:00 PM"],
      "الأربعاء": ["5:00 PM", "7:00 PM"],
      "السبت": ["10:00 AM", "12:00 PM", "2:00 PM"]
    }
  },
  {
    "id": 5,
    "name": "عمر يوسف الزهراني",
    "profile_image": "https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=150&h=150&fit=crop&crop=face",
    "price_hour": 42.0,
    "rating": 4.7,
    "nationality": "saudi",
    "bio": "مدرس لغة عربية وأدب، خبرة واسعة في تحليل النصوص والشعر",
    "subject_category": "عربي",
    "education_level": "الثانوية",
    "classes": ["الصف الأول الثانوي", "الصف الثاني الثانوي", "الصف الثالث الثانوي"],
    "total_students": 94,
    "years_experience": 9,
    "verified": true,
    "service": "تعلم لغات",
    "available_times": {
      "الأحد": ["3:00 PM", "5:00 PM"],
      "الثلاثاء": ["4:00 PM", "6:00 PM", "8:00 PM"],
      "الخميس": ["5:00 PM", "7:00 PM"],
      "الجمعة": ["9:00 AM", "11:00 AM"]
    }
  },
  {
    "id": 6,
    "name": "نورا علي القحطاني",
    "profile_image": "https://images.unsplash.com/photo-1487412720507-e7ab37603c6f?w=150&h=150&fit=crop&crop=face",
    "price_hour": 29.0,
    "rating": 4.2,
    "nationality": "saudi",
    "bio": "معلمة رياضيات للمرحلة الابتدائية، متخصصة في بناء الأسس القوية",
    "subject_category": "رياضيات",
    "education_level": "الابتدائية",
    "classes": ["الصف الرابع", "الصف الخامس", "الصف السادس"],
    "total_students": 73,
    "years_experience": 4,
    "verified": true,
    "service": "دروس خصوصية",
    "available_times": {
      "الاثنين": ["4:00 PM", "6:00 PM"],
      "الأربعاء": ["3:00 PM", "5:00 PM", "7:00 PM"],
      "السبت": ["9:00 AM", "11:00 AM"]
    }
  },
  {
    "id": 7,
    "name": "خالد أحمد البلوي",
    "profile_image": "https://images.unsplash.com/photo-1560250097-0b93528c311a?w=150&h=150&fit=crop&crop=face",
    "price_hour": 65.0,
    "rating": 4.9,
    "nationality": "saudi",
    "bio": "مدرب تطوير مهارات القيادة والإدارة، خبرة 15 سنة في مجال التدريب المؤسسي",
    "subject_category": "إدارة",
    "education_level": "التدريب المهني",
    "classes": ["مستوى مبتدئ", "مستوى متقدم"],
    "total_students": 200,
    "years_experience": 15,
    "verified": true,
    "service": "دورات تدريبية",
    "available_times": {
      "الاثنين": ["10:00 AM", "2:00 PM"],
      "الثلاثاء": ["9:00 AM", "1:00 PM"],
      "الأربعاء": ["11:00 AM", "3:00 PM"],
      "الخميس": ["10:00 AM", "2:00 PM"]
    }
  },
];

class LessonsScreen extends StatefulWidget {
  final String? initialService;
  final String? initialSubject;
  const LessonsScreen({super.key,
  this.initialService,
  this.initialSubject
  });

  @override
  State<LessonsScreen> createState() => _LessonsScreenState();
}

class _LessonsScreenState extends State<LessonsScreen> {
  String? selectedSubjectCategory;
  String? selectedEducationLevel;
  String? selectedClass;
  String? selectedService;
  double? maxPrice;
  double? minRating;
  String searchQuery = "";

  final List<String> subjectCategories = ["رياضيات", "فيزياء", "كيمياء", "عربي", "إنجليزي", "إدارة"];
  final List<String> educationLevels = ["الابتدائية", "المتوسطة", "الثانوية", "التدريب المهني"];
  final List<String> classes = [
    "الصف الرابع", "الصف الخامس", "الصف السادس",
    "الصف الأول المتوسط", "الصف الثاني المتوسط", "الصف الثالث المتوسط",
    "الصف الأول الثانوي", "الصف الثاني الثانوي", "الصف الثالث الثانوي",
    "مستوى مبتدئ", "مستوى متقدم"
  ];
  final List<String> services = ["دروس خصوصية", "قدرات و تحصيل", "دورات تدريبية", "تعلم لغات"];
  
  late Map<String, dynamic> args;
  late String? routed_service;
  late String? routed_subject;
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Safe to access ModalRoute here
     final routeArgs = ModalRoute.of(context)?.settings.arguments;

    if (routeArgs != null && routeArgs is Map<String, dynamic>) {
      args = routeArgs;
     
            
            routed_service = args['service']?.toString();
          print("service ----> $routed_service");
          if (routed_service != null) {
            selectedService = routed_service;
          }
          routed_subject = args['subject']?.toString();
          print("service ----> $routed_subject");
          if (routed_subject != null) {
            selectedSubjectCategory = routed_subject;
          }


    } else {
      // No arguments passed
      args = {};
      routed_service = null;
      routed_subject = null;
      print("No service argument passed");
    }
   
   
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Apply filters
    final filteredTeachers = dummyTeachers.where((teacher) {
      if (selectedSubjectCategory != null && 
          teacher["subject_category"] != selectedSubjectCategory) {
        return false;
      }
      if (selectedEducationLevel != null && 
          teacher["education_level"] != selectedEducationLevel) {
        return false;
      }
      if (selectedClass != null && 
          !List<String>.from(teacher["classes"]).contains(selectedClass)) {
        return false;
      }
      if (selectedService != null && teacher["service"] != selectedService) {
        return false;
      }
      if (maxPrice != null && teacher["price_hour"] > maxPrice!) {
        return false;
      }
      if (minRating != null && teacher["rating"] < minRating!) {
        return false;
      }

      // Search filter
      if (searchQuery.isNotEmpty) {
        final q = searchQuery.toLowerCase();
        final name = teacher["name"].toString().toLowerCase();
        final bio = teacher["bio"].toString().toLowerCase();
        final subject = teacher["subject_category"].toString().toLowerCase();
        final service = teacher["service"].toString().toLowerCase();
        final nationality = teacher["nationality"].toString().toLowerCase();

        if (!(name.contains(q) || bio.contains(q) || 
              subject.contains(q) || service.contains(q) || nationality.contains(q))) {
          return false;
        }
      }

      return true;
    }).toList();

    return Scaffold(
      
      appBar: AppBar(
        backgroundColor: theme.primaryColor,
        
        elevation: 0,
        shadowColor: Colors.black.withOpacity(0.1),
        surfaceTintColor: Colors.transparent,
        foregroundColor: Colors.white,
        title: Column(
          children: [
            const Text(
              "المعلمون",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              "${filteredTeachers.length} معلم متاح",
              style: TextStyle(
                fontSize: 12,
                color: Colors.white70,
                fontWeight: FontWeight.normal,
              ),
            ),
          ],
        ),
        
        actions: [
          Container(
            margin: const EdgeInsets.only(left: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: IconButton(
              icon: Icon(
                Icons.tune_rounded,
                color: theme.primaryColor,
              ),
              onPressed: () => _openFilterSheet(context),
            ),
          ),
        ],
      ),
      body: Stack(
        children: [

             BallsWidget(
              size: 40,
              color: Color(0xFF5170ff),
              alignment: Alignment(1.1, -0.8),
              opacity: 0.9,
            ),
           BallsWidget(
              size: 100,
              color: theme.primaryColorLight,
              alignment: Alignment(-1.4, -0.8),
              opacity: 0.9,
            ),

            BallsWidget(
              size: 100,
              color: Color(0xFF5170ff),
              alignment: Alignment(-1.3, 1),
              opacity: 0.9,
            ),


          Column(
            children: [
              // Search Bar
              Container(
               
                padding: const EdgeInsets.fromLTRB(16,10, 16, 16),
                child: _SearchBarWidget(
                  onChanged: (value) {
                    setState(() {
                      searchQuery = value;
                    });
                  },
                ),
              ),
              
              // Active Filters
              if (_hasActiveFilters()) _buildActiveFilters(),
              
              // Teachers List
              Expanded(
                child: filteredTeachers.isEmpty
                    ? _buildEmptyState()
                    : ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: filteredTeachers.length,
                        itemBuilder: (context, index) {
                          return _TeacherCard(
                            teacher: filteredTeachers[index],
                            onTap: () => _showTeacherDetails(filteredTeachers[index]),
                          );
                        },
                      ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  bool _hasActiveFilters() {
    return selectedSubjectCategory != null ||
           selectedEducationLevel != null ||
           selectedClass != null ||
           selectedService != null ||
           maxPrice != null ||
           minRating != null;
  }

  Widget _buildActiveFilters() {
    final filters = <Widget>[];
    
    if (selectedSubjectCategory != null) {
      filters.add(_FilterChip(
        label: selectedSubjectCategory!,
        onDeleted: () => setState(() => selectedSubjectCategory = null),
      ));
    }
    
    if (selectedEducationLevel != null) {
      filters.add(_FilterChip(
        label: selectedEducationLevel!,
        onDeleted: () => setState(() => selectedEducationLevel = null),
      ));
    }
    
    if (selectedClass != null) {
      filters.add(_FilterChip(
        label: selectedClass!,
        onDeleted: () => setState(() => selectedClass = null),
      ));
    }
    
    if (selectedService != null) {
      filters.add(_FilterChip(
        label: selectedService!,
        onDeleted: () => setState(() => selectedService = null),
      ));
    }
    
    if (maxPrice != null) {
      filters.add(_FilterChip(
        label: "≤ ${maxPrice!.toInt()} ريال",
        onDeleted: () => setState(() => maxPrice = null),
      ));
    }
    
    if (minRating != null) {
      filters.add(_FilterChip(
        label: "≥ ${minRating!.toStringAsFixed(1)} ⭐",
        onDeleted: () => setState(() => minRating = null),
      ));
    }

    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                "الفلاتر النشطة:",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey.shade700,
                ),
              ),
              const Spacer(),
              TextButton(
                onPressed: _clearAllFilters,
                child: Text(
                  "مسح الكل",
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.red.shade600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: filters,
          ),
        ],
      ),
    );
  }

  void _clearAllFilters() {
    setState(() {
      selectedSubjectCategory = null;
      selectedEducationLevel = null;
      selectedClass = null;
      selectedService = null;
      maxPrice = null;
      minRating = null;
    });
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.person_search_rounded,
              size: 60,
              color: Colors.grey.shade400,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            "لم يتم العثور على معلمين",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "جرب تعديل معايير البحث",
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey.shade500,
            ),
          ),
        ],
      ),
    );
  }

  void _showTeacherDetails(Map<String, dynamic> teacher) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => _TeacherDetailsSheet(teacher: teacher),
    );
  }

  void _openFilterSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => _FilterSheet(
        selectedSubjectCategory: selectedSubjectCategory,
        selectedEducationLevel: selectedEducationLevel,
        selectedClass: selectedClass,
        selectedService: selectedService,
        maxPrice: maxPrice,
        minRating: minRating,
        subjectCategories: subjectCategories,
        educationLevels: educationLevels,
        classes: classes,
        services: services,
        onFiltersChanged: (filters) {
          setState(() {
            selectedSubjectCategory = filters['subject'];
            selectedEducationLevel = filters['level'];
            selectedClass = filters['class'];
            selectedService = filters['service'];
            maxPrice = filters['price'];
            minRating = filters['rating'];
          });
        },
      ),
    );
  }
}

// Search Bar Widget
class _SearchBarWidget extends StatelessWidget {
  final Function(String) onChanged;

  const _SearchBarWidget({required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: TextField(
        onChanged: onChanged,
        textAlign: TextAlign.right,
        decoration: InputDecoration(
          hintText: "ابحث عن معلم...",
          hintStyle: TextStyle(color: Colors.grey.shade500),
          prefixIcon: Icon(Icons.search_rounded, color: Colors.grey.shade400),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
      ),
    );
  }
}

// Filter Chip Widget
class _FilterChip extends StatelessWidget {
  final String label;
  final VoidCallback onDeleted;

  const _FilterChip({required this.label, required this.onDeleted});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.blue.shade200),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          GestureDetector(
            onTap: onDeleted,
            child: Icon(
              Icons.close_rounded,
              size: 16,
              color: Colors.blue.shade700,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: Colors.blue.shade700,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

// Teacher Card Widget
class _TeacherCard extends StatelessWidget {
  final Map<String, dynamic> teacher;
  final VoidCallback onTap;

  const _TeacherCard({required this.teacher, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Profile Image
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      image: DecorationImage(
                        image: NetworkImage(teacher["profile_image"]),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  
                  // Teacher Info
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                teacher["name"],
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF1E293B),
                                ),
                              ),
                            ),
                            if (teacher["verified"])
                              Container(
                                padding: const EdgeInsets.all(2),
                                decoration: BoxDecoration(
                                  color: Colors.blue.shade50,
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.verified_rounded,
                                  size: 16,
                                  color: Colors.blue.shade600,
                                ),
                              ),
                          ],
                        ),
                        
                        const SizedBox(height: 4),
                        
                        Row(
                          children: [
                            flagWidget(teacher["nationality"], width: 20, height: 14),
                            const SizedBox(width: 6),
                            Text(
                              teacher["subject_category"],
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.grey.shade600,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              width: 4,
                              height: 4,
                              decoration: BoxDecoration(
                                color: Colors.grey.shade400,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              teacher["service"],
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.grey.shade600,
                              ),
                            ),
                          ],
                        ),
                        
                        const SizedBox(height: 8),
                        
                        Row(
                          children: [
                            Icon(
                              Icons.star_rounded,
                              size: 16,
                              color: Colors.amber.shade600,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              teacher["rating"].toString(),
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: Colors.grey.shade700,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Icon(
                              Icons.schedule_rounded,
                              size: 16,
                              color: Colors.grey.shade500,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              "${Map<String, List<String>>.from(teacher["available_times"]).length} أيام متاحة",
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.grey.shade600,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  
                  // Price
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        "${teacher["price_hour"].toInt()} ريال",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.green.shade600,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        "للساعة",
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              
              const SizedBox(height: 12),
              
              // Bio
              Text(
                teacher["bio"],
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade600,
                  height: 1.4,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.right,
              ),
              
              const SizedBox(height: 16),
              
              // Action Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: onTap,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).primaryColor,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    "عرض الأوقات المتاحة",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Filter Sheet Widget
class _FilterSheet extends StatefulWidget {
  final String? selectedSubjectCategory;
  final String? selectedEducationLevel;
  final String? selectedClass;
  final String? selectedService;
  final double? maxPrice;
  final double? minRating;
  final List<String> subjectCategories;
  final List<String> educationLevels;
  final List<String> classes;
  final List<String> services;
  final Function(Map<String, dynamic>) onFiltersChanged;

  const _FilterSheet({
    required this.selectedSubjectCategory,
    required this.selectedEducationLevel,
    required this.selectedClass,
    required this.selectedService,
    required this.maxPrice,
    required this.minRating,
    required this.subjectCategories,
    required this.educationLevels,
    required this.classes,
    required this.services,
    required this.onFiltersChanged,
  });

  @override
  State<_FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends State<_FilterSheet> {
  String? selectedSubjectCategory;
  String? selectedEducationLevel;
  String? selectedClass;
  String? selectedService;
  double? maxPrice;
  double? minRating;

  @override
  void initState() {
    super.initState();
    selectedSubjectCategory = widget.selectedSubjectCategory;
    selectedEducationLevel = widget.selectedEducationLevel;
    selectedClass = widget.selectedClass;
    selectedService = widget.selectedService;
    maxPrice = widget.maxPrice;
    minRating = widget.minRating;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.85,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        children: [
          // Handle
          Container(
            height: 4,
            width: 40,
            margin: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          
          // Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                const Text(
                  "تصفية المعلمين",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                TextButton(
                  onPressed: _resetFilters,
                  child: Text(
                    "إعادة تعيين",
                    style: TextStyle(
                      color: Colors.red.shade600,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          const Divider(),
          
          // Filters
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                _buildDropdownFilter(
                  "التخصص",
                  selectedSubjectCategory,
                  widget.subjectCategories,
                  (val) => setState(() => selectedSubjectCategory = val),
                ),
                
                const SizedBox(height: 20),
                
                _buildDropdownFilter(
                  "نوع الخدمة",
                  selectedService,
                  widget.services,
                  (val) => setState(() => selectedService = val),
                ),
                
                const SizedBox(height: 20),
                
                _buildDropdownFilter(
                  "المرحلة التعليمية",
                  selectedEducationLevel,
                  widget.educationLevels,
                  (val) => setState(() => selectedEducationLevel = val),
                ),
                
                const SizedBox(height: 20),
                
                _buildDropdownFilter(
                  "الصف",
                  selectedClass,
                  widget.classes,
                  (val) => setState(() => selectedClass = val),
                ),
                
                const SizedBox(height: 30),
                
                _buildSliderFilter(
                  "الحد الأقصى للسعر",
                  maxPrice ?? 100,
                  20,
                  200,
                  "≤ ${(maxPrice ?? 100).toInt()} ريال/ساعة",
                  (val) => setState(() => maxPrice = val),
                ),
                
                const SizedBox(height: 30),
                
                _buildSliderFilter(
                  "الحد الأدنى للتقييم",
                  minRating ?? 0,
                  0,
                  5,
                  "≥ ${(minRating ?? 0).toStringAsFixed(1)} ⭐",
                  (val) => setState(() => minRating = val),
                ),
              ],
            ),
          ),
          
          // Apply Button
          Padding(
            padding: const EdgeInsets.all(20),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _applyFilters,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).primaryColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  "تطبيق الفلاتر",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdownFilter(
    String title,
    String? value,
    List<String> items,
    Function(String?) onChanged,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(12),
          ),
          child: DropdownButtonFormField<String>(
            value: value,
            hint: Text("اختر $title"),
            decoration: const InputDecoration(
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            ),
            items: items.map((item) => DropdownMenuItem(
              value: item,
              child: Text(item),
            )).toList(),
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }

  Widget _buildSliderFilter(
    String title,
    double value,
    double min,
    double max,
    String label,
    Function(double) onChanged,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey.shade600,
          ),
        ),
        Slider(
          value: value,
          min: min,
          max: max,
          divisions: (max - min).toInt(),
          activeColor: Theme.of(context).primaryColor,
          onChanged: onChanged,
        ),
      ],
    );
  }

  void _resetFilters() {
    setState(() {
      selectedSubjectCategory = null;
      selectedEducationLevel = null;
      selectedClass = null;
      selectedService = null;
      maxPrice = null;
      minRating = null;
    });
  }

  void _applyFilters() {
    widget.onFiltersChanged({
      'subject': selectedSubjectCategory,
      'level': selectedEducationLevel,
      'class': selectedClass,
      'service': selectedService,
      'price': maxPrice,
      'rating': minRating,
    });
    Navigator.pop(context);
  }
}

// Teacher Details Sheet Widget
class _TeacherDetailsSheet extends StatelessWidget {
  final Map<String, dynamic> teacher;

  const _TeacherDetailsSheet({required this.teacher});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.9,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        children: [
          // Handle
          Container(
            height: 4,
            width: 40,
            margin: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Profile Section
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(25),
                      image: DecorationImage(
                        image: NetworkImage(teacher["profile_image"]),
                        fit: BoxFit.cover,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 20,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        teacher["name"],
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1E293B),
                        ),
                      ),
                      if (teacher["verified"]) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: Colors.blue.shade50,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.verified_rounded,
                            size: 20,
                            color: Colors.blue.shade600,
                          ),
                        ),
                      ],
                    ],
                  ),

                  const SizedBox(height: 8),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      flagWidget(teacher["nationality"], width: 24, height: 18),
                      const SizedBox(width: 8),
                      Text(
                        teacher["service"],
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey.shade600,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // Stats Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _StatCard(
                        icon: Icons.star_rounded,
                        iconColor: Colors.amber.shade600,
                        value: teacher["rating"].toString(),
                        label: "التقييم",
                      ),
                      _StatCard(
                        icon: Icons.people_rounded,
                        iconColor: Colors.blue.shade600,
                        value: teacher["total_students"].toString(),
                        label: "طالب",
                      ),
                      _StatCard(
                        icon: Icons.work_rounded,
                        iconColor: Colors.green.shade600,
                        value: "${teacher["years_experience"]}",
                        label: "سنوات خبرة",
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // Price Card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.green.shade400,
                          Colors.green.shade600,
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: [
                        const Text(
                          "سعر الساعة",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "${teacher["price_hour"].toInt()} ريال",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Available Times Section
                  _AvailableTimesWidget(
                    availableTimes: Map<String, List<String>>.from(teacher["available_times"]),
                    teacherName: teacher["name"],
                    pricePerHour: teacher["price_hour"],
                  ),

                  const SizedBox(height: 24),

                  // Bio Section
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade50,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.grey.shade200),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "نبذة عن المعلم",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1E293B),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          teacher["bio"],
                          style: TextStyle(
                            fontSize: 15,
                            color: Colors.grey.shade700,
                            height: 1.5,
                          ),
                          textAlign: TextAlign.right,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Education Details
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.blue.shade200),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "تفاصيل التدريس",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1E293B),
                          ),
                        ),
                        const SizedBox(height: 16),
                        
                        _DetailRow(
                          icon: Icons.category_rounded,
                          label: "التخصص",
                          value: teacher["subject_category"],
                        ),
                        
                        const SizedBox(height: 12),
                        
                        _DetailRow(
                          icon: Icons.school_rounded,
                          label: "المرحلة التعليمية",
                          value: teacher["education_level"],
                        ),
                        
                        const SizedBox(height: 12),
                        
                        _DetailRow(
                          icon: Icons.class_rounded,
                          label: "الصفوف المتاحة",
                          value: List<String>.from(teacher["classes"]).join(" • "),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Action Buttons
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            // Handle messaging
                            Navigator.pop(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text("تم إرسال رسالة إلى ${teacher["name"]}"),
                              ),
                            );
                          },
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Theme.of(context).primaryColor,
                            side: BorderSide(color: Theme.of(context).primaryColor),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text(
                            "إرسال رسالة",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Available Times Widget
class _AvailableTimesWidget extends StatelessWidget {
  final Map<String, List<String>> availableTimes;
  final String teacherName;
  final double pricePerHour;

  const _AvailableTimesWidget({
    required this.availableTimes,
    required this.teacherName,
    required this.pricePerHour,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.orange.shade50,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.orange.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.schedule_rounded,
                color: Colors.orange.shade600,
                size: 24,
              ),
              const SizedBox(width: 12),
              const Text(
                "الأوقات المتاحة للحجز",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1E293B),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          
          ...availableTimes.entries.map((entry) {
            final day = entry.key;
            final times = entry.value;
            
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    day,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.orange.shade700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: times.map((time) => _TimeSlotChip(
                      time: time,
                      day: day,
                      teacherName: teacherName,
                      pricePerHour: pricePerHour,
                    )).toList(),
                  ),
                ],
              ),
            );
          }).toList(),
        ],
      ),
    );
  }
}

// Time Slot Chip Widget
class _TimeSlotChip extends StatelessWidget {
  final String time;
  final String day;
  final String teacherName;
  final double pricePerHour;

  const _TimeSlotChip({
    required this.time,
    required this.day,
    required this.teacherName,
    required this.pricePerHour,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        _showBookingConfirmation(context);
      },
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.green.shade50,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.green.shade300),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.access_time_rounded,
              size: 16,
              color: Colors.green.shade700,
            ),
            const SizedBox(width: 6),
            Text(
              time,
              style: TextStyle(
                fontSize: 14,
                color: Colors.green.shade700,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showBookingConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text(
            "تأكيد الحجز",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Color(0xFF1E293B),
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Text(
                      "المعلم: $teacherName",
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "اليوم: $day",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade700,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "الوقت: $time",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade700,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "السعر: ${pricePerHour.toInt()} ريال/ساعة",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.green.shade600,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                "إلغاء",
                style: TextStyle(color: Colors.grey.shade600),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.of(context).pop(); // Close teacher details sheet
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      "تم حجز الدرس مع $teacherName يوم $day في $time",
                      textAlign: TextAlign.center,
                    ),
                    backgroundColor: Colors.green,
                    duration: const Duration(seconds: 3),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).primaryColor,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text("تأكيد الحجز"),
            ),
          ],
        );
      },
    );
  }
}

// Stat Card Widget
class _StatCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String value;
  final String label;

  const _StatCard({
    required this.icon,
    required this.iconColor,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(
            icon,
            color: iconColor,
            size: 24,
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1E293B),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }
}

// Detail Row Widget
class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          size: 20,
          color: Colors.blue.shade600,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey.shade600,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1E293B),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// Flag Widget (placeholder implementation)
Widget flagWidget(String nationality, {double width = 28, double height = 20}) {
  final flags = {
    'saudi': '🇸🇦',
    'kuwait': '🇰🇼',
    'uae': '🇦🇪',
    'egypt': '🇪🇬',
    'jordan': '🇯🇴',
    'lebanon': '🇱🇧',
    'syria': '🇸🇾',
    'iraq': '🇮🇶',
    'palestine': '🇵🇸',
    'morocco': '🇲🇦',
    'tunisia': '🇹🇳',
    'algeria': '🇩🇿',
  };

  return Container(
    width: width,
    height: height,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(3),
      border: Border.all(color: Colors.grey.shade300, width: 0.5),
    ),
    child: Center(
      child: Text(
        flags[nationality] ?? '🏳️',
        style: TextStyle(fontSize: width * 0.6),
      ),
    ),
  );
}