import 'package:flutter/material.dart';

import '../utils/student_info.dart';

class StudentBanner extends StatelessWidget {
  const StudentBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.secondaryContainer,
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Thong tin sinh vien', style: TextStyle(fontWeight: FontWeight.w700)),
          SizedBox(height: 4),
          Text('${StudentInfo.fullName} - MSSV: ${StudentInfo.studentId}'),
        ],
      ),
    );
  }
}
