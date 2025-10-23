import 'package:ewan_mobile_app/data/models/TimeSlot.dart';
import 'package:ewan_mobile_app/data/models/available_times.dart';
import 'package:ewan_mobile_app/presentation/screens/lesson_details_screen.dart';
import 'package:ewan_mobile_app/presentation/state/available_times_provider.dart';
import 'package:ewan_mobile_app/presentation/widgets/available_times_shummer_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ScheduleScreen extends ConsumerStatefulWidget {
  const ScheduleScreen({super.key});

  @override
  ConsumerState<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends ConsumerState<ScheduleScreen>
    with TickerProviderStateMixin {
  int selectedDayIndex = 0;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  final List<WeekDay> days = [
    WeekDay(id: 1, englishName: "saturday", arabicName: "السبت"),
    WeekDay(id: 2, englishName: "sunday", arabicName: "الأحد"),
    WeekDay(id: 3, englishName: "monday", arabicName: "الاثنين"),
    WeekDay(id: 4, englishName: "tuesday", arabicName: "الثلاثاء"),
    WeekDay(id: 5, englishName: "wednesday", arabicName: "الأربعاء"),
    WeekDay(id: 6, englishName: "thursday", arabicName: "الخميس"),
    WeekDay(id: 7, englishName: "friday", arabicName: "الجمعة"),
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  List<TimeSlot> get currentDaySchedule {
    final availableTimes = ref.watch(availableTimesProvider).value ?? [];

    final currentDay = days[selectedDayIndex].id;

    final dayData = availableTimes.firstWhere(
      (item) => item.day == currentDay,
      orElse: () => AvailableTimes(day: currentDay, timeSlots: []),
    );

    return dayData.timeSlots;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final availableTimeState = ref.watch(availableTimesProvider);

    return availableTimeState.when(
      data: (data) => Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          backgroundColor: Colors.grey[50],
          appBar: _buildAppBar(theme),
          body: Column(
            children: [
              _buildDaysSelector(theme),
              _buildScheduleHeader(theme),
              Expanded(child: _buildScheduleList(theme)),
            ],
          ),
          floatingActionButton: _buildFloatingActionButton(theme),
        ),
      ),
      loading: () => const AvailableTimesShimmerWidget(),
      error: (error, stack) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 48, color: Colors.red),
            const SizedBox(height: 16),
            Text(
              'حدث خطأ ما',
              style: const TextStyle(
                color: Colors.red,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Text(
                error.toString(),
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.grey),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                ref.invalidate(availableTimesProvider);
              },
              child: const Text('إعادة المحاولة'),
            ),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(ThemeData theme) {
    final totalSlots = currentDaySchedule.length;
    final occupiedSlots =
        currentDaySchedule.where((slot) => slot.lesson != null).length;

    return AppBar(
      title: const Text(
        "جدول المواعيد",
        style: TextStyle(
          fontWeight: FontWeight.w700,
          color: Colors.white,
        ),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.save),
          onPressed: () {
            // final timeState = ref.read(availableTimesProvider).value ?? [];
            // final dayTimes = timeState
            //   .map((e) => {
            //       "day": e.day,
            //       "times": e.timeSlots.map((slot) => slot.time.format(context)).toList(),
            //     })
            //   .toList();
            // print("Day and Times: $dayTimes");
            ref.read(availableTimesProvider.notifier).saveChanges(context).then((_) {

            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("تم حفظ التغييرات"),
                backgroundColor: Colors.green,
              ),
            );
            });

              
          },
          tooltip: "حفظ التغييرات",
        ),
      ],
      backgroundColor: theme.primaryColor,
      foregroundColor: Colors.white,
      elevation: 0,
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: Container(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildStatCard(
                  "المجموع", totalSlots.toString(), Icons.schedule),
              _buildStatCard(
                  "محجوز", occupiedSlots.toString(), Icons.event_busy),
              _buildStatCard("متاح", (totalSlots - occupiedSlots).toString(),
                  Icons.event_available),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 16),
          const SizedBox(width: 6),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                value,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                ),
              ),
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDaysSelector(ThemeData theme) {
    final timeState = ref.watch(availableTimesProvider).value ?? [];

    return Container(
      height: 120,
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: theme.primaryColor,
        boxShadow: [
          BoxShadow(
            color: theme.primaryColor.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: days.length,
        itemBuilder: (context, index) {
          final day = days[index];
          final isSelected = selectedDayIndex == index;
          final daySchedule = (timeState.firstWhere(
            (item) => item.day == day.id,
            orElse: () => AvailableTimes(day: day.id, timeSlots: []),
          )).timeSlots;
          final hasLessons =
              daySchedule.any((TimeSlot slot) => slot.lesson != null);

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: GestureDetector(
              onTap: () {
                setState(() {
                  selectedDayIndex = index;
                });
                _animationController.reset();
                _animationController.forward();
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 80,
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: isSelected ? Colors.white : Colors.transparent,
                  borderRadius: BorderRadius.circular(16),
                  border: isSelected
                      ? null
                      : Border.all(color: Colors.white.withOpacity(0.3)),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      day.arabicName,
                      style: TextStyle(
                        color: isSelected ? theme.primaryColor : Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      width: 20,
                      height: 4,
                      decoration: BoxDecoration(
                        color: hasLessons
                            ? (isSelected ? Colors.orange : Colors.white)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "${daySchedule.length}",
                      style: TextStyle(
                        color: isSelected
                            ? theme.primaryColor
                            : Colors.white70,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildScheduleHeader(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "جدول ${days[selectedDayIndex].arabicName}",
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
              color: theme.primaryColor,
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: theme.primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              "${currentDaySchedule.length} موعد",
              style: TextStyle(
                color: theme.primaryColor,
                fontWeight: FontWeight.w600,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScheduleList(ThemeData theme) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: currentDaySchedule.isEmpty
          ? _buildEmptyState(theme)
          : ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: currentDaySchedule.length,
              itemBuilder: (context, index) {
                final slot = currentDaySchedule[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: slot.lesson != null
                      ? _buildLessonCard(slot, theme)
                      : _buildAvailableSlotCard(slot, theme),
                );
              },
            ),
    );
  }

  Widget _buildEmptyState(ThemeData theme) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: Colors.grey.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.event_available,
              size: 64,
              color: Colors.grey[400],
            ),
          ),
          const SizedBox(height: 16),
          Text(
            "لا توجد مواعيد لهذا اليوم",
            style: theme.textTheme.titleMedium?.copyWith(
              color: Colors.grey[600],
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "اضغط على + لإضافة موعد جديد",
            style: TextStyle(
              color: Colors.grey[500],
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLessonCard(TimeSlot slot, ThemeData theme) {
    final lesson = slot.lesson!;
    final lecturesLeft = lesson.completedLectures;

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => LessonDetailsScreen(
              slot: slot,
              lesson: slot.lesson!,
            ),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            // Time Header with Gradient
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    theme.primaryColor,
                    theme.primaryColor.withOpacity(0.85),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(16)),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.25),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.access_time,
                        color: Colors.white, size: 18),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    slot.time.format(context),
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 18,
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.white.withOpacity(0.3)),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.videocam, color: Colors.white, size: 13),
                        SizedBox(width: 5),
                        Text(
                          "درس نشط",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // Lesson Content
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Subject and Level Row
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              lesson.subject,
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                                color: theme.primaryColor,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: Colors.blue.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    lesson.level,
                                    style: TextStyle(
                                      color: Colors.blue[700],
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: Colors.purple.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    lesson.lessonClass,
                                    style: TextStyle(
                                      color: Colors.purple[700],
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  // Student and Class Info
                  Row(
                    children: [
                      const SizedBox(width: 10),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.grey[50],
                            borderRadius: BorderRadius.circular(10),
                            border:
                                Border.all(color: Colors.grey.withOpacity(0.2)),
                          ),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  color: Colors.green.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Icon(
                                  Icons.group,
                                  size: 14,
                                  color: Colors.green[700],
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "الطلاب",
                                      style: TextStyle(
                                        color: Colors.grey[600],
                                        fontSize: 11,
                                      ),
                                    ),
                                    Text(
                                      "${lesson.studentCount}",
                                      style: const TextStyle(
                                        color: Colors.black87,
                                        fontWeight: FontWeight.w600,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 14, vertical: 10),
                                decoration: BoxDecoration(
                                  color: lecturesLeft > 0
                                      ? Colors.amber.withOpacity(0.1)
                                      : Colors.green.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: lecturesLeft > 0
                                        ? Colors.amber.withOpacity(0.3)
                                        : Colors.green.withOpacity(0.3),
                                  ),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      "عدد الدروس الفائتة",
                                      style: TextStyle(
                                        color: Colors.grey[600],
                                        fontSize: 11,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      "$lecturesLeft",
                                      style: TextStyle(
                                        color: lecturesLeft > 0
                                            ? Colors.amber[700]
                                            : Colors.green[700],
                                        fontWeight: FontWeight.w700,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAvailableSlotCard(TimeSlot slot, ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.grey.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.green.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.event_available,
              color: Colors.green,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  slot.time.format(context),
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Text(
                  "وقت متاح",
                  style: TextStyle(
                    color: Colors.green,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                onPressed: () => _removeSlot(slot),
                icon: const Icon(Icons.remove_circle_outline),
                color: Colors.red,
                tooltip: "حذف الوقت",
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFloatingActionButton(ThemeData theme) {
    return FloatingActionButton.extended(
      onPressed: () => _showAddTimeDialog(theme),
      backgroundColor: theme.primaryColor,
      foregroundColor: Colors.white,
      icon: const Icon(Icons.add),
      label: const Text("إضافة وقت"),
    );
  }

  void _showAddTimeDialog(ThemeData theme) {
    TimeOfDay selectedTime = TimeOfDay.now();

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => Directionality(
          textDirection: TextDirection.rtl,
          child: AlertDialog(
            title: Text(
              "إضافة وقت متاح",
              style: TextStyle(
                color: theme.primaryColor,
                fontWeight: FontWeight.w700,
              ),
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "اليوم: ${days[selectedDayIndex].arabicName}",
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: theme.primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.access_time, color: theme.primaryColor),
                      const SizedBox(width: 12),
                      Text(
                        selectedTime.format(context),
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          color: theme.primaryColor,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: () async {
                    final time = await showTimePicker(
                      context: context,
                      initialTime: selectedTime,
                    );
                    if (time != null) {
                      setState(() {
                        selectedTime = time;
                      });
                    }
                  },
                  icon: const Icon(Icons.schedule),
                  label: const Text("اختيار الوقت"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: theme.primaryColor,
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("إلغاء"),
              ),
              ElevatedButton(
                onPressed: () {
                  _addTimeSlot(selectedTime);
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: theme.primaryColor,
                  foregroundColor: Colors.white,
                ),
                child: const Text("إضافة"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _addTimeSlot(TimeOfDay time) {
    final dayId = days[selectedDayIndex].id;
    
    // Generate a unique ID for the new slot
    final availableTimes = ref.read(availableTimesProvider).value ?? [];
    int maxId = 0;
    for (var dayData in availableTimes) {
      for (var slot in dayData.timeSlots) {
        if (slot.id > maxId) maxId = slot.id;
      }
    }
    
    final newSlot = TimeSlot(
      id: maxId + 1,
      time: time,
      lesson: null,
    );

    // Add the slot using the notifier
    ref.read(availableTimesProvider.notifier).addTimeSlot(dayId, newSlot);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("تم إضافة الوقت ${time.format(context)} بنجاح"),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _removeSlot(TimeSlot slot) {
    final dayId = days[selectedDayIndex].id;
    
    // Remove the slot using the notifier
    ref.read(availableTimesProvider.notifier).removeTimeSlot(dayId, slot);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("تم حذف الوقت ${slot.time.format(context)}"),
        backgroundColor: Colors.orange,
      ),
    );
  }
}

// Data Models
class WeekDay {
  final int id;
  final String englishName;
  final String arabicName;

  WeekDay({
    required this.id,
    required this.englishName,
    required this.arabicName,
  });
}