import 'package:flutter/material.dart';

class ScheduleScreen extends StatefulWidget {
  const ScheduleScreen({super.key});

  @override
  State<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen>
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

  // Dummy schedule data
  final Map<int, List<TimeSlot>> scheduleData = {
    1: [ // Saturday
      TimeSlot(
        time: TimeOfDay(hour: 9, minute: 0),
        lesson: Lesson(
          subject: "الرياضيات",
          level: "المتوسط",
          subjectClass: "الثالث المتوسط",
          lessonType: "حضوري",
          studentCount: 3,
          progress: 0.7,
          price: "150",
          studentName: "أحمد محمد",
        ),
      ),
      TimeSlot(time: TimeOfDay(hour: 10, minute: 30), lesson: null),
      TimeSlot(
        time: TimeOfDay(hour: 12, minute: 0),
        lesson: Lesson(
          subject: "الفيزياء",
          level: "الثانوي",
          subjectClass: "الثاني الثانوي",
          lessonType: "أونلاين",
          studentCount: 1,
          progress: 0.4,
          price: "200",
          studentName: "فاطمة علي",
        ),
      ),
      TimeSlot(time: TimeOfDay(hour: 14, minute: 0), lesson: null),
      TimeSlot(time: TimeOfDay(hour: 16, minute: 0), lesson: null),
    ],
    2: [ // Sunday
      TimeSlot(time: TimeOfDay(hour: 8, minute: 0), lesson: null),
      TimeSlot(
        time: TimeOfDay(hour: 10, minute: 0),
        lesson: Lesson(
          subject: "الكيمياء",
          level: "الثانوي",
          subjectClass: "الثالث الثانوي",
          lessonType: "أونلاين",
          studentCount: 2,
          progress: 0.8,
          price: "180",
          studentName: "سارة أحمد",
        ),
      ),
      TimeSlot(time: TimeOfDay(hour: 13, minute: 0), lesson: null),
      TimeSlot(time: TimeOfDay(hour: 15, minute: 30), lesson: null),
    ],
    3: [ // Monday
      TimeSlot(time: TimeOfDay(hour: 9, minute: 0), lesson: null),
      TimeSlot(time: TimeOfDay(hour: 11, minute: 0), lesson: null),
      TimeSlot(
        time: TimeOfDay(hour: 14, minute: 0),
        lesson: Lesson(
          subject: "اللغة الإنجليزية",
          level: "المتوسط",
          subjectClass: "الأول المتوسط",
          lessonType: "حضوري",
          studentCount: 4,
          progress: 0.6,
          price: "120",
          studentName: "محمد حسن",
        ),
      ),
      TimeSlot(time: TimeOfDay(hour: 16, minute: 30), lesson: null),
    ],
    4: [ // Tuesday
      TimeSlot(time: TimeOfDay(hour: 8, minute: 30), lesson: null),
      TimeSlot(time: TimeOfDay(hour: 10, minute: 0), lesson: null),
      TimeSlot(time: TimeOfDay(hour: 12, minute: 30), lesson: null),
      TimeSlot(time: TimeOfDay(hour: 15, minute: 0), lesson: null),
    ],
    5: [ // Wednesday
      TimeSlot(
        time: TimeOfDay(hour: 9, minute: 30),
        lesson: Lesson(
          subject: "الأحياء",
          level: "الثانوي",
          subjectClass: "الأول الثانوي",
          lessonType: "أونلاين",
          studentCount: 1,
          progress: 0.3,
          price: "160",
          studentName: "نور الدين",
        ),
      ),
      TimeSlot(time: TimeOfDay(hour: 11, minute: 30), lesson: null),
      TimeSlot(time: TimeOfDay(hour: 14, minute: 0), lesson: null),
    ],
    6: [ // Thursday
      TimeSlot(time: TimeOfDay(hour: 8, minute: 0), lesson: null),
      TimeSlot(time: TimeOfDay(hour: 10, minute: 30), lesson: null),
      TimeSlot(time: TimeOfDay(hour: 13, minute: 0), lesson: null),
      TimeSlot(time: TimeOfDay(hour: 15, minute: 30), lesson: null),
      TimeSlot(time: TimeOfDay(hour: 17, minute: 0), lesson: null),
    ],
    7: [ // Friday
      TimeSlot(time: TimeOfDay(hour: 14, minute: 0), lesson: null),
      TimeSlot(time: TimeOfDay(hour: 16, minute: 0), lesson: null),
      TimeSlot(time: TimeOfDay(hour: 18, minute: 0), lesson: null),
    ],
  };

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

