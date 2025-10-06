import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class OrderBottomSheet extends StatefulWidget {
  final VoidCallback? onOrderPlaced;

  const OrderBottomSheet({
    super.key,
    this.onOrderPlaced,
  });

  @override
  State<OrderBottomSheet> createState() => _OrderBottomSheetState();
}

class _OrderBottomSheetState extends State<OrderBottomSheet>
    with TickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _hoursController = TextEditingController(text: '1');
  final _descriptionController = TextEditingController();
  final _dateController = TextEditingController();
  final _priceController = TextEditingController();
  
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;
  SessionType _selectedType = SessionType.online;
  Priority _selectedPriority = Priority.normal;
  EducationLevel? _selectedLevel;
  String? _selectedClass;
  String? _selectedSubject;
  bool _isLoading = false;

  late AnimationController _animationController;
  late Animation<double> _slideAnimation;
  late Animation<double> _fadeAnimation;

  // Education data
  final Map<EducationLevel, List<String>> _classData = {
    EducationLevel.primary: ['الصف الأول', 'الصف الثاني', 'الصف الثالث', 'الصف الرابع', 'الصف الخامس', 'الصف السادس'],
    EducationLevel.middle: ['الصف السابع', 'الصف الثامن', 'الصف التاسع'],
    EducationLevel.secondary: ['الصف العاشر', 'الصف الحادي عشر', 'الصف الثاني عشر'],
    EducationLevel.university: ['السنة الأولى', 'السنة الثانية', 'السنة الثالثة', 'السنة الرابعة', 'الماجستير', 'الدكتوراه'],
  };

  final List<String> _subjects = [
    'الرياضيات', 'الفيزياء', 'الكيمياء', 'الأحياء', 'اللغة العربية', 
    'اللغة الإنجليزية', 'التاريخ', 'الجغرافيا', 'الحاسوب', 'الفنون'
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    
    _slideAnimation = Tween<double>(
      begin: 1.0,
      end: 0.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutCubic,
    ));
    
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOut,
    ));
    
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _hoursController.dispose();
    _descriptionController.dispose();
    _dateController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  double get _totalPrice {
    final hours = double.tryParse(_hoursController.text) ?? 0;
    final rate = double.tryParse(_priceController.text) ?? 0;
    return hours * rate;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.of(context).size;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: AnimatedBuilder(
        animation: _animationController,
        builder: (context, child) {
          return Transform.translate(
            offset: Offset(0, _slideAnimation.value * size.height * 0.3),
            child: Opacity(
              opacity: _fadeAnimation.value,
              child: Container(
                height: size.height * 0.9,
                decoration: BoxDecoration(
                  color: theme.scaffoldBackgroundColor,
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 20,
                      offset: const Offset(0, -5),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    _buildHeader(context),
                    Expanded(
                      child: _buildContent(context),
                    ),
                    _buildFooter(context),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.primaryColor.withOpacity(0.1),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey.withOpacity(0.3),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: theme.primaryColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.school_outlined,
                  color: Colors.white,
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'طلب جلسة تدريس',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: theme.primaryColor,
                      ),
                    ),
                    Text(
                      'احجز جلسة تدريس خصوصية',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(
                  Icons.close_rounded,
                  color: Colors.grey,
                ),
                style: IconButton.styleFrom(
                  backgroundColor: Colors.white.withOpacity(0.8),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildEducationSection(context),
            const SizedBox(height: 24),
          
            _buildDateTimeSection(context),
            const SizedBox(height: 24),
            _buildDurationAndPriceSection(context),
            const SizedBox(height: 24),
            _buildPrioritySection(context),
            const SizedBox(height: 24),
            _buildDescriptionSection(context),
            const SizedBox(height: 24),
            _buildPricingSummary(context),
          ],
        ),
      ),
    );
  }

  Widget _buildEducationSection(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'التفاصيل الأكاديمية',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: theme.primaryColor,
          ),
        ),
        const SizedBox(height: 16),
        // Level Selection
        _buildDropdownField(
          label: 'المرحلة التعليمية',
          hint: 'اختر المرحلة التعليمية',
          icon: Icons.school_outlined,
          value: _selectedLevel?.arabicName,
          items: EducationLevel.values.map((level) => 
            DropdownMenuItem(
              value: level.arabicName,
              child: Text(level.arabicName),
            ),
          ).toList(),
          onChanged: (value) {
            setState(() {
              _selectedLevel = EducationLevel.values.firstWhere(
                (level) => level.arabicName == value,
              );
              _selectedClass = null;
            });
          },
          validator: (value) => value == null ? 'يرجى اختيار المرحلة التعليمية' : null,
        ),
        const SizedBox(height: 16),
        // Class Selection
        _buildDropdownField(
          label: 'الصف الدراسي',
          hint: 'اختر الصف الدراسي',
          icon: Icons.class_outlined,
          value: _selectedClass,
          items: _selectedLevel != null 
              ? _classData[_selectedLevel!]!.map((className) =>
                  DropdownMenuItem(
                    value: className,
                    child: Text(className),
                  ),
                ).toList()
              : [],
          onChanged: (value) {
            setState(() {
              _selectedClass = value;
            });
          },
          validator: (value) => value == null ? 'يرجى اختيار الصف الدراسي' : null,
        ),
        const SizedBox(height: 16),
        // Subject Selection
        _buildDropdownField(
          label: 'المادة الدراسية',
          hint: 'اختر المادة الدراسية',
          icon: Icons.book_outlined,
          value: _selectedSubject,
          items: _subjects.map((subject) =>
            DropdownMenuItem(
              value: subject,
              child: Text(subject),
            ),
          ).toList(),
          onChanged: (value) {
            setState(() {
              _selectedSubject = value;
            });
          },
          validator: (value) => value == null ? 'يرجى اختيار المادة الدراسية' : null,
        ),
      ],
    );
  }

  Widget _buildSessionTypeSection(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'نوع الجلسة',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: theme.primaryColor,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _buildSessionTypeCard(
                context,
                SessionType.online,
                Icons.videocam_outlined,
                'أونلاين',
                'جلسة عبر الفيديو',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildSessionTypeCard(
                context,
                SessionType.inPerson,
                Icons.location_on_outlined,
                'حضوري',
                'لقاء وجهاً لوجه',
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSessionTypeCard(
    BuildContext context,
    SessionType type,
    IconData icon,
    String title,
    String subtitle,
  ) {
    final theme = Theme.of(context);
    final isSelected = _selectedType == type;

    return GestureDetector(
      onTap: () => setState(() => _selectedType = type),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected 
              ? theme.primaryColor.withOpacity(0.1)
              : Colors.white,
          border: Border.all(
            color: isSelected 
                ? theme.primaryColor 
                : Colors.grey.withOpacity(0.3),
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: isSelected 
                  ? theme.primaryColor 
                  : Colors.grey[600],
              size: 28,
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: theme.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w600,
                color: isSelected 
                    ? theme.primaryColor 
                    : Colors.black87,
              ),
            ),
            Text(
              subtitle,
              style: theme.textTheme.bodySmall?.copyWith(
                color: Colors.grey[600],
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDateTimeSection(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'التاريخ والوقت',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: theme.primaryColor,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _buildInputField(
                controller: _dateController,
                label: 'التاريخ',
                hint: 'اختر التاريخ',
                icon: Icons.calendar_today_outlined,
                readOnly: true,
                onTap: () => _selectDate(context),
                validator: (value) => value == null || value.isEmpty ? 'يرجى اختيار التاريخ' : null,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildInputField(
                controller: TextEditingController(
                  text: _selectedTime?.format(context) ?? '',
                ),
                label: 'الوقت',
                hint: 'اختر الوقت',
                icon: Icons.access_time_outlined,
                readOnly: true,
                onTap: () => _selectTime(context),
                validator: (value) => value == null || value.isEmpty ? 'يرجى اختيار الوقت' : null,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDurationAndPriceSection(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'المدة والسعر',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: theme.primaryColor,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _buildInputField(
                controller: _hoursController,
                label: 'عدد الساعات',
                hint: 'أدخل عدد الساعات',
                icon: Icons.schedule_outlined,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*'))],
                onChanged: (value) => setState(() {}),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'عدد الساعات مطلوب';
                  final hours = double.tryParse(value);
                  if (hours == null || hours <= 0) return 'عدد الساعات غير صحيح';
                  return null;
                },
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildInputField(
                controller: _priceController,
                label: 'السعر للساعة',
                hint: 'أدخل السعر المقترح',
                icon: Icons.attach_money_outlined,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                onChanged: (value) => setState(() {}),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'السعر مطلوب';
                  final price = double.tryParse(value);
                  if (price == null || price <= 0) return 'السعر غير صحيح';
                  return null;
                },
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildPrioritySection(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'الأولوية',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: theme.primaryColor,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: Priority.values.map((priority) {
            final isSelected = _selectedPriority == priority;
            final config = _getPriorityConfig(priority);
            
            return Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: GestureDetector(
                  onTap: () => setState(() => _selectedPriority = priority),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: isSelected ? config.color.withOpacity(0.1) : Colors.white,
                      border: Border.all(
                        color: isSelected ? config.color : Colors.grey.withOpacity(0.3),
                        width: isSelected ? 2 : 1,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      config.label,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: isSelected ? config.color : Colors.grey[600],
                        fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                      ),
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildDescriptionSection(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'وصف الجلسة',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: theme.primaryColor,
          ),
        ),
        const SizedBox(height: 12),
        _buildInputField(
          controller: _descriptionController,
          label: 'تفاصيل الجلسة',
          hint: 'اكتب تفاصيل ما تحتاج المساعدة فيه...',
          icon: Icons.description_outlined,
          maxLines: 3,
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'وصف الجلسة مطلوب';
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildDropdownField({
    required String label,
    required String hint,
    required IconData icon,
    required String? value,
    required List<DropdownMenuItem<String>> items,
    required void Function(String?) onChanged,
    String? Function(String?)? validator,
  }) {
    final theme = Theme.of(context);

    return DropdownButtonFormField<String>(
      value: value,
      items: items,
      onChanged: onChanged,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon, size: 20, color: theme.primaryColor),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.withOpacity(0.3)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.withOpacity(0.3)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: theme.primaryColor, width: 2),
        ),
        filled: true,
        fillColor: Colors.white,
      ),
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    bool readOnly = false,
    VoidCallback? onTap,
    TextInputType? keyboardType,
    List<TextInputFormatter>? inputFormatters,
    int maxLines = 1,
    String? Function(String?)? validator,
    void Function(String)? onChanged,
  }) {
    final theme = Theme.of(context);

    return TextFormField(
      controller: controller,
      readOnly: readOnly,
      onTap: onTap,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      maxLines: maxLines,
      validator: validator,
      onChanged: onChanged,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon, size: 20, color: theme.primaryColor),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.withOpacity(0.3)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.withOpacity(0.3)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: theme.primaryColor, width: 2),
        ),
        filled: true,
        fillColor: Colors.white,
      ),
    );
  }

  Widget _buildPricingSummary(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.primaryColor.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: theme.primaryColor.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'السعر للساعة الواحدة',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: Colors.grey[600],
                ),
              ),
              Text(
                '${_priceController.text.isEmpty ? "0" : _priceController.text} ريال',
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'المدة',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: Colors.grey[600],
                ),
              ),
              Text(
                '${_hoursController.text} ساعة',
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const Divider(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'المجموع',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: theme.primaryColor,
                ),
              ),
              Text(
                '${_totalPrice.toStringAsFixed(0)} ريال',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: theme.primaryColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFooter(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        border: Border(
          top: BorderSide(color: Colors.grey.withOpacity(0.2)),
        ),
      ),
      child: SafeArea(
        child: SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: _isLoading ? null : _handlePlaceOrder,
            style: ElevatedButton.styleFrom(
              backgroundColor: theme.primaryColor,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 0,
            ),
            child: _isLoading
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : Text(
                    'إرسال الطلب - ${_totalPrice.toStringAsFixed(0)} ريال',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
          ),
        ),
      ),
    );
  }

  Future<void> _selectDate(BuildContext context) async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 1)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 90)),
      locale: const Locale('ar'),
    );
    
    if (date != null) {
      setState(() {
        _selectedDate = date;
        _dateController.text = '${date.day}/${date.month}/${date.year}';
      });
    }
  }

  Future<void> _selectTime(BuildContext context) async {
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    
    if (time != null) {
      setState(() {
        _selectedTime = time;
      });
    }
  }

  Future<void> _handlePlaceOrder() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedDate == null) {
      _showErrorSnackBar('يرجى اختيار التاريخ');
      return;
    }
    if (_selectedTime == null) {
      _showErrorSnackBar('يرجى اختيار الوقت');
      return;
    }

    setState(() => _isLoading = true);
    
    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));
    
    setState(() => _isLoading = false);
    
    if (mounted) {
      widget.onOrderPlaced?.call();
      Navigator.pop(context);
      _showSuccessSnackBar('تم إرسال الطلب بنجاح!');
    }
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
      ),
    );
  }

  void _showSuccessSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.green,
      ),
    );
  }

  PriorityConfig _getPriorityConfig(Priority priority) {
    switch (priority) {
      case Priority.low:
        return PriorityConfig(label: 'منخفضة', color: Colors.green);
      case Priority.normal:
        return PriorityConfig(label: 'عادية', color: Colors.blue);
      case Priority.high:
        return PriorityConfig(label: 'عالية', color: Colors.orange);
      case Priority.urgent:
        return PriorityConfig(label: 'عاجلة', color: Colors.red);
    }
  }
}

enum SessionType { online, inPerson }
enum Priority { low, normal, high, urgent }

enum EducationLevel {
  primary('المرحلة الابتدائية'),
  middle('المرحلة المتوسطة'), 
  secondary('المرحلة الثانوية'),
  university('المرحلة الجامعية');

  const EducationLevel(this.arabicName);
  final String arabicName;
}

class PriorityConfig {
  final String label;
  final Color color;

  PriorityConfig({required this.label, required this.color});
}

// Usage function to show the bottom sheet
void showOrderBottomSheet(
  BuildContext context, {
  VoidCallback? onOrderPlaced,
}) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) => OrderBottomSheet(
      onOrderPlaced: onOrderPlaced,
    ),
  );
}