import 'package:ewan_mobile_app/data/models/subject_model.dart';
import 'package:ewan_mobile_app/presentation/state/subjects_provider.dart';
import 'package:ewan_mobile_app/presentation/widgets/subject_shimmer_widget.dart';
import 'package:ewan_mobile_app/presentation/widgets/subjects_manage_summer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';



class SchoolClass {
  int id;
  String name;
  int levelId;
  List<SubjectTemplate> availableSubjects;

  SchoolClass({
    required this.id,
    required this.name,
    required this.levelId,
    required this.availableSubjects,
  });
}

class EducationLevel {
  int id;
  String name;

  EducationLevel({required this.id, required this.name});
}

class SubjectTemplate {
  int id;
  String name;


  SubjectTemplate({
    required this.id,
    required this.name,

  });
}

// Dummy Data
List<EducationLevel> levelsData = [
  EducationLevel(id: 1, name: 'المرحلة الابتدائية'),
  EducationLevel(id: 2, name: 'المرحلة المتوسطة'),
  EducationLevel(id: 3, name: 'المرحلة الثانوية'),
];

List<SchoolClass> classesData = [
  SchoolClass(
    id: 1,
    name: 'الصف الرابع',
    levelId: 1,
    availableSubjects: [
      SubjectTemplate(id: 1, name: 'رياضيات'),
      SubjectTemplate(id: 2, name: 'لغة عربية',),
      SubjectTemplate(id: 3, name: 'علوم'),
      SubjectTemplate(id: 4, name: 'لغة إنجليزية'),
      SubjectTemplate(id: 5, name: 'تربية إسلامية'),
      SubjectTemplate(id: 6, name: 'تاريخ'),
    ],
  ),
  SchoolClass(
    id: 2,
    name: 'الصف الخامس',
    levelId: 1,
    availableSubjects: [
      SubjectTemplate(id: 7, name: 'رياضيات'),
      SubjectTemplate(id: 8, name: 'لغة عربية'),
      SubjectTemplate(id: 9, name: 'علوم'),
      SubjectTemplate(id: 10, name: 'لغة إنجليزية'),
      SubjectTemplate(id: 11, name: 'تربية إسلامية'),
      SubjectTemplate(id: 12, name: 'جغرافيا'),
    ],
  ),
  SchoolClass(
    id: 3,
    name: 'الصف الأول ',
    levelId: 2,
    availableSubjects: [
      SubjectTemplate(id: 13, name: 'رياضيات'),
      SubjectTemplate(id: 14, name: 'فيزياء'),
      SubjectTemplate(id: 15, name: 'كيمياء'),
      SubjectTemplate(id: 16, name: 'أحياء'),
      SubjectTemplate(id: 17, name: 'لغة عربية'),
      SubjectTemplate(id: 18, name: 'لغة إنجليزية'),
    ],
  ),
  SchoolClass(
    id: 4,
    name: 'الصف الأول ',
    levelId: 3,
    availableSubjects: [
      SubjectTemplate(id: 19, name: 'رياضيات متقدمة'),
      SubjectTemplate(id: 20, name: 'فيزياء'),
      SubjectTemplate(id: 21, name: 'كيمياء'),
      SubjectTemplate(id: 22, name: 'أحياء'),
      SubjectTemplate(id: 23, name: 'لغة عربية'),
      SubjectTemplate(id: 24, name: 'لغة إنجليزية'),
      SubjectTemplate(id: 25, name: 'حاسوب'),
    ],
  ),
];


class SubjectsManageScreen extends ConsumerStatefulWidget {
  const SubjectsManageScreen({super.key});

  @override
  ConsumerState<SubjectsManageScreen> createState() => _SubjectsManageScreenState();
}

class _SubjectsManageScreenState extends ConsumerState<SubjectsManageScreen> {
  int? selectedLevelId;
  int? selectedClassId;

