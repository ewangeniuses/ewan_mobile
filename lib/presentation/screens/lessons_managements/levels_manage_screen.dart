import 'package:flutter/material.dart';

// Data Models
class Subject {
  String id;
  String name;
  String? description;

  Subject({required this.id, required this.name, this.description});
}

class SchoolClass {
  String id;
  String name;
  List<Subject> subjects;

  SchoolClass({required this.id, required this.name, required this.subjects});
}

class EducationLevel {
  String id;
  String name;
  List<SchoolClass> classes;

  EducationLevel({required this.id, required this.name, required this.classes});
}

// Dummy Data
List<EducationLevel> levelsData = [
  EducationLevel(
    id: '1',
    name: 'المرحلة الابتدائية',
    classes: [
      SchoolClass(
        id: '1-1',
        name: 'الصف الرابع',
        subjects: [
          Subject(id: '1-1-1', name: 'رياضيات', description: 'الجبر والهندسة الأساسية'),
          Subject(id: '1-1-2', name: 'لغة عربية', description: 'القراءة والكتابة'),
          Subject(id: '1-1-3', name: 'علوم', description: 'علوم الطبيعة'),
        ],
      ),
      SchoolClass(
        id: '1-2',
        name: 'الصف الخامس',
        subjects: [
          Subject(id: '1-2-1', name: 'رياضيات'),
          Subject(id: '1-2-2', name: 'لغة عربية'),
          Subject(id: '1-2-3', name: 'علوم'),
          Subject(id: '1-2-4', name: 'لغة إنجليزية'),
        ],
      ),
    ],
  ),
  EducationLevel(
    id: '2',
    name: 'المرحلة المتوسطة',
    classes: [
      SchoolClass(
        id: '2-1',
        name: 'الصف الأول المتوسط',
        subjects: [
          Subject(id: '2-1-1', name: 'رياضيات'),
          Subject(id: '2-1-2', name: 'فيزياء'),
          Subject(id: '2-1-3', name: 'كيمياء'),
        ],
      ),
    ],
  ),
  EducationLevel(
    id: '3',
    name: 'المرحلة الثانوية',
    classes: [
      SchoolClass(
        id: '3-1',
        name: 'الصف الأول الثانوي',
        subjects: [
          Subject(id: '3-1-1', name: 'رياضيات متقدمة'),
          Subject(id: '3-1-2', name: 'فيزياء'),
          Subject(id: '3-1-3', name: 'كيمياء'),
          Subject(id: '3-1-4', name: 'أحياء'),
        ],
      ),
    ],
  ),
];

class LevelsManageScreen extends StatefulWidget {
  const LevelsManageScreen({super.key});

  @override
  State<LevelsManageScreen> createState() => _LevelsManageScreenState();
}