  List<TimeSlot> get currentDaySchedule =>
      scheduleData[days[selectedDayIndex].id] ?? [];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Directionality(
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
    );
  }

  PreferredSizeWidget _buildAppBar(ThemeData theme) {
    final totalSlots = currentDaySchedule.length;
    final occupiedSlots = currentDaySchedule.where((slot) => slot.lesson != null).length;

    return AppBar(
      title: Text(
        "جدول المواعيد",
        style: TextStyle(
          fontWeight: FontWeight.w700,
          color: Colors.white,
        ),
      ),
      backgroundColor: theme.primaryColor,
      foregroundColor: Colors.white,
      elevation: 0,
      bottom: PreferredSize(
        preferredSize: Size.fromHeight(60),
        child: Container(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildStatCard("المجموع", totalSlots.toString(), Icons.schedule),
              _buildStatCard("محجوز", occupiedSlots.toString(), Icons.event_busy),
              _buildStatCard("متاح", (totalSlots - occupiedSlots).toString(), Icons.event_available),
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
          final daySchedule = scheduleData[day.id] ?? [];
          final hasLessons = daySchedule.any((slot) => slot.lesson != null);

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
                        color: isSelected ? theme.primaryColor : Colors.white70,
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
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          // Time header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  theme.primaryColor,
                  theme.primaryColor.withOpacity(0.8),
                ],
              ),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            ),
            child: Row(
              children: [
                Icon(Icons.access_time, color: Colors.white, size: 20),
                const SizedBox(width: 8),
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
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        lesson.lessonType == "أونلاين"
                            ? Icons.videocam
                            : Icons.location_on,
                        color: Colors.white,
                        size: 14,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        lesson.lessonType,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Lesson content
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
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
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "${lesson.level} - ${lesson.subjectClass}",
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.orange.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        "${lesson.price} ريال",
                        style: const TextStyle(
                          color: Colors.orange,
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Icon(Icons.person, size: 16, color: Colors.grey[600]),
                    const SizedBox(width: 6),
                    Text(
                      lesson.studentName,
                      style: TextStyle(
                        color: Colors.grey[700],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Icon(Icons.group, size: 16, color: Colors.grey[600]),
                    const SizedBox(width: 6),
                    Text(
                      "${lesson.studentCount} طالب",
                      style: TextStyle(color: Colors.grey[700]),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "التقدم",
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(height: 4),
                          LinearProgressIndicator(
                            value: lesson.progress,
                            backgroundColor: Colors.grey[200],
                            valueColor: AlwaysStoppedAnimation<Color>(
                              lesson.progress > 0.7
                                  ? Colors.green
                                  : lesson.progress > 0.4
                                      ? Colors.orange
                                      : Colors.red,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      "${(lesson.progress * 100).toInt()}%",
                      style: TextStyle(
                        color: Colors.grey[700],
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => _editLesson(slot),
                        icon: const Icon(Icons.edit, size: 16),
                        label: const Text("تعديل"),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: theme.primaryColor,
                          side: BorderSide(color: theme.primaryColor.withOpacity(0.5)),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => _cancelLesson(slot),
                        icon: const Icon(Icons.cancel, size: 16),
                        label: const Text("إلغاء"),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.red,
                          side: BorderSide(color: Colors.red.withOpacity(0.5)),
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
            child: Icon(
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
                Text(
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
                onPressed: () => _bookSlot(slot),
                icon: const Icon(Icons.add_circle_outline),
                color: theme.primaryColor,
                tooltip: "حجز موعد",
              ),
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
                  style: TextStyle(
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
    setState(() {
      final dayId = days[selectedDayIndex].id;
      if (scheduleData[dayId] == null) {
        scheduleData[dayId] = [];
      }
      scheduleData[dayId]!.add(TimeSlot(time: time, lesson: null));
      scheduleData[dayId]!.sort((a, b) => 
          a.time.hour * 60 + a.time.minute - (b.time.hour * 60 + b.time.minute));
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("تم إضافة الوقت ${time.format(context)} بنجاح"),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _removeSlot(TimeSlot slot) {
    setState(() {
      scheduleData[days[selectedDayIndex].id]?.remove(slot);
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("تم حذف الوقت ${slot.time.format(context)}"),
        backgroundColor: Colors.orange,
      ),
    );
  }

  void _bookSlot(TimeSlot slot) {
    // This would typically open a booking dialog
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("سيتم فتح نموذج الحجز للوقت ${slot.time.format(context)}"),
        backgroundColor: Theme.of(context).primaryColor,
      ),
    );
  }

  void _editLesson(TimeSlot slot) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("سيتم فتح نموذج تعديل الدرس"),
        backgroundColor: Theme.of(context).primaryColor,
      ),
    );
  }

  void _cancelLesson(TimeSlot slot) {
    showDialog(
      context: context,
      builder: (context) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          title: const Text("إلغاء الدرس"),
          content: const Text("هل أنت متأكد من إلغاء هذا الدرس؟"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("تراجع"),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  slot.lesson = null;
                });
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("تم إلغاء الدرس"),
                    backgroundColor: Colors.green,
                  ),
                );
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: const Text("إلغاء الدرس", style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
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

class TimeSlot {
  final TimeOfDay time;
  Lesson? lesson;

  TimeSlot({
    required this.time,
    this.lesson,
  });
}

class Lesson {
  final String subject;
  final String level;
  final String subjectClass;
  final String lessonType;
  final int studentCount;
  final double progress;
  final String price;
  final String studentName;

  Lesson({
    required this.subject,
    required this.level,
    required this.subjectClass,
    required this.lessonType,
    required this.studentCount,
    required this.progress,
    required this.price,
    required this.studentName,
  });
}