  List<SubjectModel> get filteredSubjects {
    final SubjectState = ref.watch(subjectsProvider).value ?? [];
    return SubjectState.where((subject) {
      if (selectedLevelId != null && subject.levelId != selectedLevelId) {
        return false;
      }
      if (selectedClassId != null && subject.classId != selectedClassId) {
        return false;
      }
      return true;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
   final SubjectState = ref.watch(subjectsProvider).value ?? [];
   final subjectS = ref.watch(subjectsProvider);

    return subjectS.when(data: (data) {
      return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: () {
              // Implement save functionality here
              print("Saved subjects: ${SubjectState.map((s) => s.id).toList()}");
              ref.read(subjectsProvider.notifier).updateSubject().then((_) {

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("تم حفظ التغييرات"),
                ),
              );
              });
            },
            tooltip: 'حفظ',
          ),
        ],
        title: const Text(
          "إدارة المواد الدراسية",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: theme.primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          _buildFilters(theme),
          Expanded(
            child: filteredSubjects.isEmpty
                ? _buildEmptyState(theme)
          
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: filteredSubjects.length,
                    itemBuilder: (context, index) {
                      final subject = filteredSubjects[index];
                      return _SubjectCard(
                        subject: subject,
                        onDelete: () => _deleteSubject(subject),
                      );
                    },
                  ),
          ),
          
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addSubject,
        backgroundColor: theme.primaryColor,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add_rounded),
        label: const Text("إضافة مادة"),
      ),
    );
     }, 
     error: (err, stack) {
      return Scaffold(
        body: Center(
          child: Text('Error: $err'),
        ),
      );
     },
     loading: () => SubjectManageShimmer()
     );
  }

  Widget _buildFilters(ThemeData theme) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'تصفية حسب:',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1E293B),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _FilterChip(
                  label: selectedLevelId == null
                      ? 'المرحلة الدراسية'
                      : levelsData.firstWhere((l) => l.id == selectedLevelId).name,
                  isSelected: selectedLevelId != null,
                  icon: Icons.school_outlined,
                  onTap: () => _showLevelFilter(),
                  onClear: selectedLevelId != null
                      ? () {
                          setState(() {
                            selectedLevelId = null;
                            selectedClassId = null;
                          });
                        }
                      : null,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _FilterChip(
                  label: selectedClassId == null
                      ? 'الصف الدراسي'
                      : classesData.firstWhere((c) => c.id == selectedClassId).name,
                  isSelected: selectedClassId != null,
                  icon: Icons.class_outlined,
                  onTap: () => _showClassFilter(),
                  onClear: selectedClassId != null
                      ? () {
                          setState(() {
                            selectedClassId = null;
                          });
                        }
                      : null,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(ThemeData theme) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: theme.primaryColor.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.book_outlined,
              size: 60,
              color: theme.primaryColor,
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            "لا توجد مواد دراسية",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1E293B),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "ابدأ بإضافة مادة دراسية جديدة",
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }

  void _showLevelFilter() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'اختر المرحلة الدراسية',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            ...levelsData.map((level) {
              final isSelected = selectedLevelId == level.id;
              return ListTile(
                leading: Icon(
                  isSelected ? Icons.radio_button_checked : Icons.radio_button_off,
                  color: isSelected ? Theme.of(context).primaryColor : Colors.grey,
                ),
                title: Text(level.name),
                onTap: () {
                  setState(() {
                    selectedLevelId = level.id;
                    selectedClassId = null;
                  });
                  Navigator.pop(context);
                },
              );
            }).toList(),
          ],
        ),
      ),
    );
  }

  void _showClassFilter() {
    final availableClasses = selectedLevelId == null
        ? classesData
        : classesData.where((c) => c.levelId == selectedLevelId).toList();

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'اختر الصف الدراسي',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            if (availableClasses.isEmpty)
              const Padding(
                padding: EdgeInsets.all(16),
                child: Center(
                  child: Text('اختر المرحلة الدراسية أولاً'),
                ),
              )
            else
              ...availableClasses.map((schoolClass) {
                final isSelected = selectedClassId == schoolClass.id;
                return ListTile(
                  leading: Icon(
                    isSelected ? Icons.radio_button_checked : Icons.radio_button_off,
                    color: isSelected ? Theme.of(context).primaryColor : Colors.grey,
                  ),
                  title: Text(schoolClass.name),
                  onTap: () {
                    setState(() {
                      selectedClassId = schoolClass.id;
                    });
                    Navigator.pop(context);
                  },
                );
              }).toList(),
          ],
        ),
      ),
    );
  }

  void _addSubject() {
     final SubjectState = ref.watch(subjectsProvider).value ?? [];
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => _SelectSubjectFlow(
          onSubjectSelected: (levelId, classId, subjectTemplate) {
            setState(() {
              SubjectState.add(SubjectModel(
                id: subjectTemplate.id,
                name: subjectTemplate.name,
              
                levelId: levelId,
                classId: classId,
              ));
            });
          },
        ),
      ),
    );
  }

  void _deleteSubject(SubjectModel subject) {
     final SubjectState = ref.watch(subjectsProvider).value ?? [];
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('تأكيد الحذف'),
        content: Text('هل أنت متأكد من حذف مادة "${subject.name}"؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('إلغاء', style: TextStyle(color: Colors.grey.shade600)),
          ),
          TextButton(
            onPressed: () {
              setState(() => SubjectState.remove(subject));
              Navigator.pop(context);
            },
            child: const Text('حذف', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}

// Filter Chip Widget
class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final IconData icon;
  final VoidCallback onTap;
  final VoidCallback? onClear;

  const _FilterChip({
    required this.label,
    required this.isSelected,
    required this.icon,
    required this.onTap,
    this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected
              ? theme.primaryColor.withOpacity(0.1)
              : Colors.grey.shade100,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? theme.primaryColor : Colors.grey.shade300,
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 18,
              color: isSelected ? theme.primaryColor : Colors.grey.shade600,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                  color: isSelected ? theme.primaryColor : Colors.grey.shade700,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (onClear != null)
              GestureDetector(
                onTap: onClear,
                child: Icon(
                  Icons.close_rounded,
                  size: 16,
                  color: theme.primaryColor,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// Subject Card Widget
class _SubjectCard extends StatelessWidget {
  final SubjectModel subject;
  final VoidCallback onDelete;

  const _SubjectCard({
    required this.subject,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final level = levelsData.firstWhere((l) => l.id == subject.levelId);
    final schoolClass = classesData.firstWhere((c) => c.id == subject.classId);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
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
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.menu_book_rounded,
                    color: Colors.blue.shade600,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        subject.name,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1E293B),
                        ),
                      ),
                      const SizedBox(height: 4),
                   
                    ],
                  ),
                ),
                IconButton(
                  onPressed: onDelete,
                  icon: const Icon(
                    Icons.delete_outline,
                    color: Colors.red,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: theme.primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.school_rounded,
                        size: 14,
                        color: theme.primaryColor,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        level.name,
                        style: TextStyle(
                          fontSize: 12,
                          color: theme.primaryColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.blue.shade200),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.class_rounded,
                        size: 14,
                        color: Colors.blue.shade700,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        schoolClass.name,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.blue.shade700,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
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

// Select Subject Flow - Step-by-step selection
class _SelectSubjectFlow extends StatefulWidget {
  final Function(int levelId, int classId, SubjectTemplate subject) onSubjectSelected;

  const _SelectSubjectFlow({required this.onSubjectSelected});

  @override
  State<_SelectSubjectFlow> createState() => _SelectSubjectFlowState();
}

class _SelectSubjectFlowState extends State<_SelectSubjectFlow> {
  int _currentStep = 0;
  int? _selectedLevelId;
  int? _selectedClassId;

  List<SchoolClass> get availableClasses {
    if (_selectedLevelId == null) return [];
    return classesData.where((c) => c.levelId == _selectedLevelId).toList();
  }

  List<SubjectTemplate> get availableSubjects {
    if (_selectedClassId == null) return [];
    final schoolClass = classesData.firstWhere((c) => c.id == _selectedClassId);
    return schoolClass.availableSubjects;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text(
          "إضافة مادة دراسية",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: theme.primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          _buildStepIndicator(theme),
          Expanded(
            child: _buildCurrentStep(theme),
          ),
        ],
      ),
    );
  }

  Widget _buildStepIndicator(ThemeData theme) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
      child: Row(
        children: [
          _buildStepCircle(1, 'المرحلة', _currentStep >= 0, theme),
          Expanded(child: _buildStepLine(_currentStep >= 1, theme)),
          _buildStepCircle(2, 'الصف', _currentStep >= 1, theme),
          Expanded(child: _buildStepLine(_currentStep >= 2, theme)),
          _buildStepCircle(3, 'المادة', _currentStep >= 2, theme),
        ],
      ),
    );
  }

  Widget _buildStepCircle(int step, String label, bool isActive, ThemeData theme) {
    return Column(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: isActive ? theme.primaryColor : Colors.grey.shade300,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              '$step',
              style: TextStyle(
                color: isActive ? Colors.white : Colors.grey.shade600,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
            color: isActive ? theme.primaryColor : Colors.grey.shade600,
          ),
        ),
      ],
    );
  }

  Widget _buildStepLine(bool isActive, ThemeData theme) {
    return Container(
      height: 2,
      margin: const EdgeInsets.only(bottom: 28),
      color: isActive ? theme.primaryColor : Colors.grey.shade300,
    );
  }

  Widget _buildCurrentStep(ThemeData theme) {
    switch (_currentStep) {
      case 0:
        return _buildLevelSelection(theme);
      case 1:
        return _buildClassSelection(theme);
      case 2:
        return _buildSubjectSelection(theme);
      default:
        return const SizedBox();
    }
  }

  Widget _buildLevelSelection(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.all(16),
          child: Text(
            'اختر المرحلة الدراسية',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1E293B),
            ),
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: levelsData.length,
            itemBuilder: (context, index) {
              final level = levelsData[index];
              final classCount = classesData.where((c) => c.levelId == level.id).length;
              
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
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
                  onTap: () {
                    setState(() {
                      _selectedLevelId = level.id;
                      _currentStep = 1;
                    });
                  },
                  borderRadius: BorderRadius.circular(16),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: theme.primaryColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            Icons.school_rounded,
                            color: theme.primaryColor,
                            size: 28,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                level.name,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF1E293B),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '$classCount صف دراسي',
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          Icons.arrow_forward_ios_rounded,
                          size: 20,
                          color: Colors.grey.shade400,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildClassSelection(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.all(16),
          child: Text(
            'اختر الصف الدراسي',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1E293B),
            ),
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: availableClasses.length,
            itemBuilder: (context, index) {
              final schoolClass = availableClasses[index];
              final subjectCount = schoolClass.availableSubjects.length;
              
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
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
                  onTap: () {
                    setState(() {
                      _selectedClassId = schoolClass.id;
                      _currentStep = 2;
                    });
                  },
                  borderRadius: BorderRadius.circular(16),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: theme.primaryColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            Icons.class_rounded,
                            color: theme.primaryColor,
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                schoolClass.name,
                                style: const TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF1E293B),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '$subjectCount مادة دراسية',
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          Icons.arrow_forward_ios_rounded,
                          size: 20,
                          color: Colors.grey.shade400,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSubjectSelection(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.all(16),
          child: Text(
            'اختر المادة الدراسية',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1E293B),
            ),
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: availableSubjects.length,
            itemBuilder: (context, index) {
              final subjectTemplate = availableSubjects[index];
              
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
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
                  onTap: () {
                    widget.onSubjectSelected(
                      _selectedLevelId!,
                      _selectedClassId!,
                      subjectTemplate,
                    );
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('تمت إضافة "${subjectTemplate.name}" بنجاح'),
                        backgroundColor: Colors.green,
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    );
                  },
                  borderRadius: BorderRadius.circular(16),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.blue.shade50,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            Icons.menu_book_rounded,
                            color: Colors.blue.shade600,
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                subjectTemplate.name,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF1E293B),
                                ),
                              ),
                           
                            ],
                          ),
                        ),
                        Icon(
                          Icons.add_circle_outline,
                          size: 24,
                          color: theme.primaryColor,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}