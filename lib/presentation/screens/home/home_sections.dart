import 'package:ewan_mobile_app/presentation/screens/courses_screen.dart';
import 'package:ewan_mobile_app/presentation/screens/my_lessons_screen.dart';
import 'package:ewan_mobile_app/presentation/screens/web_view_screen.dart';
import 'package:ewan_mobile_app/presentation/state/auth_provider.dart';

import 'package:ewan_mobile_app/presentation/widgets/ballsWidget.dart';
import 'package:ewan_mobile_app/presentation/widgets/complete_profile_dialog.dart';
import 'package:ewan_mobile_app/presentation/widgets/flagWidget.dart';
import 'package:ewan_mobile_app/presentation/widgets/teacherDashboardCardWidget.dart';
import 'package:ewan_mobile_app/presentation/widgets/service_card.dart';
import 'package:ewan_mobile_app/presentation/widgets/lessonWidget.dart';
import 'package:ewan_mobile_app/presentation/widgets/subjectWidget.dart';
import 'package:ewan_mobile_app/presentation/widgets/teacher_request_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/dummy_data.dart';
import '../../widgets/banner_widget.dart';
import '../../widgets/search_bar_widget.dart';
import '../../widgets/section_title.dart';
import '../../widgets/teacher_card.dart';

class VisitorHomeSection extends ConsumerWidget {

  
  @override
  Widget build(BuildContext context,WidgetRef ref) {

    final authState = ref.watch(authProvider);

      void _showTeacherDetails(Map<String, dynamic> teacher) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => _TeacherDetailsSheet(teacher: teacher),
    );
  }

      return authState.when(
        data: (user){
            return _BaseHomeSection(
      children: [
      // ------------- search -------------------
      const SearchBarWidget(),
      // ------------- Banner -------------------
      BannerWidget(images: dummyBanners),
      // ------------- Top Teacher -------------------
      SectionTitle(title: "أفضل الأساتذة",
      onViewAll: (){
        if (user!.role_id != 2 && user!.role_id != 1) {
    CompleteProfileDialog.show(
      context,
      onComplete: () {
        Navigator.pushNamed(context, '/roles');
      },
    );
  } else {
    Navigator.pushNamed(context, "/lessons");
  }
      },),
      SizedBox(
  height: MediaQuery.of(context).size.height * 0.31,
  child: ListView.builder(
    scrollDirection: Axis.horizontal,
    itemCount: dummyTeachers.length,
    itemBuilder: (context, index) {
      final t = dummyTeachers[index];
      return Padding(
        padding: const EdgeInsets.all(2.0),
        child: TeacherCard(teacher: t,
         onTap: () => _showTeacherDetails(dummyTeachers[index]),),
      );
    },
  ),
),

      // ------------- Our Services -------------------
    SectionTitle(title: "خدماتنا"),
     
      GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: dummyServices.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.8,
      ),
      itemBuilder: (context, index) {
        final service = dummyServices[index];
        return ServiceCard(
          title: service["title"],
          description: service["description"],
          icon: service["icon"],
          onTap: () {
            // handle tap
               if (user!.role_id != 2 && user!.role_id != 1) {
    CompleteProfileDialog.show(
      context,
      onComplete: () {
        Navigator.pushNamed(context, '/roles');
      },
    );
  } else {
    Navigator.pushNamed(context, '/lessons',
              arguments: { 'service': service['title'], },
            );
  }
           
          },
        );
      },
    ),

    //----------------- courses -------------------
        SectionTitle(title: "الدورات التدريبية", onViewAll: (){
             if (user!.role_id != 2 && user!.role_id != 1) {
    CompleteProfileDialog.show(
      context,
      onComplete: () {
        Navigator.pushNamed(context, '/roles');
      },
    );
  } else {
     Navigator.pushNamed(context, '/courses');
  }
       
    },),

        SizedBox(
  height: MediaQuery.of(context).size.height * 0.55,
  child: ListView.builder(
    scrollDirection: Axis.horizontal,
    itemCount: dummyCourses.length,
    padding: const EdgeInsets.symmetric(horizontal: 12),
    itemBuilder: (context, index) {
      final course = dummyCourses[index];
      return Padding(
        padding: const EdgeInsets.all(8.0),
        child: CourseCardWidget(
          width: MediaQuery.of(context).size.width * 0.85,
  course: course!,
  onTap: () {
     showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => CourseDetailsSheet(course: course),
    );
    // Handle tap
  },
),
      );
    },
  ),
),


  
    // -------------- Subjects -----------------------
    SectionTitle(title: "المواد",),

    SizedBox(
  height: MediaQuery.of(context).size.height * 0.1,
  child: ListView.builder(
    scrollDirection: Axis.horizontal,
    itemCount: dummySubjects.length,
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
    itemBuilder: (context, index) {
      final s = dummySubjects[index];
      return SubjectWidget(subject: s,
      onTap: () {
           if (user!.role_id != 2 && user!.role_id != 1) {
    CompleteProfileDialog.show(
      context,
      onComplete: () {
        Navigator.pushNamed(context, '/roles');
      },
    );
  } else {
  Navigator.pushNamed(context, '/lessons',
              arguments: {
    
              'subject': s,
              });
  }
         
      },
      );
    },
  ),
),

    


  SectionTitle(
  title: "طلبات التدريس",
  onViewAll: () {
    // TODO: Navigate to full requests screen
       if (user!.role_id != 2 && user!.role_id != 1) {
    CompleteProfileDialog.show(
      context,
      onComplete: () {
        Navigator.pushNamed(context, '/roles');
      },
    );
  } else {
    Navigator.pushNamed(context, '/orders');
  }
     
  },
),

 SizedBox(
  width: MediaQuery.of(context).size.width * 0.9,
  height: 300,
  child: ListView.builder(
    scrollDirection: Axis.vertical,
    itemCount: 3,
    itemBuilder: (context, index) {
      final req = dummyRequests[index];
      return TeachRequestCard(
        subject: req["subject"]!,
        studentName: req["student"]!,
        date: req["date"]!,
        description: req["desc"]!, // Changed from 'desc' to 'description'
        price: req["price"]!,
        status: _parseStatus(req["status"]!), // Convert string to enum
        onTap: () {
          // Handle card tap - navigate to details page
          print('Tapped on ${req["subject"]} request');
        },
        onAccept: req["status"]!.toLowerCase() == "pending" ? () {
          // Handle accept action
          print('Accepted ${req["subject"]} request');
        } : null,
        onDecline: req["status"]!.toLowerCase() == "pending" ? () {
          // Handle decline action
          print('Declined ${req["subject"]} request');
        } : null,
      );
    },
  ),
)



    

    ]);
        },
        loading: () => const Center(child: CircularProgressIndicator()),
  error: (err, stack) => Center(child: Text("Error: $err")),

         );
  }
}

