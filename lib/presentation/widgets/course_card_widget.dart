import 'dart:io';
import 'package:ewan_mobile_app/presentation/widgets/LoginRegisterButton.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

// Course model
class CourseModel {
  String title;
  String description;
  String image;
  int hours;
  String teacherName;
  int seats;
  double price;

  CourseModel({
    required this.title,
    required this.description,
    required this.image,
    required this.hours,
    required this.teacherName,
    required this.seats,
    required this.price,
  });
}

// ---------------- CourseCard ----------------
class CourseCard extends StatefulWidget {
  final CourseModel course;
  final VoidCallback onDelete;
  final ValueChanged<CourseModel> onEdit;

  const CourseCard({
    super.key,
    required this.course,
    required this.onDelete,
    required this.onEdit,
  });

  @override
  State<CourseCard> createState() => _CourseCardState();
}

class _CourseCardState extends State<CourseCard> {
  void _openEditSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return CourseForm(
          initialCourse: widget.course,
          onSave: (updatedCourse) {
            widget.onEdit(updatedCourse);
            Navigator.pop(context);
          },
        );
      },
    );
  }

@override
Widget build(BuildContext context) {
  return Card(
    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
    elevation: 6,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(20),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Image
        ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          child: Image.network(
            widget.course.image,
            width: double.infinity,
            height: 200,
            fit: BoxFit.cover,
          ),
        ),

        // Title & Description
        Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.course.title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                widget.course.description,
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.grey.shade700,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 12),

              // Course Details Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _infoItem(Icons.person, widget.course.teacherName),
                  _infoItem(Icons.access_time, "${widget.course.hours} ساعه"),
                  _infoItem(Icons.event_seat, "${widget.course.seats} مقعد"),
                  _infoItem(Icons.attach_money, "${widget.course.price.toStringAsFixed(2)}"),
                ],
              ),
            ],
          ),
        ),

        const Divider(height: 1),

        // Edit / Delete Buttons
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton.icon(
                onPressed: () => _openEditSheet(context),
                icon: const Icon(Icons.edit, color: Colors.blue),
                label: const Text("Edit"),
              ),
              const SizedBox(width: 8),
              TextButton.icon(
                onPressed: widget.onDelete,
                icon: const Icon(Icons.delete, color: Colors.red),
                label: const Text("Delete"),
              ),
            ],
          ),
        )
      ],
    ),
  );
}

// Helper widget for course details icons
Widget _infoItem(IconData icon, String text) {
  return Row(
    children: [
      Icon(icon, size: 18, color: Colors.grey.shade700),
      const SizedBox(width: 4),
      Text(
        text,
        style: TextStyle(fontSize: 13, color: Colors.grey.shade700),
      ),
    ],
  );
}
}

// ---------------- CourseForm ----------------
class CourseForm extends StatefulWidget {
  final CourseModel? initialCourse;
  final ValueChanged<CourseModel> onSave;

  const CourseForm({super.key, this.initialCourse, required this.onSave});

  @override
  State<CourseForm> createState() => _CourseFormState();
}

class _CourseFormState extends State<CourseForm> {
  final _formKey = GlobalKey<FormState>();
  final picker = ImagePicker();
  File? _pickedImage;

  late TextEditingController titleController;
  late TextEditingController descController;
  late TextEditingController hoursController;
  late TextEditingController teacherController;
  late TextEditingController seatsController;
  late TextEditingController priceController;

  @override
  void initState() {
    super.initState();
    final c = widget.initialCourse;
    titleController = TextEditingController(text: c?.title ?? "");
    descController = TextEditingController(text: c?.description ?? "");
    hoursController = TextEditingController(text: c?.hours.toString() ?? "");
    teacherController = TextEditingController(text: c?.teacherName ?? "");
    seatsController = TextEditingController(text: c?.seats.toString() ?? "");
    priceController = TextEditingController(text: c?.price.toString() ?? "");
  }

  Future<void> _pickImage() async {
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() => _pickedImage = File(picked.path));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
          EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              GestureDetector(
                onTap: _pickImage,
                child: CircleAvatar(
                  radius: 40,
                  backgroundImage: _pickedImage != null
                      ? FileImage(_pickedImage!)
                      : widget.initialCourse != null
                          ? NetworkImage(widget.initialCourse!.image)
                          : null,
                  child: _pickedImage == null && widget.initialCourse == null
                      ? const Icon(Icons.camera_alt)
                      : null,
                ),
              ),
              const SizedBox(height: 16),
              _buildField("Title", titleController),
              _buildField("Description", descController),
              _buildField("Hours", hoursController,
                  keyboardType: TextInputType.number),
              _buildField("Teacher", teacherController),
              _buildField("Seats", seatsController,
                  keyboardType: TextInputType.number),
              _buildField("Price", priceController,
                  keyboardType: TextInputType.number),
              const SizedBox(height: 20),
              LoginRigisterButton(
                text: widget.initialCourse == null ? "إضافة" : "حفظ", 
                onPressed:    () {
                  if (_formKey.currentState!.validate()) {
                    widget.onSave(CourseModel(
                      title: titleController.text,
                      description: descController.text,
                      image: _pickedImage?.path ??
                          widget.initialCourse?.image ??
                          "https://via.placeholder.com/400",
                      hours: int.tryParse(hoursController.text) ?? 0,
                      teacherName: teacherController.text,
                      seats: int.tryParse(seatsController.text) ?? 0,
                      price: double.tryParse(priceController.text) ?? 0.0,
                    ));
                  }
                },)
          
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildField(String label, TextEditingController controller,
      {TextInputType keyboardType = TextInputType.text}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        
        decoration: InputDecoration(
            filled: true,
          fillColor: Theme.of(context).cardColor,
          hintText: label,
          hintStyle: TextStyle(color: Theme.of(context).primaryColor.withOpacity(0.7)),
          border:  OutlineInputBorder(
            borderSide: BorderSide.none,
            
            borderRadius: BorderRadius.circular(12),
          ),

        ),
        validator: (value) => value!.isEmpty ? "Enter $label" : null,
      ),
    );
  }
}
