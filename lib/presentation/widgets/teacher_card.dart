import 'package:ewan_mobile_app/presentation/state/auth_provider.dart';

import 'package:ewan_mobile_app/presentation/widgets/flagWidget.dart';
import 'package:flutter/material.dart';
import 'package:country_flags/country_flags.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
class TeacherCard extends StatelessWidget {
  final Map<String, dynamic> teacher;
  final VoidCallback onTap;

  const TeacherCard({super.key, required this.teacher, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final individualPrice = teacher["individual_hour_price"];
    final groupPrice = teacher["group_hour_price"];
    final teachIndividual = teacher["teach_individual"] == 1;
    final teachGroup = teacher["teach_group"] == 1;

    // Calculate available days count
    final availableTimes = teacher["available_times"] as List? ?? [];
    final availableDaysCount = availableTimes.length;

    return Container(
      width: MediaQuery.of(context).size.width * 0.9,
      // margin: const EdgeInsets.only(bottom: 16),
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
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Profile Image
                  Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      image: DecorationImage(
                        image: NetworkImage(
                          teacher["profile_image"] ??
                              "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150&h=150&fit=crop&crop=face",
                        ),
                        fit: BoxFit.cover,
                      ),
                      border: Border.all(
                        color: theme.primaryColor.withOpacity(0.2),
                        width: 2,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),

                  // Teacher Info
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                "${teacher["first_name"]} ${teacher["last_name"]}",
                                style: const TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF1E293B),
                                ),
                              ),
                            ),
                            if (teacher["verified"] == true)
                              Container(
                                padding: const EdgeInsets.all(2),
                                decoration: BoxDecoration(
                                  color: Colors.blue.shade50,
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.verified_rounded,
                                  size: 18,
                                  color: Colors.blue.shade600,
                                ),
                              ),
                          ],
                        ),

                        const SizedBox(height: 6),

                        // Nationality
                        Row(
                          children: [
                            _buildNationalityFlag(teacher["nationality"]),
                            const SizedBox(width: 6),
                            Text(
                              teacher["nationality"] ?? "غير محدد",
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.grey.shade600,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 8),

                        // Rating and Available Days
                        Row(
                          children: [
                            Icon(
                              Icons.star_rounded,
                              size: 16,
                              color: Colors.amber.shade600,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              teacher["rating"]?.toString() ?? "0.0",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: Colors.grey.shade700,
                              ),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              "(${teacher["reviews"]?.length ?? 0})",
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey.shade500,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Icon(
                              Icons.schedule_rounded,
                              size: 16,
                              color: theme.primaryColor,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              "$availableDaysCount أيام متاحة",
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.grey.shade600,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Bio
              if (teacher["bio"] != null && teacher["bio"].toString().isNotEmpty)
                Text(
                  teacher["bio"],
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey.shade600,
                    height: 1.4,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.right,
                ),

              const SizedBox(height: 12),

              // Subjects Tags
              if (teacher["teacher_subjects"] != null)
                Column(
                  children: [
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children:
                       (teacher["teacher_subjects"] as List)
                          .take(3)
                          .map((subject) => Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: theme.primaryColor.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: theme.primaryColor.withOpacity(0.3),
                                  ),
                                ),
                                child: Wrap(
                                  children: [
                                    Text(
                                      subject["title"] ?? "",
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: theme.primaryColor,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    Text(
                                      " - ${subject["class_title"] ?? ""}",
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: theme.primaryColor,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ))
                          .toList(),
                    ),
                    if ((teacher["teacher_subjects"] as List).length > 3)
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Text(
                          "و ${ (teacher["teacher_subjects"] as List).length - 3} مواد أخرى",
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade500,
                          ),
                        ),
                      ),
                  ],
                ),

              const SizedBox(height: 16),

              // Price Section
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.green.shade200),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    if (teachIndividual)
                      Expanded(
                        child: _PriceTag(
                          label: "درس فردي",
                          price: individualPrice?.toInt() ?? 0,
                          icon: Icons.person_outline,
                          theme: theme,
                        ),
                      ),
                    if (teachIndividual && teachGroup)
                      Container(
                        width: 1,
                        height: 40,
                        color: Colors.green.shade300,
                      ),
                    if (teachGroup)
                      Expanded(
                        child: _PriceTag(
                          label: "درس جماعي",
                          price: groupPrice?.toInt() ?? 0,
                          icon: Icons.groups_outlined,
                          theme: theme,
                        ),
                      ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Action Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: onTap,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: theme.primaryColor,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    "عرض التفاصيل والحجز",
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNationalityFlag(String? nationality) {
    if (nationality == null) return const SizedBox();

    final countryCodeMap = {
      'saudi': 'SA',
      'sudanese': 'SD',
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
      width: 20,
      height: 14,
      borderRadius: 4,
    );
  }
}

// Price Tag Widget
class _PriceTag extends StatelessWidget {
  final String label;
  final int price;
  final IconData icon;
  final ThemeData theme;

  const _PriceTag({
    required this.label,
    required this.price,
    required this.icon,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 16, color: Colors.green.shade700),
            const SizedBox(width: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey.shade700,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          "$price ريال/ساعة",
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: Colors.green.shade700,
          ),
        ),
      ],
    );
  }
}