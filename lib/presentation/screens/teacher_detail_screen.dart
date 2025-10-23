import 'package:ewan_mobile_app/presentation/screens/booking_flow_screen.dart';
import 'package:flutter/material.dart';

class TeacherDetailsScreen extends StatelessWidget {
  final Map<String, dynamic> teacher;

  const TeacherDetailsScreen({super.key, required this.teacher});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.grey.shade50,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_rounded),
            onPressed: () => Navigator.pop(context),
            color: theme.primaryColor,
          ),
          title: Text(
            "${teacher["first_name"]} ${teacher["last_name"]}",
            style: const TextStyle(
              color: Color(0xFF1E293B),
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Profile Section
              Container(
                width: 110,
                height: 110,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(28),
                  image: DecorationImage(
                    image: NetworkImage(
                      teacher["profile_image"] ??
                          "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150&h=150&fit=crop&crop=face",
                    ),
                    fit: BoxFit.cover,
                  ),
                  border: Border.all(
                    color: theme.primaryColor.withOpacity(0.3),
                    width: 3,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: theme.primaryColor.withOpacity(0.2),
                      blurRadius: 20,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
      
              // Stats Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _StatCard(
                    icon: Icons.star_rounded,
                    iconColor: Colors.amber.shade600,
                    value: teacher["rating"]?.toString() ?? "0.0",
                    label: "التقييم",
                  ),
                  _StatCard(
                    icon: Icons.people_rounded,
                    iconColor: theme.primaryColor,
                    value: teacher["total_students"]?.toString() ?? "0",
                    label: "طالب",
                  ),
                  _StatCard(
                    icon: Icons.reviews_rounded,
                    iconColor: Colors.green.shade600,
                    value: (teacher["reviews"]?.length ?? 0).toString(),
                    label: "تقييم",
                  ),
                ],
              ),
      
              const SizedBox(height: 24),
      
              // Price Cards
              Row(
                children: [
                  if (teacher["teach_individual"] == 1)
                    Expanded(
                      child: _PriceCard(
                        title: "درس فردي",
                        price: teacher["individual_hour_price"]?.toInt() ?? 0,
                        icon: Icons.person_outline,
                        gradient: LinearGradient(
                          colors: [
                            theme.primaryColor.withOpacity(0.8),
                            theme.primaryColor,
                          ],
                        ),
                      ),
                    ),
                  if (teacher["teach_individual"] == 1 &&
                      teacher["teach_group"] == 1)
                    const SizedBox(width: 12),
                  if (teacher["teach_group"] == 1)
                    Expanded(
                      child: _PriceCard(
                        title: "درس جماعي",
                        price: teacher["group_hour_price"]?.toInt() ?? 0,
                        icon: Icons.groups_outlined,
                        gradient: LinearGradient(
                          colors: [
                            Colors.green.shade400,
                            Colors.green.shade600,
                          ],
                        ),
                        subtitle:
                            "${teacher["min_group_size"]}-${teacher["max_group_size"]} طلاب",
                      ),
                    ),
                ],
              ),
      
           
      
              // Bio, Levels, Subjects sections (same as before)
              // ... keep all your existing section cards ...
               const SizedBox(height: 24),

                  // Bio Section
                  if (teacher["bio"] != null &&
                      teacher["bio"].toString().isNotEmpty)
                    _SectionCard(
                      title: "نبذة عن المعلم",
                      icon: Icons.info_outline,
                      iconColor: theme.primaryColor,
                      backgroundColor: theme.primaryColor.withOpacity(0.05),
                      borderColor: theme.primaryColor.withOpacity(0.2),
                      child: Text(
                        teacher["bio"],
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.grey.shade700,
                          height: 1.6,
                        ),
                        textAlign: TextAlign.right,
                      ),
                    ),

                  const SizedBox(height: 16),

                  // Levels and Classes
               

                

                  // Subjects
                  if (teacher["teacher_subjects"] != null)
                    _SectionCard(
                      title: "المواد التي يدرسها",
                      icon: Icons.menu_book_rounded,
                      iconColor: Colors.purple.shade600,
                      backgroundColor: Colors.purple.shade50,
                      borderColor: Colors.purple.shade200,
                      child: Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: (teacher["teacher_subjects"] as List)
                            .map((subject) => Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 8,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(
                                      color: Colors.purple.shade300,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.check_circle,
                                        size: 16,
                                        color: Colors.purple.shade600,
                                      ),
                                      const SizedBox(width: 6),
                                      Text(
                                        subject["title"] ?? "",
                                        style: TextStyle(
                                          fontSize: 14,
                                          color: Colors.purple.shade700,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ))
                            .toList(),
                      ),
                    ),

                  const SizedBox(height: 16),

                  // Available Times Info
                  _AvailableTimesInfoWidget(theme: theme),

                  
      
              const SizedBox(height: 32),
            ],
          ),
        ),
        bottomNavigationBar: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          "تم إرسال رسالة إلى ${teacher["first_name"]} ${teacher["last_name"]}",
                        ),
                        backgroundColor: theme.primaryColor,
                      ),
                    );
                  },
                  icon: const Icon(Icons.message_outlined),
                  label: const Text("رسالة"),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: theme.primaryColor,
                    side: BorderSide(color: theme.primaryColor, width: 2),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 2,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) =>
                            BookingFlowScreen(teacher: teacher),
                      ),
                    );
                  },
                  icon: const Icon(Icons.calendar_today_rounded),
                  label: const Text("احجز الآن"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: theme.primaryColor,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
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


class _PriceCard extends StatelessWidget {
  final String title;
  final int price;
  final IconData icon;
  final Gradient gradient;
  final String? subtitle;

  const _PriceCard({
    required this.title,
    required this.price,
    required this.icon,
    required this.gradient,
    this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(icon, color: Colors.white, size: 28),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            "$price ريال",
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Text(
            "للساعة",
            style: TextStyle(
              color: Colors.white,
              fontSize: 12,
            ),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 4),
            Text(
              subtitle!,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 11,
              ),
            ),
          ],
        ],
      ),
    );
  }
}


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
          Icon(icon, color: iconColor, size: 24),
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

class _AvailableTimesInfoWidget extends StatelessWidget {
  final ThemeData theme;

  const _AvailableTimesInfoWidget({required this.theme});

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
        children: [
          Icon(
            Icons.schedule_rounded,
            color: Colors.orange.shade600,
            size: 48,
          ),
          const SizedBox(height: 12),
          const Text(
            "اختر أوقات الحصص",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1E293B),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "اضغط على زر 'احجز الآن' لاختيار المرحلة والصف والمادة والوقت المناسب",
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey.shade700,
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color iconColor;
  final Color backgroundColor;
  final Color borderColor;
  final Widget child;

  const _SectionCard({
    required this.title,
    required this.icon,
    required this.iconColor,
    required this.backgroundColor,
    required this.borderColor,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: iconColor, size: 24),
              const SizedBox(width: 12),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1E293B),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }
}