// Helper method to convert string status to enum
RequestStatus _parseStatus(String status) {
  switch (status.toLowerCase()) {
    case 'pending':
      return RequestStatus.pending;
    case 'urgent':
      return RequestStatus.urgent;
    case 'accepted':
      return RequestStatus.accepted;
    case 'completed':
      return RequestStatus.completed;
    default:
      return RequestStatus.pending;
  }
}

class StudentHomeSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {

          void _showTeacherDetails(Map<String, dynamic> teacher) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => _TeacherDetailsSheet(teacher: teacher),
    );
  }

    return _BaseHomeSection(children: [

          const SearchBarWidget(),
      // ------------- Banner -------------------
      BannerWidget(images: dummyBanners),
      // ------------- Top Teacher -------------------
      SectionTitle(title: "أفضل الأساتذة",onViewAll: (){
        Navigator.pushNamed(context, "/lessons");
      },),
      SizedBox(
  height: MediaQuery.of(context).size.height * 0.3,
  child: ListView.builder(
    scrollDirection: Axis.horizontal,
    itemCount: dummyTeachers.length,
    itemBuilder: (context, index) {
      final t = dummyTeachers[index];
      return TeacherCard(teacher: t,
       onTap: () => _showTeacherDetails(dummyTeachers[index]),);
    },
  ),
),

      // ------------- Our Services -------------------
    SectionTitle(title: "خدماتنا"),
     
      GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: dummyServices.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.8,
      ),
      itemBuilder: (context, index) {
        final service = dummyServices[index];
        return ServiceCard(
          title: service["title"],
          description: service["description"],
          icon: service["icon"],
          onTap: () {
            // handle tap
            if(service["id"] == 5){
                              Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => WebViewScreen(),
                  ),
                );
              
            }
            else {
               Navigator.pushNamed(context, '/lessons',
              arguments: {
    
              'service': service['title'],
  },
            );
            }
           
          },
        );
      },
    ),

    //----------------- courses -------------------
        SectionTitle(title: "الدورات التدريبية", onViewAll: (){
        Navigator.pushNamed(context, '/courses');
    },),

        SizedBox(
  height: MediaQuery.of(context).size.height * 0.55,
  child: ListView.builder(
    scrollDirection: Axis.horizontal,
    itemCount: dummyCourses.length,
    padding: const EdgeInsets.symmetric(horizontal: 12),
    itemBuilder: (context, index) {
      final course = dummyCourses[index];
      return Padding(
        padding: const EdgeInsets.all(8.0),
        child: CourseCardWidget(
          width: MediaQuery.of(context).size.width * 0.85,
  course: course!,
  onTap: () {
     showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => CourseDetailsSheet(course: course),
    );
    // Handle tap
  },
),
      );
    },
  ),
),


  
    // -------------- Subjects -----------------------
    SectionTitle(title: "المواد",),

    SizedBox(
  height: MediaQuery.of(context).size.height * 0.1,
  child: ListView.builder(
    scrollDirection: Axis.horizontal,
    itemCount: dummySubjects.length,
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
    itemBuilder: (context, index) {
      final s = dummySubjects[index];
      return SubjectWidget(subject: s,
      onTap: () {
         Navigator.pushNamed(context, '/lessons',
              arguments: {
    
              'subject': s,
              });
      },
      );
    },
  ),
),

    ]);
  }
}

class TeacherHomeSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return _BaseHomeSection(children: [
      const SearchBarWidget(),


       // ------------ Earning ----------------------
      SectionTitle(title: "الارباح"),
            TeacherDashboardCardWidget(
            todayEarnings: 150.0,
            monthEarnings: 3200.0,
            totalEarnings: 25000.0,
            totalLessons: 120,
            ongoingLessons: 8,
            currency: "ريال",
          ),




        // -------------- Lessons -----------------------
    SectionTitle(title: "الدروس", onViewAll: (){
        Navigator.pushNamed(context, '/my-lessons');
    },),

    SizedBox(
  height: MediaQuery.of(context).size.height * 0.29,
  child: ListView.builder(
    scrollDirection: Axis.horizontal,
    itemCount: todayLessons.length,
    padding: const EdgeInsets.symmetric(horizontal: 12),
    itemBuilder: (context, index) {
      final lesson = todayLessons[index];
      return Padding(
        padding: const EdgeInsets.all(8.0),
        child: LessonCard(
          width: MediaQuery.of(context).size.width * 0.8,
           time: lesson['time'],
                        subject: lesson['subject'],
                        level: lesson['level'],
                        subjectClass: lesson['subjectClass'],
                        lessonType: lesson['lessonType'],
                        studentCount: lesson['studentCount'],
                        progress: lesson['progress'],
                        price: lesson['price'],
                        studentName: lesson['studentName'],
        ),
      );
    },
  ),
),

      // ------------- Teach Requests -------------------



  SectionTitle(
  title: "طلبات التدريس",
  onViewAll: () {
    // TODO: Navigate to full requests screen
  },
),

    SizedBox(
  width: MediaQuery.of(context).size.width * 0.9,
  height: 300,
  child: ListView.builder(
    scrollDirection: Axis.vertical,
    itemCount: 3,
    itemBuilder: (context, index) {
      final req = dummyRequests[index];
      return TeachRequestCard(
        subject: req["subject"]!,
        studentName: req["student"]!,
        date: req["date"]!,
        description: req["desc"]!, // Changed from 'desc' to 'description'
        price: req["price"]!,
        status: _parseStatus(req["status"]!), // Convert string to enum
        onTap: () {
          // Handle card tap - navigate to details page
          print('Tapped on ${req["subject"]} request');
        },
        onAccept: req["status"]!.toLowerCase() == "pending" ? () {
          // Handle accept action
          print('Accepted ${req["subject"]} request');
        } : null,
        onDecline: req["status"]!.toLowerCase() == "pending" ? () {
          // Handle decline action
          print('Declined ${req["subject"]} request');
        } : null,
      );
    },
  ),
),
  ]);
  }
}

class _BaseHomeSection extends StatelessWidget {
  final List<Widget> children;
  const _BaseHomeSection({required this.children});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Stack(
        children: [
            // background balls
            BallsWidget(
              size: 100,
              alignment: const Alignment(1.5, 0.2),
              opacity: 0.1,
              color: Theme.of(context).primaryColor,
            ),
            BallsWidget(
              size: 100,
              alignment: const Alignment(-1.2, 0.9),
              opacity: 0.1,
              color: Theme.of(context).primaryColor,
            ),
            BallsWidget(
              size: 50,
              alignment: const Alignment(-1.1, -0.9),
              opacity: 0.1,
              color: Theme.of(context).primaryColor,
            ),

          SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: children,
            ),
          ),
        ],
      ),
    );
  }
}





///---------------------------------------------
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