import 'package:ewan_mobile_app/presentation/screens/courses_screen.dart';
import 'package:ewan_mobile_app/presentation/screens/my_lessons_screen.dart';
import 'package:ewan_mobile_app/presentation/screens/teacher_detail_screen.dart';
import 'package:ewan_mobile_app/presentation/screens/web_view_screen.dart';
import 'package:ewan_mobile_app/presentation/state/auth_provider.dart';
import 'package:ewan_mobile_app/presentation/state/subjects_provider.dart';
import 'package:ewan_mobile_app/presentation/state/teachers_provider.dart';

import 'package:ewan_mobile_app/presentation/widgets/ballsWidget.dart';
import 'package:ewan_mobile_app/presentation/widgets/complete_profile_dialog.dart';
import 'package:ewan_mobile_app/presentation/widgets/flagWidget.dart';
import 'package:ewan_mobile_app/presentation/widgets/shimmer_skeleton_list_widget.dart';
import 'package:ewan_mobile_app/presentation/widgets/subject_shimmer_widget.dart';
import 'package:ewan_mobile_app/presentation/widgets/teacherDashboardCardWidget.dart';
import 'package:ewan_mobile_app/presentation/widgets/service_card.dart';
import 'package:ewan_mobile_app/presentation/widgets/lessonWidget.dart';
import 'package:ewan_mobile_app/presentation/widgets/subjectWidget.dart';
import 'package:ewan_mobile_app/presentation/widgets/teacher_card_shimmer.dart';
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
      builder: (context) => TeacherDetailsScreen(teacher: teacher),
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
  height: MediaQuery.of(context).size.height * 0.5,
  child: Consumer(
    builder: (context,ref,_) {
      final teachersState = ref.watch(teachersProvider);

      return teachersState.when(
        data: (teachers) {
            return ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: teachers.length,
        itemBuilder: (context, index) {
          final t = teachers[index];
          return Padding(
            padding: const EdgeInsets.all(2.0),
            child: TeacherCard(teacher: t.toJson(),
             onTap: () {
                      if (user!.role_id != 2 && user!.role_id != 1) {
    CompleteProfileDialog.show(
      context,
      onComplete: () {
        Navigator.pushNamed(context, '/roles');
      },
    );
  } else {
   _showTeacherDetails(teachers[index].toJson());
  }
              
              },),
          );
        },
      );
        }, 
       
       loading: () =>  SizedBox(
  height: MediaQuery.of(context).size.height * 0.1,
  child: ListView.builder(
  itemCount: 3, // number of shimmer cards
  padding: const EdgeInsets.symmetric(vertical: 16),
  itemBuilder: (context, index) {
    return const TeacherCardShimmer();
  },
)
),
        error: (err, stack) => Text('Error: $err\nStack trace: $stack'),
        );

    }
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
  child: Consumer(
   
    builder: (context, ref,_) {
      final subjectState = ref.read(subjectsProvider);

       return subjectState.when(
            data: (data) {
              return ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: data.length,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        itemBuilder: (context, index) {
          final s = data[index];
          return SubjectWidget(
            subject: s.name,
          onTap: () {
             Navigator.pushNamed(context, '/lessons',
                  arguments: {
        
                  'subject': s,
                  });
          },
          );
        },
      );
            },
            loading: () =>  SizedBox(
  height: MediaQuery.of(context).size.height * 0.1,
  child: ListView.builder(
    scrollDirection: Axis.horizontal,
    itemCount: 5, // number of shimmer items
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
    itemBuilder: (context, index) {
      return const SubjectShimmerWidget(
        width: 120,
        height: 60,
      );
    },
  ),
),
           error: (_, __) => const Text('Error loading data'),
        );

    }
  ),
),
 SizedBox(height: 40,),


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

class StudentHomeSection extends ConsumerWidget {
  @override
  Widget build(BuildContext context,WidgetRef ref) {
    

          void _showTeacherDetails(Map<String, dynamic> teacher) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => TeacherDetailsScreen(teacher: teacher),
    );
  }

    return _BaseHomeSection(children: [

          const SearchBarWidget(),
      // ------------- Banner -------------------
      BannerWidget(images: dummyBanners),
      // ------------- Top Teacher -------------------
    // ------------- Top Teacher -------------------
      SectionTitle(title: "أفضل الأساتذة",
      onViewAll: (){
  
    Navigator.pushNamed(context, "/lessons");
  
      },),
      SizedBox(
  height: MediaQuery.of(context).size.height * 0.52,
  child: Consumer(
    builder: (context,ref,_) {
      final teachersState = ref.watch(teachersProvider);

      return teachersState.when(
        data: (teachers) {
            return ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: teachers.length,
        itemBuilder: (context, index) {
          final t = teachers[index];
          return Padding(
            padding: const EdgeInsets.all(2.0),
            child: TeacherCard(teacher: t.toJson(),
             onTap: () {
                   
              _showTeacherDetails(teachers[index].toJson());
  
              
              },),
          );
        },
      );
        }, 
       
       loading: () =>  SizedBox(
  height: MediaQuery.of(context).size.height * 0.1,
  child: ListView.builder(
  itemCount: 3, // number of shimmer cards
  padding: const EdgeInsets.symmetric(vertical: 16),
  itemBuilder: (context, index) {
    return const TeacherCardShimmer();
  },
)
),
         error: (err, stack) => Text('Error: $err\nStack trace: $stack'),
        );

    }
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
  child: Consumer(
   
    builder: (context, ref,_) {
      final subjectState = ref.watch(subjectsProvider);

       return subjectState.when(
            data: (data) {
              return ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: data.length,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        itemBuilder: (context, index) {
          final s = data[index];
          return SubjectWidget(
            subject: s.name,
          onTap: () {
             Navigator.pushNamed(context, '/lessons',
                  arguments: {
        
                  'subject': s,
                  });
          },
          );
        },
      );
            },
            loading: () =>  const ShimmerSkeletonList(
  type: SkeletonType.horizontalList,
  itemWidth: 200,
  isCard: true,
),
           error: (_, __) => const Text('Error loading data'),
        );

    }
  ),
),
 SizedBox(height: 50,),

    ]
    );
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





