import 'package:ewan_mobile_app/presentation/widgets/LoginRegisterButton.dart';
import 'package:ewan_mobile_app/presentation/widgets/ballsWidget.dart';
import 'package:flutter/material.dart';
import 'dart:math';

class PaymentMethodManageScreen extends StatefulWidget {
  const PaymentMethodManageScreen({super.key});

  @override
  State<PaymentMethodManageScreen> createState() =>
      _PaymentMethodManageScreenState();
}

class _PaymentMethodManageScreenState extends State<PaymentMethodManageScreen> {
  final GlobalKey<AnimatedListState> _listKey = GlobalKey();
  final List<Map<String, dynamic>> _methods = [
    {
      "id": 1,
      "type": "Visa",
      // rawNumber could be real digits; display will be masked
      "rawNumber": "4242424242421234",
      "holder": "John Doe",
      "expiry": "12/25",
      "color": [Color(0xFF2E7DFA), Color(0xFF1E3A8A)]
    },
    {
      "id": 2,
      "type": "MasterCard",
      "rawNumber": "5555666677778884",
      "holder": "Jane Smith",
      "expiry": "08/26",
      "color": [Color(0xFFFB923C), Color(0xFFDC2626)]
    },
  ];

  int _nextId = 3;

  // Helpers
  String _maskNumber(String raw) {
    // Example: "4242424242421234" -> "•••• •••• •••• 1234"
    if (raw.length < 4) return raw;
    final last = raw.substring(raw.length - 4);
    return "•••• •••• •••• $last";
  }

  Map<String, dynamic> _copyWith({
    int? id,
    String? type,
    String? rawNumber,
    String? holder,
    String? expiry,
    List<Color>? color,
  }) {
    return {
      "id": id ?? _nextId,
      "type": type ?? "Card",
      "rawNumber": rawNumber ?? "",
      "holder": holder ?? "",
      "expiry": expiry ?? "",
      "color": color ??
          [
            Color((Random().nextDouble() * 0xFFFFFF).toInt()).withOpacity(1.0),
            Color((Random().nextDouble() * 0xFFFFFF).toInt()).withOpacity(1.0)
          ]
    };
  }

  // Add new method
  void _addMethod(Map<String, dynamic> method) {
    setState(() {
      _methods.add(method);
      _listKey.currentState?.insertItem(_methods.length - 1,
          duration: const Duration(milliseconds: 420));
    });
  }

  // Update existing method at index
  void _updateMethod(int index, Map<String, dynamic> updated) {
    setState(() {
      _methods[index] = updated;
    });
  }