class _LevelsManageScreenState extends State<LevelsManageScreen> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text(
          "إدارة المراحل الدراسية",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: theme.primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: levelsData.isEmpty
          ? _buildEmptyState(theme)
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: levelsData.length,
              itemBuilder: (context, index) {
                final level = levelsData[index];
                return _LevelCard(
                  level: level,
                  onTap: () => _navigateToClasses(level),
                  onEdit: () => _editLevel(level),
                  onDelete: () => _deleteLevel(level),
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addLevel,
        backgroundColor: theme.primaryColor,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add_rounded),
        label: const Text("إضافة مرحلة دراسية"),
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
              Icons.school_outlined,
              size: 60,
              color: theme.primaryColor,
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            "لا توجد مراحل دراسية",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1E293B),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "ابدأ بإضافة مرحلة دراسية جديدة",
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }

  void _navigateToClasses(EducationLevel level) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ClassesManageScreen(level: level),
      ),
    ).then((_) => setState(() {}));
  }

  void _addLevel() {
    showDialog(
      context: context,
      builder: (context) => _LevelFormDialog(
        onSave: (name) {
          setState(() {
            levelsData.add(EducationLevel(
              id: DateTime.now().millisecondsSinceEpoch.toString(),
              name: name,
              classes: [],
            ));
          });
        },
      ),
    );
  }

  void _editLevel(EducationLevel level) {
    showDialog(
      context: context,
      builder: (context) => _LevelFormDialog(
        initialName: level.name,
        onSave: (name) {
          setState(() {
            level.name = name;
          });
        },
      ),
    );
  }

  void _deleteLevel(EducationLevel level) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('تأكيد الحذف'),
        content: Text('هل أنت متأكد من حذف "${level.name}"؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('إلغاء', style: TextStyle(color: Colors.grey.shade600)),
          ),
          TextButton(
            onPressed: () {
              setState(() => levelsData.remove(level));
              Navigator.pop(context);
            },
            child: const Text('حذف', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}

// Level Card Widget
class _LevelCard extends StatelessWidget {
  final EducationLevel level;
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _LevelCard({
    required this.level,
    required this.onTap,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final classCount = level.classes.length;
    final subjectCount = level.classes.fold(0, (sum, c) => sum + c.subjects.length);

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
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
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
                          "$classCount صف • $subjectCount مادة",
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  PopupMenuButton(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    itemBuilder: (context) => [
                      PopupMenuItem(
                        onTap: onEdit,
                        child: const Row(
                          children: [
                            Icon(Icons.edit_outlined, size: 20),
                            SizedBox(width: 12),
                            Text('تعديل'),
                          ],
                        ),
                      ),
                      PopupMenuItem(
                        onTap: onDelete,
                        child: const Row(
                          children: [
                            Icon(Icons.delete_outline, size: 20, color: Colors.red),
                            SizedBox(width: 12),
                            Text('حذف', style: TextStyle(color: Colors.red)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              if (classCount > 0) ...[
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: level.classes.take(3).map((schoolClass) {
                    return Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: theme.primaryColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        schoolClass.name,
                        style: TextStyle(
                          fontSize: 12,
                          color: theme.primaryColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

// Level Form Dialog
class _LevelFormDialog extends StatefulWidget {
  final String? initialName;
  final Function(String) onSave;

  const _LevelFormDialog({this.initialName, required this.onSave});

  @override
  State<_LevelFormDialog> createState() => _LevelFormDialogState();
}

class _LevelFormDialogState extends State<_LevelFormDialog> {
  late TextEditingController _nameController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.initialName);
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Text(widget.initialName == null ? 'إضافة مرحلة دراسية' : 'تعديل المرحلة'),
      content: TextField(
        controller: _nameController,
        decoration: const InputDecoration(
          labelText: 'اسم المرحلة',
          hintText: 'مثال: المرحلة الابتدائية',
          border: OutlineInputBorder(),
        ),
        textAlign: TextAlign.right,
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text('إلغاء', style: TextStyle(color: Colors.grey.shade600)),
        ),
        ElevatedButton(
          onPressed: () {
            if (_nameController.text.trim().isNotEmpty) {
              widget.onSave(_nameController.text.trim());
              Navigator.pop(context);
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Theme.of(context).primaryColor,
            foregroundColor: Colors.white,
          ),
          child: const Text('حفظ'),
        ),
      ],
    );
  }
}

// Classes Management Screen
class ClassesManageScreen extends StatefulWidget {
  final EducationLevel level;

  const ClassesManageScreen({super.key, required this.level});

  @override
  State<ClassesManageScreen> createState() => _ClassesManageScreenState();
}

class _ClassesManageScreenState extends State<ClassesManageScreen> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: Text(
          widget.level.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: theme.primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: widget.level.classes.isEmpty
          ? _buildEmptyState(theme)
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: widget.level.classes.length,
              itemBuilder: (context, index) {
                final schoolClass = widget.level.classes[index];
                return _ClassCard(
                  schoolClass: schoolClass,
                  onTap: () => _navigateToSubjects(schoolClass),
                  onEdit: () => _editClass(schoolClass),
                  onDelete: () => _deleteClass(schoolClass),
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addClass,
        backgroundColor: theme.primaryColor,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add_rounded),
        label: const Text("إضافة صف"),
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
              Icons.class_outlined,
              size: 60,
              color: theme.primaryColor,
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            "لا توجد صفوف",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1E293B),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "ابدأ بإضافة صف دراسي جديد",
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }

  void _navigateToSubjects(SchoolClass schoolClass) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SubjectsManageScreen(schoolClass: schoolClass),
      ),
    ).then((_) => setState(() {}));
  }

  void _addClass() {
    showDialog(
      context: context,
      builder: (context) => _ClassFormDialog(
        onSave: (name) {
          setState(() {
            widget.level.classes.add(SchoolClass(
              id: DateTime.now().millisecondsSinceEpoch.toString(),
              name: name,
              subjects: [],
            ));
          });
        },
      ),
    );
  }

  void _editClass(SchoolClass schoolClass) {
    showDialog(
      context: context,
      builder: (context) => _ClassFormDialog(
        initialName: schoolClass.name,
        onSave: (name) {
          setState(() {
            schoolClass.name = name;
          });
        },
      ),
    );
  }

  void _deleteClass(SchoolClass schoolClass) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('تأكيد الحذف'),
        content: Text('هل أنت متأكد من حذف "${schoolClass.name}"؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('إلغاء', style: TextStyle(color: Colors.grey.shade600)),
          ),
          TextButton(
            onPressed: () {
              setState(() => widget.level.classes.remove(schoolClass));
              Navigator.pop(context);
            },
            child: const Text('حذف', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}

// Class Card Widget
class _ClassCard extends StatelessWidget {
  final SchoolClass schoolClass;
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _ClassCard({
    required this.schoolClass,
    required this.onTap,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final subjectCount = schoolClass.subjects.length;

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
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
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
                          "$subjectCount مادة دراسية",
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  PopupMenuButton(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    itemBuilder: (context) => [
                      PopupMenuItem(
                        onTap: onEdit,
                        child: const Row(
                          children: [
                            Icon(Icons.edit_outlined, size: 20),
                            SizedBox(width: 12),
                            Text('تعديل'),
                          ],
                        ),
                      ),
                      PopupMenuItem(
                        onTap: onDelete,
                        child: const Row(
                          children: [
                            Icon(Icons.delete_outline, size: 20, color: Colors.red),
                            SizedBox(width: 12),
                            Text('حذف', style: TextStyle(color: Colors.red)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              if (subjectCount > 0) ...[
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: schoolClass.subjects.take(4).map((subject) {
                    return Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.blue.shade50,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.blue.shade200),
                      ),
                      child: Text(
                        subject.name,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.blue.shade700,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

// Class Form Dialog
class _ClassFormDialog extends StatefulWidget {
  final String? initialName;
  final Function(String) onSave;

  const _ClassFormDialog({this.initialName, required this.onSave});

  @override
  State<_ClassFormDialog> createState() => _ClassFormDialogState();
}

class _ClassFormDialogState extends State<_ClassFormDialog> {
  late TextEditingController _nameController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.initialName);
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Text(widget.initialName == null ? 'إضافة صف دراسي' : 'تعديل الصف'),
      content: TextField(
        controller: _nameController,
        decoration: const InputDecoration(
          labelText: 'اسم الصف',
          hintText: 'مثال: الصف الأول',
          border: OutlineInputBorder(),
        ),
        textAlign: TextAlign.right,
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text('إلغاء', style: TextStyle(color: Colors.grey.shade600)),
        ),
        ElevatedButton(
          onPressed: () {
            if (_nameController.text.trim().isNotEmpty) {
              widget.onSave(_nameController.text.trim());
              Navigator.pop(context);
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Theme.of(context).primaryColor,
            foregroundColor: Colors.white,
          ),
          child: const Text('حفظ'),
        ),
      ],
    );
  }
}

// Subjects Management Screen
class SubjectsManageScreen extends StatefulWidget {
  final SchoolClass schoolClass;

  const SubjectsManageScreen({super.key, required this.schoolClass});

  @override
  State<SubjectsManageScreen> createState() => _SubjectsManageScreenState();
}

class _SubjectsManageScreenState extends State<SubjectsManageScreen> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: Text(
          widget.schoolClass.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: theme.primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: widget.schoolClass.subjects.isEmpty
          ? _buildEmptyState(theme)
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: widget.schoolClass.subjects.length,
              itemBuilder: (context, index) {
                final subject = widget.schoolClass.subjects[index];
                return _SubjectCard(
                  subject: subject,
                  onEdit: () => _editSubject(subject),
                  onDelete: () => _deleteSubject(subject),
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addSubject,
        backgroundColor: theme.primaryColor,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add_rounded),
        label: const Text("إضافة مادة"),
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

  void _addSubject() {
    showDialog(
      context: context,
      builder: (context) => _SubjectFormDialog(
        onSave: (name, description) {
          setState(() {
            widget.schoolClass.subjects.add(Subject(
              id: DateTime.now().millisecondsSinceEpoch.toString(),
              name: name,
              description: description,
            ));
          });
        },
      ),
    );
  }

  void _editSubject(Subject subject) {
    showDialog(
      context: context,
      builder: (context) => _SubjectFormDialog(
        initialName: subject.name,
        initialDescription: subject.description,
        onSave: (name, description) {
          setState(() {
            subject.name = name;
            subject.description = description;
          });
        },
      ),
    );
  }

  void _deleteSubject(Subject subject) {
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
              setState(() => widget.schoolClass.subjects.remove(subject));
              Navigator.pop(context);
            },
            child: const Text('حذف', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}

// Subject Card Widget
class _SubjectCard extends StatelessWidget {
  final Subject subject;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _SubjectCard({
    required this.subject,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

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
                    subject.name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1E293B),
                    ),
                  ),
                  if (subject.description != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      subject.description!,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey.shade600,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ],
              ),
            ),
            PopupMenuButton(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              itemBuilder: (context) => [
                PopupMenuItem(
                  onTap: onEdit,
                  child: const Row(
                    children: [
                      Icon(Icons.edit_outlined, size: 20),
                      SizedBox(width: 12),
                      Text('تعديل'),
                    ],
                  ),
                ),
                PopupMenuItem(
                  onTap: onDelete,
                  child: const Row(
                    children: [
                      Icon(Icons.delete_outline, size: 20, color: Colors.red),
                      SizedBox(width: 12),
                      Text('حذف', style: TextStyle(color: Colors.red)),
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

// Subject Form Dialog
class _SubjectFormDialog extends StatefulWidget {
  final String? initialName;
  final String? initialDescription;
  final Function(String, String?) onSave;

  const _SubjectFormDialog({
    this.initialName,
    this.initialDescription,
    required this.onSave,
  });

  @override
  State<_SubjectFormDialog> createState() => _SubjectFormDialogState();
}

class _SubjectFormDialogState extends State<_SubjectFormDialog> {
  late TextEditingController _nameController;
  late TextEditingController _descriptionController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.initialName);
    _descriptionController = TextEditingController(text: widget.initialDescription);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Text(widget.initialName == null ? 'إضافة مادة دراسية' : 'تعديل المادة'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'اسم المادة',
                hintText: 'مثال: رياضيات',
                border: OutlineInputBorder(),
              ),
              textAlign: TextAlign.right,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _descriptionController,
              decoration: const InputDecoration(
                labelText: 'الوصف (اختياري)',
                hintText: 'وصف المادة الدراسية',
                border: OutlineInputBorder(),
              ),
              textAlign: TextAlign.right,
              maxLines: 3,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text('إلغاء', style: TextStyle(color: Colors.grey.shade600)),
        ),
        ElevatedButton(
          onPressed: () {
            if (_nameController.text.trim().isNotEmpty) {
              widget.onSave(
                _nameController.text.trim(),
                _descriptionController.text.trim().isEmpty
                    ? null
                    : _descriptionController.text.trim(),
              );
              Navigator.pop(context);
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Theme.of(context).primaryColor,
            foregroundColor: Colors.white,
          ),
          child: const Text('حفظ'),
        ),
      ],
    );
  }
}