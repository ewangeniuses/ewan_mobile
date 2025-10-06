import 'package:ewan_mobile_app/presentation/state/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class TeacherOrdersScreen extends ConsumerStatefulWidget {
  const TeacherOrdersScreen({super.key});

  @override
  ConsumerState<TeacherOrdersScreen> createState() => _TeacherOrdersScreenState();
}

class _TeacherOrdersScreenState extends ConsumerState<TeacherOrdersScreen> {
  RequestStatus? selectedFilter;
  String searchQuery = '';
  
  // Dummy data for orders
  final List<OrderRequest> allOrders = [
    OrderRequest(
      id: '1',
      subject: 'الرياضيات - الجبر',
      studentName: 'أحمد محمد علي',
      date: '2024-01-20',
      description: 'أحتاج مساعدة في فهم المعادلات التربيعية والدوال الخطية. لدي امتحان قريب.',
      price: '150',
      status: RequestStatus.pending,
      level: 'الثانوي',
      lessonType: 'حضوري',
    ),
    OrderRequest(
      id: '2',
      subject: 'الفيزياء - الميكانيكا',
      studentName: 'فاطمة حسن',
      date: '2024-01-19',
      description: 'شرح قوانين نيوتن للحركة وتطبيقاتها العملية.',
      price: '200',
      status: RequestStatus.urgent,
      level: 'الثانوي',
      lessonType: 'أونلاين',
    ),
    OrderRequest(
      id: '3',
      subject: 'الكيمياء العضوية',
      studentName: 'سارة أحمد',
      date: '2024-01-18',
      description: 'دروس في المركبات العضوية والتفاعلات الكيميائية.',
      price: '180',
      status: RequestStatus.accepted,
      level: 'الثانوي',
      lessonType: 'أونلاين',
    ),
    OrderRequest(
      id: '4',
      subject: 'اللغة الإنجليزية - قواعد',
      studentName: 'محمد حسن',
      date: '2024-01-15',
      description: 'تحسين القواعد والكتابة الأكاديمية.',
      price: '120',
      status: RequestStatus.completed,
      level: 'المتوسط',
      lessonType: 'حضوري',
    ),
    OrderRequest(
      id: '5',
      subject: 'الأحياء - علم الوراثة',
      studentName: 'نور الدين',
      date: '2024-01-21',
      description: 'فهم قوانين مندل والهندسة الوراثية.',
      price: '160',
      status: RequestStatus.pending,
      level: 'الثانوي',
      lessonType: 'أونلاين',
    ),
    OrderRequest(
      id: '6',
      subject: 'الرياضيات - الإحصاء',
      studentName: 'ريم عبدالله',
      date: '2024-01-17',
      description: 'مساعدة في الإحصاء الوصفي والاستنتاجي.',
      price: '140',
      status: RequestStatus.accepted,
      level: 'الجامعي',
      lessonType: 'حضوري',
    ),
    OrderRequest(
      id: '7',
      subject: 'الفيزياء - الكهرباء',
      studentName: 'خالد محمود',
      date: '2024-01-22',
      description: 'شرح الدوائر الكهربائية وقانون أوم.',
      price: '190',
      status: RequestStatus.urgent,
      level: 'الثانوي',
      lessonType: 'أونلاين',
    ),
    OrderRequest(
      id: '8',
      subject: 'البرمجة - Python',
      studentName: 'عمر سعيد',
      date: '2024-01-14',
      description: 'تعلم أساسيات البرمجة بلغة بايثون.',
      price: '200',
      status: RequestStatus.completed,
      level: 'الجامعي',
      lessonType: 'أونلاين',
    ),
    OrderRequest(
      id: '9',
      subject: 'اللغة العربية - النحو',
      studentName: 'ليلى أحمد',
      date: '2024-01-23',
      description: 'شرح قواعد النحو والإعراب.',
      price: '130',
      status: RequestStatus.pending,
      level: 'المتوسط',
      lessonType: 'حضوري',
    ),
    OrderRequest(
      id: '10',
      subject: 'الجغرافيا',
      studentName: 'يوسف علي',
      date: '2024-01-16',
      description: 'دراسة الجغرافيا الطبيعية والبشرية.',
      price: '110',
      status: RequestStatus.accepted,
      level: 'المتوسط',
      lessonType: 'حضوري',
    ),
  ];

