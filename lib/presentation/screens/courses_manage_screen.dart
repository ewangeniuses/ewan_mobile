import 'package:ewan_mobile_app/presentation/widgets/ballsWidget.dart';
import 'package:ewan_mobile_app/presentation/widgets/course_card_widget.dart';
import 'package:flutter/material.dart';


class CoursesManageScreen extends StatefulWidget {
  const CoursesManageScreen({super.key});

  @override
  State<CoursesManageScreen> createState() => _CoursesManageScreenState();
}

class _CoursesManageScreenState extends State<CoursesManageScreen> {
  List<CourseModel> courses = [
    CourseModel(
      title: "Flutter Basics",
      description: "Learn Flutter step by step.",
      image: "https://images.unsplash.com/photo-1503676260728-1c00da094a0b",
      hours: 40,
      teacherName: "عبدالرحمن",
      seats: 30,
      price: 199.0,
    ),
    CourseModel(
      title: "React Advanced",
      description: "Master React and hooks.",
      image: "https://images.unsplash.com/photo-1519389950473-47ba0277781c",
      hours: 50,
      teacherName: "محمد الفاتح",
      seats: 20,
      price: 249.0,
    ),
  ];

void _deleteCourse(int index) {
  showDialog(
    context: context,
    builder: (ctx) => AlertDialog(
      title: const Text("تأكيد الحذف"),
      content: const Text("هل أنت متأكد أنك تريد حذف هذا الكورس؟"),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(), // Cancel
          child: const Text("إلغاء"),
        ),
        TextButton(
          onPressed: () {
            setState(() => courses.removeAt(index));
            Navigator.of(ctx).pop(); // Close dialog
          },
          child: const Text(
            "حذف",
            style: TextStyle(color: Colors.red),
          ),
        ),
      ],
    ),
  );
}


  void _editCourse(int index, CourseModel updatedCourse) {
    setState(() => courses[index] = updatedCourse);
  }

  void _addCourse(CourseModel newCourse) {
    setState(() => courses.add(newCourse));
  }

  void _openAddSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return CourseForm(
          onSave: (newCourse) {
            _addCourse(newCourse);
            Navigator.pop(context);
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text("إدارة الدورات التدريبيه"),
      backgroundColor: theme.primaryColor,
      foregroundColor: Colors.white,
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
              color: Color(0xFF5170ff),
              alignment: Alignment(-1.3, 1),
              opacity: 0.9,
            ),


          ListView.builder(
            itemCount: courses.length,
            itemBuilder: (context, index) {
              return CourseCard(
                course: courses[index],
                onDelete: () => _deleteCourse(index),
                onEdit: (updatedCourse) => _editCourse(index, updatedCourse),
              );
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: theme.primaryColor,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        onPressed: _openAddSheet,
        label: Text("إضافة دورة"),
      ),
    );
  }
}
