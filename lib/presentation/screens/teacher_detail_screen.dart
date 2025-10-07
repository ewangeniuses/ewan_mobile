import 'package:flutter/material.dart';
import 'package:country_flags/country_flags.dart';

class TeacherDetailsSheet extends StatelessWidget {
  final Map<String, dynamic> teacher;

  const TeacherDetailsSheet({super.key, required this.teacher});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      height: MediaQuery.of(context).size.height * 0.9,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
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

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "${teacher["first_name"]} ${teacher["last_name"]}",
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1E293B),
                        ),
                      ),
                      if (teacher["verified"] == true) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: Colors.blue.shade50,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.verified_rounded,
                            size: 22,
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
                      _buildNationalityFlag(teacher["nationality"]),
                      const SizedBox(width: 8),
                      Text(
                        teacher["nationality"] ?? "غير محدد",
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
                  if (teacher["teacher_levels"] != null)
                    _SectionCard(
                      title: "المراحل والصفوف الدراسية",
                      icon: Icons.school_rounded,
                      iconColor: Colors.blue.shade600,
                      backgroundColor: Colors.blue.shade50,
                      borderColor: Colors.blue.shade200,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: (teacher["teacher_levels"] as List).map((level) {
                          final classes = (teacher["teacher_classes"] as List)
                              .where((c) => c["level_id"] == level["id"])
                              .toList();

                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  level["title"] ?? "",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.blue.shade700,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Wrap(
                                  spacing: 8,
                                  runSpacing: 8,
                                  children: classes
                                      .map((cls) => Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 12,
                                              vertical: 6,
                                            ),
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.circular(20),
                                              border: Border.all(
                                                color: Colors.blue.shade300,
                                              ),
                                            ),
                                            child: Text(
                                              cls["title"] ?? "",
                                              style: TextStyle(
                                                fontSize: 13,
                                                color: Colors.blue.shade700,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ))
                                      .toList(),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                    ),

                  const SizedBox(height: 16),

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

                  // Book Now Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        _startBookingFlow(context, teacher, theme);
                      },
                      icon: const Icon(Icons.calendar_today_rounded),
                      label: const Text(
                        "احجز الآن",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: theme.primaryColor,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Message Button
                  SizedBox(
                    width: double.infinity,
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
                      label: const Text(
                        "إرسال رسالة",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: theme.primaryColor,
                        side: BorderSide(color: theme.primaryColor, width: 2),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _startBookingFlow(BuildContext context, Map<String, dynamic> teacher, ThemeData theme) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _BookingFlowSheet(teacher: teacher, theme: theme),
    );
  }

  Widget _buildNationalityFlag(String? nationality) {
    if (nationality == null) return const SizedBox();

    final countryCodeMap = {
      'saudi': 'SA',
      'sudanase': 'SD',
      'egyptian': 'EG',
      'jordanian': 'JO',
      'syrian': 'SY',
      'lebanese': 'LB',
      'palestinian': 'PS',
      'iraqi': 'IQ',
      'kuwaiti': 'KW',
      'emirati': 'AE',
      'qatari': 'QA',
      'bahraini': 'BH',
      'omani': 'OM',
      'yemeni': 'YE',
    };

    final code = countryCodeMap[nationality.toLowerCase()] ?? 'SA';

    return CountryFlag.fromCountryCode(
      code,
      width: 24,
      height: 18,
      borderRadius: 4,
    );
  }
}

// ============================================
// Supporting Widgets
// ============================================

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

class _BookingDetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _BookingDetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          icon,
          size: 20,
          color: Colors.grey.shade600,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.shade600,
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

class _LessonTypeOption extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final int price;
  final Color color;
  final bool isSelected;
  final VoidCallback onTap;

  const _LessonTypeOption({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.price,
    required this.color,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isSelected ? color.withOpacity(0.1) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? color : Colors.grey.shade300,
            width: isSelected ? 2 : 1,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: color.withOpacity(0.2),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isSelected ? color : color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: isSelected ? Colors.white : color,
                size: 28,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: isSelected ? color : const Color(0xFF1E293B),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  "$price ريال",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: isSelected ? color : const Color(0xFF1E293B),
                  ),
                ),
                Text(
                  "للساعة",
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SelectionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final bool isSelected;
  final VoidCallback onTap;

  const _SelectionCard({
    required this.title,
    required this.icon,
    required this.color,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: isSelected ? color.withOpacity(0.1) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? color : Colors.grey.shade300,
            width: isSelected ? 2 : 1,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: color.withOpacity(0.2),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: isSelected ? color : color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                icon,
                color: isSelected ? Colors.white : color,
                size: 24,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: isSelected ? color : const Color(0xFF1E293B),
                ),
              ),
            ),
            if (isSelected)
              Icon(
                Icons.check_circle,
                color: color,
                size: 24,
              ),
          ],
        ),
      ),
    );
  }
}