  List<OrderRequest> get filteredOrders {
    List<OrderRequest> filtered = allOrders;
    
    // Filter by status
    if (selectedFilter != null) {
      filtered = filtered.where((order) => order.status == selectedFilter).toList();
    }
    
    // Filter by search query
    if (searchQuery.isNotEmpty) {
      filtered = filtered.where((order) {
        return order.subject.toLowerCase().contains(searchQuery.toLowerCase()) ||
               order.studentName.toLowerCase().contains(searchQuery.toLowerCase()) ||
               order.description.toLowerCase().contains(searchQuery.toLowerCase());
      }).toList();
    }
    
    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final authState = ref.watch(authProvider);

    return authState.when(
      data: (user){
            return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.grey[50],
        appBar: _buildAppBar(theme),
        body: Column(
          children: [
            _buildSearchBar(theme),
            _buildFilterChips(theme),
            _buildOrdersList(theme),
          ],
        ),
      ),
    );
      }, 
     loading: () => const Center(child: CircularProgressIndicator()),
  error: (err, stack) => Center(child: Text("Error: $err")),

      );
  }

  PreferredSizeWidget _buildAppBar(ThemeData theme) {
    return AppBar(
      title: const Text(
        "طلبات التدريس",
        style: TextStyle(
          fontWeight: FontWeight.w700,
          color: Colors.white,
        ),
      ),
      backgroundColor: theme.primaryColor,
      foregroundColor: Colors.white,
      elevation: 0,
      actions: [
        IconButton(
          icon: const Icon(Icons.filter_list_off),
          onPressed: () {
            setState(() {
              selectedFilter = null;
              searchQuery = '';
            });
          },
          tooltip: 'إزالة الفلاتر',
        ),
      ],
    );
  }

  Widget _buildSearchBar(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.primaryColor,
        boxShadow: [
          BoxShadow(
            color: theme.primaryColor.withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: TextField(
          onChanged: (value) {
            setState(() {
              searchQuery = value;
            });
          },
          decoration: InputDecoration(
            hintText: 'البحث في الطلبات...',
            prefixIcon: Icon(Icons.search, color: theme.primaryColor),
            suffixIcon: searchQuery.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      setState(() {
                        searchQuery = '';
                      });
                    },
                  )
                : null,
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
        ),
      ),
    );
  }

  Widget _buildFilterChips(ThemeData theme) {
    return Container(
      height: 70,
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          _buildFilterChip(
            label: 'الكل',
            count: allOrders.length,
            isSelected: selectedFilter == null,
            onTap: () => setState(() => selectedFilter = null),
            color: theme.primaryColor,
          ),
          const SizedBox(width: 8),
          _buildFilterChip(
            label: 'قيد الانتظار',
            count: allOrders.where((o) => o.status == RequestStatus.pending).length,
            isSelected: selectedFilter == RequestStatus.pending,
            onTap: () => setState(() => selectedFilter = RequestStatus.pending),
            color: Colors.amber.shade700,
          ),
          const SizedBox(width: 8),
          _buildFilterChip(
            label: 'عاجل',
            count: allOrders.where((o) => o.status == RequestStatus.urgent).length,
            isSelected: selectedFilter == RequestStatus.urgent,
            onTap: () => setState(() => selectedFilter = RequestStatus.urgent),
            color: Colors.red.shade700,
          ),
          const SizedBox(width: 8),
          _buildFilterChip(
            label: 'مقبول',
            count: allOrders.where((o) => o.status == RequestStatus.accepted).length,
            isSelected: selectedFilter == RequestStatus.accepted,
            onTap: () => setState(() => selectedFilter = RequestStatus.accepted),
            color: Colors.green.shade700,
          ),
          const SizedBox(width: 8),
          _buildFilterChip(
            label: 'مكتمل',
            count: allOrders.where((o) => o.status == RequestStatus.completed).length,
            isSelected: selectedFilter == RequestStatus.completed,
            onTap: () => setState(() => selectedFilter = RequestStatus.completed),
            color: Colors.blue.shade700,
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip({
    required String label,
    required int count,
    required bool isSelected,
    required VoidCallback onTap,
    required Color color,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? color : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? color : Colors.grey.shade300,
            width: isSelected ? 2 : 1,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: color.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ]
              : [],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.grey[700],
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                fontSize: 14,
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: isSelected ? Colors.white.withOpacity(0.3) : color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                count.toString(),
                style: TextStyle(
                  color: isSelected ? Colors.white : color,
                  fontWeight: FontWeight.w700,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrdersList(ThemeData theme) {
    final orders = filteredOrders;
   
    return Expanded(
      child: orders.isEmpty
          ? _buildEmptyState(theme)
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${orders.length} طلب',
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                      if (selectedFilter != null || searchQuery.isNotEmpty)
                        TextButton.icon(
                          onPressed: () {
                            setState(() {
                              selectedFilter = null;
                              searchQuery = '';
                            });
                          },
                          icon: const Icon(Icons.clear_all, size: 16),
                          label: const Text('إزالة الفلاتر'),
                        ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.only(bottom: 16),
                    itemCount: orders.length,
                    itemBuilder: (context, index) {
                      final order = orders[index];
                      return TeachRequestCard(
                        subject: order.subject,
                        studentName: order.studentName,
                        date: order.date,
                        description: order.description,
                        price: order.price,
                        status: order.status,
                        onTap: () => _showOrderDetails(context, order),
                        onAccept: order.status == RequestStatus.pending
                            ? () => _handleAccept(order)
                            : null,
                        onDecline: order.status == RequestStatus.pending
                            ? () => _handleDecline(order)
                            : null,
                      );
                    },
                  ),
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
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: Colors.grey.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              searchQuery.isNotEmpty ? Icons.search_off : Icons.inbox,
              size: 64,
              color: Colors.grey[400],
            ),
          ),
          const SizedBox(height: 16),
          Text(
            searchQuery.isNotEmpty ? 'لا توجد نتائج' : 'لا توجد طلبات',
            style: theme.textTheme.titleMedium?.copyWith(
              color: Colors.grey[600],
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            searchQuery.isNotEmpty
                ? 'جرب البحث بكلمات أخرى'
                : selectedFilter != null
                    ? 'لا توجد طلبات بهذا الفلتر'
                    : 'سيتم عرض الطلبات الجديدة هنا',
            style: TextStyle(
              color: Colors.grey[500],
              fontSize: 14,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  void _showOrderDetails(BuildContext context, OrderRequest order) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Directionality(
        textDirection: TextDirection.rtl,
        child: Container(
          height: MediaQuery.of(context).size.height * 0.75,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            children: [
              _buildBottomSheetHeader(context, order),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildDetailSection('معلومات الطلب', [
                        _buildDetailRow(Icons.book, 'المادة', order.subject),
                        _buildDetailRow(Icons.person, 'الطالب', order.studentName),
                        _buildDetailRow(Icons.calendar_today, 'التاريخ', order.date),
                        _buildDetailRow(Icons.school, 'المستوى', order.level),
                        _buildDetailRow(
                          order.lessonType == 'أونلاين' ? Icons.videocam : Icons.location_on,
                          'نوع الدرس',
                          order.lessonType,
                        ),
                        _buildDetailRow(Icons.attach_money, 'السعر', '${order.price} ريال/ساعة'),
                      ]),
                      const SizedBox(height: 24),
                      _buildDetailSection('الوصف', [
                        Text(
                          order.description,
                          style: const TextStyle(
                            fontSize: 16,
                            height: 1.6,
                          ),
                        ),
                      ]),
                    ],
                  ),
                ),
              ),
              if (order.status == RequestStatus.pending)
               _buildBottomSheetActions(context, order),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBottomSheetHeader(BuildContext context, OrderRequest order) {
    final theme = Theme.of(context);
    final statusConfig = _getStatusConfig(order.status);

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: theme.primaryColor.withOpacity(0.05),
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
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  'تفاصيل الطلب',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: theme.primaryColor,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: statusConfig.backgroundColor,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: statusConfig.borderColor,
                    width: 1,
                  ),
                ),
                child: Text(
                  statusConfig.label,
                  style: TextStyle(
                    color: statusConfig.textColor,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
              ),
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDetailSection(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 16),
        ...children,
      ],
    );
  }

  Widget _buildDetailRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.grey.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, size: 20, color: Colors.grey[700]),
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
                    color: Colors.grey[600],
                  ),
                ),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomSheetActions(BuildContext context, OrderRequest order) {
    final theme = Theme.of(context);
    

    return   Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(color: Colors.grey.withOpacity(0.2)),
        ),
      ),
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () {
                  Navigator.pop(context);
                  _handleDecline(order);
                },
                icon: const Icon(Icons.close_rounded, size: 18),
                label: const Text('رفض'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.red,
                  side: const BorderSide(color: Colors.red),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.pop(context);
                  _handleAccept(order);
                },
                icon: const Icon(Icons.check_rounded, size: 18),
                label: const Text('قبول'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: theme.primaryColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _handleAccept(OrderRequest order) {
    setState(() {
      final index = allOrders.indexWhere((o) => o.id == order.id);
      if (index != -1) {
        allOrders[index] = order.copyWith(status: RequestStatus.accepted);
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('تم قبول طلب ${order.studentName}'),
        backgroundColor: Colors.green,
        action: SnackBarAction(
          label: 'تراجع',
          textColor: Colors.white,
          onPressed: () {
            setState(() {
              final index = allOrders.indexWhere((o) => o.id == order.id);
              if (index != -1) {
                allOrders[index] = order.copyWith(status: RequestStatus.pending);
              }
            });
          },
        ),
      ),
    );
  }

  void _handleDecline(OrderRequest order) {
    showDialog(
      context: context,
      builder: (context) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          title: const Text('رفض الطلب'),
          content: Text('هل أنت متأكد من رفض طلب ${order.studentName}؟'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('إلغاء'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                setState(() {
                  allOrders.removeWhere((o) => o.id == order.id);
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('تم رفض الطلب'),
                    backgroundColor: Colors.orange,
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: const Text('رفض'),
            ),
          ],
        ),
      ),
    );
  }

  StatusConfig _getStatusConfig(RequestStatus status) {
    switch (status) {
      case RequestStatus.pending:
        return StatusConfig(
          label: 'قيد الانتظار',
          backgroundColor: Colors.amber.shade50,
          borderColor: Colors.amber.shade200,
          textColor: Colors.amber.shade800,
          dotColor: Colors.amber.shade600,
        );
      case RequestStatus.urgent:
        return StatusConfig(
          label: 'عاجل',
          backgroundColor: Colors.red.shade50,
          borderColor: Colors.red.shade200,
          textColor: Colors.red.shade800,
          dotColor: Colors.red.shade600,
        );
      case RequestStatus.accepted:
        return StatusConfig(
          label: 'مقبول',
          backgroundColor: Colors.green.shade50,
          borderColor: Colors.green.shade200,
          textColor: Colors.green.shade800,
          dotColor: Colors.green.shade600,
        );
      case RequestStatus.completed:
        return StatusConfig(
          label: 'مكتمل',
          backgroundColor: Colors.blue.shade50,
          borderColor: Colors.blue.shade200,
          textColor: Colors.blue.shade800,
          dotColor: Colors.blue.shade600,
        );
    }
  }
}

// Data Models
class OrderRequest {
  final String id;
  final String subject;
  final String studentName;
  final String date;
  final String description;
  final String price;
  final RequestStatus status;
  final String level;
  final String lessonType;

  OrderRequest({
    required this.id,
    required this.subject,
    required this.studentName,
    required this.date,
    required this.description,
    required this.price,
    required this.status,
    required this.level,
    required this.lessonType,
  });

  OrderRequest copyWith({
    String? id,
    String? subject,
    String? studentName,
    String? date,
    String? description,
    String? price,
    RequestStatus? status,
    String? level,
    String? lessonType,
  }) {
    return OrderRequest(
      id: id ?? this.id,
      subject: subject ?? this.subject,
      studentName: studentName ?? this.studentName,
      date: date ?? this.date,
      description: description ?? this.description,
      price: price ?? this.price,
      status: status ?? this.status,
      level: level ?? this.level,
      lessonType: lessonType ?? this.lessonType,
    );
  }
}

// Reuse from previous TeachRequestCard
class TeachRequestCard extends StatelessWidget {
  final String subject;
  final String studentName;
  final String date;
  final String description;
  final String price;
  final RequestStatus status;
  final VoidCallback? onTap;
  final VoidCallback? onAccept;
  final VoidCallback? onDecline;

  const TeachRequestCard({
    super.key,
    required this.subject,
    required this.studentName,
    required this.date,
    required this.description,
    required this.price,
    required this.status,
    this.onTap,
    this.onAccept,
    this.onDecline,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final statusConfig = _getStatusConfig(status);

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
      child: Material(
        elevation: 0,
        borderRadius: BorderRadius.circular(16),
        color: Colors.white,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: Colors.grey.withOpacity(0.12),
                width: 1,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(context, statusConfig, theme),
                  const SizedBox(height: 16),
                  _buildSubject(context, theme),
                  const SizedBox(height: 12),
                  _buildDescription(context),
                  const SizedBox(height: 16),
                  _buildFooter(context, theme),
                  if (status == RequestStatus.pending) ...[
                    const SizedBox(height: 16),
                    _buildActionButtons(context, theme),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, StatusConfig statusConfig, ThemeData theme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: theme.primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  Icons.person_outline,
                  size: 16,
                  color: theme.primaryColor,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  studentName,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: statusConfig.backgroundColor,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: statusConfig.borderColor,
              width: 1,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 6,
                height: 6,
                decoration: BoxDecoration(
                  color: statusConfig.dotColor,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 6),
              Text(
                statusConfig.label,
                style: TextStyle(
                  color: statusConfig.textColor,
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSubject(BuildContext context, ThemeData theme) {
    return Text(
      subject,
      style: theme.textTheme.titleMedium?.copyWith(
        fontWeight: FontWeight.w700,
        color: theme.primaryColor,
        height: 1.2,
      ),
    );
  }

  Widget _buildDescription(BuildContext context) {
    return Text(
      description,
      style: TextStyle(
        color: Colors.grey[600],
        height: 1.5,
      ),
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget _buildFooter(BuildContext context, ThemeData theme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: theme.primaryColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: theme.primaryColor.withOpacity(0.2),
              width: 1,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.schedule_outlined,
                size: 16,
                color: theme.primaryColor,
              ),
              const SizedBox(width: 6),
              Text(
                date,
                style: TextStyle(
                  color: theme.primaryColor,
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.orange.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: Colors.orange.withOpacity(0.2),
              width: 1,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'ريال',
                style: TextStyle(
                  color: Colors.orange,
                  fontWeight: FontWeight.w700,
                  fontSize: 11,
                ),
              ),
              const SizedBox(width: 6),
              Text(
                '$price/ساعة',
                style: const TextStyle(
                  color: Colors.orange,
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons(BuildContext context, ThemeData theme) {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton.icon(
            onPressed: onDecline,
            icon: const Icon(Icons.close_rounded, size: 18),
            label: const Text('رفض'),
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.red,
              side: BorderSide(color: Colors.red.withOpacity(0.5)),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.symmetric(vertical: 12),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: ElevatedButton.icon(
            onPressed: onAccept,
            icon: const Icon(Icons.check_rounded, size: 18),
            label: const Text('قبول'),
            style: ElevatedButton.styleFrom(
              backgroundColor: theme.primaryColor,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.symmetric(vertical: 12),
              elevation: 0,
            ),
          ),
        ),
      ],
    );
  }

  StatusConfig _getStatusConfig(RequestStatus status) {
    switch (status) {
      case RequestStatus.pending:
        return StatusConfig(
          label: 'قيد الانتظار',
          backgroundColor: Colors.amber.shade50,
          borderColor: Colors.amber.shade200,
          textColor: Colors.amber.shade800,
          dotColor: Colors.amber.shade600,
        );
      case RequestStatus.urgent:
        return StatusConfig(
          label: 'عاجل',
          backgroundColor: Colors.red.shade50,
          borderColor: Colors.red.shade200,
          textColor: Colors.red.shade800,
          dotColor: Colors.red.shade600,
        );
      case RequestStatus.accepted:
        return StatusConfig(
          label: 'مقبول',
          backgroundColor: Colors.green.shade50,
          borderColor: Colors.green.shade200,
          textColor: Colors.green.shade800,
          dotColor: Colors.green.shade600,
        );
      case RequestStatus.completed:
        return StatusConfig(
          label: 'مكتمل',
          backgroundColor: Colors.blue.shade50,
          borderColor: Colors.blue.shade200,
          textColor: Colors.blue.shade800,
          dotColor: Colors.blue.shade600,
        );
    }
  }
}

enum RequestStatus { pending, urgent, accepted, completed }

class StatusConfig {
  final String label;
  final Color backgroundColor;
  final Color borderColor;
  final Color textColor;
  final Color dotColor;

  StatusConfig({
    required this.label,
    required this.backgroundColor,
    required this.borderColor,
    required this.textColor,
    required this.dotColor,
  });
}