  // Remove method with animation
  void _removeMethod(int index) {
    final removed = _methods[index];
    _listKey.currentState?.removeItem(
      index,
      (context, animation) => SizeTransition(
        sizeFactor: CurvedAnimation(parent: animation, curve: Curves.easeOut),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: _PaymentCardView(
            method: removed,
            onEdit: () {},
            onDelete: () {},
            enabledActions: false,
          ),
        ),
      ),
      duration: const Duration(milliseconds: 420),
    );
    setState(() {
      _methods.removeAt(index);
    });
  }

  // Show add/edit bottom sheet
  void _openEditSheet({Map<String, dynamic>? method, int? index}) {
    final isEdit = method != null && index != null;
    final typeCtrl = TextEditingController(text: method?["type"] ?? "");
    final numberCtrl = TextEditingController(text: method?["rawNumber"] ?? "");
    final holderCtrl = TextEditingController(text: method?["holder"] ?? "");
    final expiryCtrl = TextEditingController(text: method?["expiry"] ?? "");
    List<Color> colors = method != null
        ? (method["color"] as List<Color>)
        : [const Color(0xFF2E7DFA), const Color(0xFF1E3A8A)];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => Padding(
        padding:
            EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        child: Container(
          padding:
              const EdgeInsets.symmetric(horizontal: 20.0, vertical: 18.0),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 5,
                decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(10)),
              ),
              const SizedBox(height: 12),
              Text(
                isEdit ? "تعديل طريقة الدفع" : "إضافة طريقة دفع",
                style:
                    const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: typeCtrl,
                decoration: const InputDecoration(
                  labelText: "Card Type (Visa / MasterCard)",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: numberCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Card Number (digits only)",
                  border: OutlineInputBorder(),
                  hintText: "4242424242421234",
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: holderCtrl,
                      decoration: const InputDecoration(
                        labelText: "Card Holder",
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  SizedBox(
                    width: 120,
                    child: TextField(
                      controller: expiryCtrl,
                      decoration: const InputDecoration(
                        labelText: "Expiry (MM/YY)",
                        border: OutlineInputBorder(),
                        hintText: "12/25",
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              // Color presets
              Row(
                children: [
                  const Text("التصميم:"),
                  const SizedBox(width: 8),
                  _colorChip([const Color(0xFF2E7DFA), const Color(0xFF1E3A8A)],
                      selected: colors),
                  const SizedBox(width: 8),
                  _colorChip([const Color(0xFFFB923C), const Color(0xFFDC2626)],
                      selected: colors),
                  const SizedBox(width: 8),
                  _colorChip([const Color(0xFF6EE7B7), const Color(0xFF047857)],
                      selected: colors),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: () {
                      // randomize
                      colors = [
                        Color((Random().nextDouble() * 0xFFFFFF).toInt())
                            .withOpacity(1),
                        Color((Random().nextDouble() * 0xFFFFFF).toInt())
                            .withOpacity(1)
                      ];
                      setState(() {}); // no-op to reflect if needed
                    },
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.grey.shade300)),
                      child: const Icon(Icons.shuffle, size: 20),
                    ),
                  )
                ],
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child:LoginRigisterButton(text: isEdit ? "حفظ" : "إضافة", onPressed: () {
                        final raw = numberCtrl.text.trim();
                        final type = typeCtrl.text.trim().isEmpty
                            ? "Card"
                            : typeCtrl.text.trim();
                        final holder = holderCtrl.text.trim().isEmpty
                            ? "Holder Name"
                            : holderCtrl.text.trim();
                        final expiry =
                            expiryCtrl.text.trim().isEmpty ? "12/25" : expiryCtrl.text.trim();

                        if (raw.length < 4) {
                          // basic validation
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("Enter valid card digits")),
                          );
                          return;
                        }

                        final data = {
                          "id": isEdit ? method!["id"] : _nextId++,
                          "type": type,
                          "rawNumber": raw,
                          "holder": holder,
                          "expiry": expiry,
                          "color": colors,
                        };

                        if (isEdit && index != null) {
                          _updateMethod(index, data);
                        } else {
                          _addMethod(data);
                        }
                        Navigator.pop(context);
  }),
                  ),
                ],
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }

  Widget _colorChip(List<Color> c, {required List<Color> selected}) {
    final isSelected = listEquals(c, selected);
    return GestureDetector(
      onTap: () {
        setState(() {
          selected.clear();
          selected.addAll(c);
        });
      },
      child: Container(
        width: 40,
        height: 28,
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: c),
          borderRadius: BorderRadius.circular(8),
          border: isSelected ? Border.all(color: Colors.black26, width: 2) : null,
        ),
      ),
    );
  }

  // Show delete confirmation
  void _confirmDelete(int index) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Confirm Delete"),
        content: const Text("متأكد من حذف طريقة الدفع ?"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _removeMethod(index);
            },
            child: const Text("Delete", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text("إدارة طرق الدفع"),
        backgroundColor: theme.primaryColor,
        foregroundColor: Colors.white,
        elevation: 1,
        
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
              color: theme.primaryColorLight,
              alignment: Alignment(-1.4, -0.8),
              opacity: 0.9,
            ),

            BallsWidget(
              size: 100,
              color: Color(0xFF5170ff),
              alignment: Alignment(-1.3, 1),
              opacity: 0.9,
            ),


          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: AnimatedList(
              key: _listKey,
              initialItemCount: _methods.length,
              itemBuilder: (context, index, animation) {
                final method = _methods[index];
                return FadeTransition(
                  opacity: CurvedAnimation(parent: animation, curve: Curves.easeIn),
                  child: SizeTransition(
                    sizeFactor: CurvedAnimation(parent: animation, curve: Curves.easeInOut),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      child: _PaymentCardView(
                        method: method,
                        onEdit: () => _openEditSheet(method: method, index: index),
                        onDelete: () => _confirmDelete(index),
                        enabledActions: true,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: theme.primaryColor,
        foregroundColor: Colors.white,
        onPressed: () => _openEditSheet(),
        icon: const Icon(Icons.add),
        label: const Text("Add Card"),
      ),
    );
  }
}

// Small helper to compare lists
bool listEquals(List? a, List? b) {
  if (a == null || b == null) return a == b;
  if (a.length != b.length) return false;
  for (int i = 0; i < a.length; i++) {
    if (a[i] != b[i]) return false;
  }
  return true;
}

// Payment card view widget (real card look)
class _PaymentCardView extends StatelessWidget {
  final Map<String, dynamic> method;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final bool enabledActions;

  const _PaymentCardView({
    required this.method,
    required this.onEdit,
    required this.onDelete,
    this.enabledActions = true,
  });

  String _maskNumber(String raw) {
    if (raw == null) return "";
    final r = raw.toString();
    if (r.length < 4) return r;
    final last = r.substring(r.length - 4);
    return "•••• •••• •••• $last";
  }

  @override
  Widget build(BuildContext context) {
    final colors = (method["color"] as List).cast<Color>();
    final gradient = LinearGradient(colors: colors);
    final type = method["type"] ?? "Card";
    final holder = method["holder"] ?? "";
    final expiry = method["expiry"] ?? "12/25";
    final rawNumber = method["rawNumber"] ?? "";

    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      clipBehavior: Clip.antiAlias,
      child: Container(
        decoration: BoxDecoration(
          gradient: gradient,
        ),
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // top row: type and icons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  type,
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
                ),
                Row(
                  children: const [
                    Icon(Icons.wifi, color: Colors.white70, size: 20), // contactless
                    SizedBox(width: 8),
                    Icon(Icons.credit_card, color: Colors.white70, size: 22),
                  ],
                )
              ],
            ),
            const SizedBox(height: 18),

            // chip + number
            Row(
              children: [
                // chip
                Container(
                  width: 48,
                  height: 36,
                  decoration: BoxDecoration(
                    color: Colors.white70,
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    _maskNumber(rawNumber),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      letterSpacing: 2,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),

            // holder + expiry
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("Card Holder",
                          style: TextStyle(color: Colors.white70, fontSize: 11)),
                      Text(holder, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Expiry", style: TextStyle(color: Colors.white70, fontSize: 11)),
                    Text(expiry, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ],
                )
              ],
            ),

            // action buttons
            if (enabledActions) ...[
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton.icon(
                    onPressed: onEdit,
                    icon: const Icon(Icons.edit, color: Colors.white),
                    label: const Text("Edit", style: TextStyle(color: Colors.white)),
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.black26,
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                  ),
                  const SizedBox(width: 8),
                  TextButton.icon(
                    onPressed: onDelete,
                    icon: const Icon(Icons.delete, color: Colors.white),
                    label: const Text("Delete", style: TextStyle(color: Colors.white)),
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.black26,
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                  ),
                ],
              )
            ]
          ],
        ),
      ),
    );
  }
}
