import 'dart:math';

import 'package:ewan_mobile_app/app_keys.dart';
import 'package:ewan_mobile_app/data/models/booking_model.dart';
import 'package:ewan_mobile_app/presentation/screens/booking_preview_screen.dart';
import 'package:ewan_mobile_app/presentation/state/booking_provider.dart';
import 'package:ewan_mobile_app/presentation/widgets/cvv_popup_confirm.dart';
import 'package:ewan_mobile_app/presentation/widgets/payment_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class BookingFlowScreen extends ConsumerStatefulWidget {
  final Map<String, dynamic> teacher;

  const BookingFlowScreen({super.key, required this.teacher});

  @override
  ConsumerState<BookingFlowScreen> createState() => _BookingFlowScreenState();
}

class _BookingFlowScreenState extends ConsumerState<BookingFlowScreen> {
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
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded),
          onPressed: () => Navigator.pop(context),
          color: theme.primaryColor,
        ),
        title: const Text(
          "حجز الدرس",
          style: TextStyle(
            color: Color(0xFF1E293B),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Progress Indicator
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Row(
              children: List.generate(3, (index) {
                final isActive = index <= currentStep;
                final isCompleted = index < currentStep;
                return Expanded(
                  child: Container(
                    height: 4,
                    margin: EdgeInsets.only(left: index < 4 ? 8 : 0),
                    decoration: BoxDecoration(
                      color: isCompleted
                          ? theme.primaryColor
                          : isActive
                              ? theme.primaryColor.withOpacity(0.5)
                              : Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                );
              }),
            ),
          ),

          // Content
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
                        foregroundColor: theme.primaryColor,
                        side: BorderSide(color: theme.primaryColor),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text("السابق"),
                    ),
                  ),
                if (currentStep > 0) const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: ElevatedButton(
                    onPressed: _canProceed() ? _handleNext : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: theme.primaryColor,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      disabledBackgroundColor: Colors.grey.shade300,
                    ),
                    child: Text(
                      currentStep == 2 ? "تأكيد الحجز" : "التالي",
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
        return _buildSubjectStep();
      case 2:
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
            color: Theme.of(context).primaryColor,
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
            title: "${subject["title"]} - ${subject["class_title"]} - ${subject["class_level_title"]}",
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

  _canProceed() {
    switch (currentStep) {
      case 0:
        return selectedLessonType != null;
      case 1:
        return selectedSubject != null;
      case 2:
        return selectedDay != null && selectedTime != null;
      default:
        return false;
    }
  }

  void _handleNext() {
    if (currentStep < 2) {
      setState(() {
        currentStep++;
      });
    } else {
      _showBookingPreview();
    }
  }

  void _showBookingPreview() {
    final price = selectedLessonType == "فردي"
        ? widget.teacher["individual_hour_price"]
        : widget.teacher["group_hour_price"];

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (payment_context) => BookingPreviewScreen(
          bookingDetails: {
            'lessonType': selectedLessonType,
            'level': selectedLevel?["title"],
            'className': selectedClass?["title"],
            'subject': selectedSubject?["title"],
            'day': selectedDay,
            'time': selectedTime?["time"],
          },
          price: price?.toInt() ?? 0,
          teacherName:
              "${widget.teacher["first_name"]} ${widget.teacher["last_name"]}",
          teacherImage: widget.teacher["profile_image"] ??
              "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150&h=150&fit=crop&crop=face",
          onConfirm: () async {
            // Same async logic as before, but using Navigator.pop for screens
            // Navigator.of(context).pop(); // Close preview
            // await Future.delayed(const Duration(milliseconds: 300));

            final bookingNotifier = ref.read(bookingProvider.notifier);
            await bookingNotifier.addBooking(
              BookingModel(
                id: Random().nextInt(100000),
                teacherId: widget.teacher["id"],
                timeSlotId: selectedTime?["id"],
                lessonType: selectedLessonType == "فردي" ? 1 : 2,
              ),
            );

            await Future.delayed(const Duration(milliseconds: 200));

           if (mounted && payment_context.mounted) {
  showModalBottomSheet(
    context: payment_context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (sheetContext) => PaymentCardsSheet(
      bookingPrice: price?.toInt() ?? 0,
      onCardSelected: (card) {
        showDialog(
          context: sheetContext,
          barrierDismissible: false,
          builder: (dialogContext) => CVVVerificationPopup(
            cardNumber: card.maskedCardNumber,
            cardholderName: card.cardholderName,
            expiryDate: card.expiryDate,
            onConfirm: (verified) async {
              if (verified) {
                final cardNumber = card.lastFourDigits;

                // Close dialog + sheet safely
                if (Navigator.of(dialogContext).canPop()) {
                  Navigator.of(dialogContext).pop();
                }
                if (Navigator.of(sheetContext).canPop()) {
                  Navigator.of(sheetContext).pop();
                }

                // Delay only if needed for animation
                await Future.delayed(const Duration(milliseconds: 400));

                // Show SnackBar safely using global key (no context needed)
                scaffoldMessengerKey.currentState?.showSnackBar(
                  SnackBar(
                    content: Text(
                      'تم الدفع بنجاح باستخدام البطاقة المنتهية برقم $cardNumber',
                    ),
                    backgroundColor: Colors.green,
                    duration: const Duration(seconds: 4),
                    behavior: SnackBarBehavior.floating,
                    margin: const EdgeInsets.all(16),
                  ),
                );

               
                if (mounted && context.mounted) {
                  Navigator.of(context).popUntil((route) => route.isFirst);
                }
              }
            },
            onCancel: () {
              Navigator.of(dialogContext).pop();
            },
          ),
        );
      },
    ),
  );
}

          },
          onCancel: () {
            Navigator.of(context).pop();
          },
        ),
      ),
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
