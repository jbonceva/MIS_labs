import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/exam.dart';

class ExamDetailScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailScreen({super.key, required this.exam});

  String getTimeDiff() {
    final diff = exam.dateTime.difference(DateTime.now());

    if (diff.isNegative) {
      return 'Испитот е поминат';
    }

    return '${diff.inDays} дена, ${diff.inHours % 24} часа';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(exam.subjectName)),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Предмет: ${exam.subjectName}',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text('Датум: ${DateFormat('dd.MM.yyyy - HH:mm').format(exam.dateTime)}'),
            const SizedBox(height: 10),
            Text('Простории: ${exam.rooms.join(', ')}'),
            const SizedBox(height: 10),
            Text(
              'Време до испитот: ${getTimeDiff()}',
              style: const TextStyle(fontSize: 15, color: Colors.blueAccent),
            ),
          ],
        ),
      ),
    );
  }
}