// ============================================
// Booking Flow Sheet
// ============================================

class _BookingFlowSheet extends StatefulWidget {
  final Map<String, dynamic> teacher;
  final ThemeData theme;

  const _BookingFlowSheet({required this.teacher, required this.theme});

  @override
  State<_BookingFlowSheet> createState() => _BookingFlowSheetState();
}

class _BookingFlowSheetState extends State<_BookingFlowSheet> {
  int currentStep = 0;
  Map<String, dynamic>? selectedLevel;
  Map<String, dynamic>? selectedClass;
  Map<String, dynamic>? selectedSubject;
  String? selectedDay;
  Map<String, dynamic>? selectedTime;
  String? selectedLessonType;

  List<Map<String, dynamic>> get availableClasses {
    if (selectedLevel == null) return [];
    return (widget.teacher["teacher_classes"] as List)
        .where((c) => c["level_id"] == selectedLevel!["id"])
        .cast<Map<String, dynamic>>()
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.85,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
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

          // Progress Indicator
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Row(
              children: List.generate(5, (index) {
                final isActive = index <= currentStep;
                final isCompleted = index < currentStep;
                return Expanded(
                  child: Container(
                    height: 4,
                    margin: EdgeInsets.only(left: index < 4 ? 8 : 0),
                    decoration: BoxDecoration(
                      color: isCompleted
                          ? widget.theme.primaryColor
                          : isActive
                              ? widget.theme.primaryColor.withOpacity(0.5)
                              : Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                );
              }),
            ),
          ),

          Expanded(
            child: _buildCurrentStep(),
          ),

          // Navigation Buttons
          Container(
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
                if (currentStep > 0)
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        setState(() {
                          currentStep--;
                        });
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: widget.theme.primaryColor,
                        side: BorderSide(color: widget.theme.primaryColor),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        "السابق",
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                if (currentStep > 0) const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: ElevatedButton(
                    onPressed: _canProceed() ? _handleNext : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: widget.theme.primaryColor,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      disabledBackgroundColor: Colors.grey.shade300,
                    ),
                    child: Text(
                      currentStep == 4 ? "تأكيد الحجز" : "التالي",
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCurrentStep() {
    switch (currentStep) {
      case 0:
        return _buildLessonTypeStep();
      case 1:
        return _buildLevelStep();
      case 2:
        return _buildClassStep();
      case 3:
        return _buildSubjectStep();
      case 4:
        return _buildTimeStep();
      default:
        return Container();
    }
  }

  Widget _buildLessonTypeStep() {
    final teachIndividual = widget.teacher["teach_individual"] == 1;
    final teachGroup = widget.teacher["teach_group"] == 1;

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text(
          "اختر نوع الدرس",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1E293B),
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        Text(
          "اختر نوع الدرس المناسب لك",
          style: TextStyle(
            fontSize: 16,
            color: Colors.grey.shade600,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 32),

        if (teachIndividual)
          _LessonTypeOption(
            title: "درس فردي",
            subtitle: "درس خاص واحد لواحد",
            icon: Icons.person_outline,
            price: widget.teacher["individual_hour_price"]?.toInt() ?? 0,
            color: widget.theme.primaryColor,
            isSelected: selectedLessonType == "فردي",
            onTap: () {
              setState(() {
                selectedLessonType = "فردي";
              });
            },
          ),

        if (teachIndividual && teachGroup) const SizedBox(height: 16),

        if (teachGroup)
          _LessonTypeOption(
            title: "درس جماعي",
            subtitle: "${widget.teacher["min_group_size"]}-${widget.teacher["max_group_size"]} طلاب",
            icon: Icons.groups_outlined,
            price: widget.teacher["group_hour_price"]?.toInt() ?? 0,
            color: Colors.green.shade600,
            isSelected: selectedLessonType == "جماعي",
            onTap: () {
              setState(() {
                selectedLessonType = "جماعي";
              });
            },
          ),
      ],
    );
  }

  Widget _buildLevelStep() {
    final levels = widget.teacher["teacher_levels"] as List? ?? [];

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text(
          "اختر المرحلة الدراسية",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1E293B),
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        Text(
          "اختر المرحلة التي تدرس بها",
          style: TextStyle(
            fontSize: 16,
            color: Colors.grey.shade600,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 32),

        ...levels.map((level) => Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: _SelectionCard(
            title: level["title"] ?? "",
            icon: Icons.school_rounded,
            color: Colors.blue.shade600,
            isSelected: selectedLevel?["id"] == level["id"],
            onTap: () {
              setState(() {
                selectedLevel = level;
                selectedClass = null;
              });
            },
          ),
        )).toList(),
      ],
    );
  }

  Widget _buildClassStep() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text(
          "اختر الصف الدراسي",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1E293B),
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        Text(
          "اختر صفك الدراسي",
          style: TextStyle(
            fontSize: 16,
            color: Colors.grey.shade600,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 32),

        ...availableClasses.map((cls) => Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: _SelectionCard(
            title: cls["title"] ?? "",
            icon: Icons.class_rounded,
            color: Colors.indigo.shade600,
            isSelected: selectedClass?["id"] == cls["id"],
            onTap: () {
              setState(() {
                selectedClass = cls;
              });
            },
          ),
        )).toList(),
      ],
    );
  }

  Widget _buildSubjectStep() {
    final subjects = widget.teacher["teacher_subjects"] as List? ?? [];

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text(
          "اختر المادة",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1E293B),
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        Text(
          "اختر المادة التي تريد دراستها",
          style: TextStyle(
            fontSize: 16,
            color: Colors.grey.shade600,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 32),

        ...subjects.map((subject) => Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: _SelectionCard(
            title: subject["title"] ?? "",
            icon: Icons.menu_book_rounded,
            color: Colors.purple.shade600,
            isSelected: selectedSubject?["id"] == subject["id"],
            onTap: () {
              setState(() {
                selectedSubject = subject;
              });
            },
          ),
        )).toList(),
      ],
    );
  }

  Widget _buildTimeStep() {
    final availableTimes = widget.teacher["available_times"] as List? ?? [];

    if (availableTimes.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.event_busy_rounded,
              size: 80,
              color: Colors.grey.shade400,
            ),
            const SizedBox(height: 16),
            const Text(
              "لا توجد أوقات متاحة حالياً",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E293B),
              ),
            ),
          ],
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text(
          "اختر الوقت المناسب",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1E293B),
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        Text(
          "اختر اليوم والوقت المناسب للحصة",
          style: TextStyle(
            fontSize: 16,
            color: Colors.grey.shade600,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 32),

        ...availableTimes.map((dayData) {
          final day = dayData["day"] ?? "";
          final times = dayData["times"] as List? ?? [];

          return Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(16),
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
                      Icons.calendar_today_rounded,
                      color: Colors.orange.shade700,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      day,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.orange.shade700,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: times.map((timeData) {
                    final time = timeData["time"] ?? "";
                    final isSelected = selectedDay == day && selectedTime?["time"] == time;

                    return InkWell(
                      onTap: () {
                        setState(() {
                          selectedDay = day;
                          selectedTime = timeData;
                        });
                      },
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                        decoration: BoxDecoration(
                          color: isSelected ? Colors.green.shade600 : Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: isSelected ? Colors.green.shade600 : Colors.green.shade300,
                            width: isSelected ? 2 : 1,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.access_time_rounded,
                              size: 18,
                              color: isSelected ? Colors.white : Colors.green.shade700,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              time,
                              style: TextStyle(
                                fontSize: 14,
                                color: isSelected ? Colors.white : Colors.green.shade700,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          );
        }).toList(),
      ],
    );
  }

  bool _canProceed() {
    switch (currentStep) {
      case 0:
        return selectedLessonType != null;
      case 1:
        return selectedLevel != null;
      case 2:
        return selectedClass != null;
      case 3:
        return selectedSubject != null;
      case 4:
        return selectedDay != null && selectedTime != null;
      default:
        return false;
    }
  }

  void _handleNext() {
    if (currentStep < 4) {
      setState(() {
        currentStep++;
      });
    } else {
      _showBookingConfirmation();
    }
  }

  void _showBookingConfirmation() {
    final price = selectedLessonType == "فردي"
        ? widget.teacher["individual_hour_price"]
        : widget.teacher["group_hour_price"];

    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Row(
            children: [
              Icon(
                Icons.calendar_today_rounded,
                color: widget.theme.primaryColor,
                size: 28,
              ),
              const SizedBox(width: 12),
              const Text(
                "تأكيد الحجز",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1E293B),
                ),
              ),
            ],
          ),
          content: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.grey.shade50,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _BookingDetailRow(
                  icon: Icons.person_rounded,
                  label: "المعلم",
                  value: "${widget.teacher["first_name"]} ${widget.teacher["last_name"]}",
                ),
                const SizedBox(height: 12),
                _BookingDetailRow(
                  icon: Icons.class_rounded,
                  label: "نوع الدرس",
                  value: "درس $selectedLessonType",
                ),
                const SizedBox(height: 12),
                _BookingDetailRow(
                  icon: Icons.school_rounded,
                  label: "المرحلة",
                  value: selectedLevel?["title"] ?? "",
                ),
                const SizedBox(height: 12),
                _BookingDetailRow(
                  icon: Icons.class_rounded,
                  label: "الصف",
                  value: selectedClass?["title"] ?? "",
                ),
                const SizedBox(height: 12),
                _BookingDetailRow(
                  icon: Icons.menu_book_rounded,
                  label: "المادة",
                  value: selectedSubject?["title"] ?? "",
                ),
                const SizedBox(height: 12),
                _BookingDetailRow(
                  icon: Icons.event_rounded,
                  label: "اليوم",
                  value: selectedDay ?? "",
                ),
                const SizedBox(height: 12),
                _BookingDetailRow(
                  icon: Icons.access_time_rounded,
                  label: "الوقت",
                  value: selectedTime?["time"] ?? "",
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.green.shade50,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.green.shade200),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.attach_money_rounded,
                            color: Colors.green.shade700,
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            "السعر الإجمالي",
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey.shade700,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        "${price?.toInt() ?? 0} ريال",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.green.shade700,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(
                "إلغاء",
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 16,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
                Navigator.of(context).pop(); // Close booking flow sheet
                Navigator.of(context).pop(); // Close teacher details sheet
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      "تم حجز درس $selectedLessonType في ${selectedSubject?["title"]} مع ${widget.teacher["first_name"]} ${widget.teacher["last_name"]} يوم $selectedDay في ${selectedTime?["time"]}",
                      textAlign: TextAlign.center,
                    ),
                    backgroundColor: Colors.green,
                    duration: const Duration(seconds: 3),
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: widget.theme.primaryColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                "تأكيد الحجز",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}