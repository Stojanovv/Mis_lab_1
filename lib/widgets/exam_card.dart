import 'package:flutter/material.dart';
import '../models/exam.dart';
import '../screens/details_screen.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;

  const ExamCard({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    bool passed = exam.dateTime.isBefore(DateTime.now());

    String date = '${exam.dateTime.day}.${exam.dateTime.month}.${exam.dateTime.year}';
    String time = '${exam.dateTime.hour}:${exam.dateTime.minute.toString().padLeft(2, '0')}';

    return Card(
      color: passed ? Colors.grey[300] : Colors.lightBlue[100],
      margin: const EdgeInsets.all(8),
      child: ListTile(
        title: Text(
          exam.subject,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.calendar_today, size: 16),
                Text(' $date  '),
                const Icon(Icons.access_time, size: 16),
                Text(' $time'),
              ],
            ),
            Row(
              children: [
                const Icon(Icons.room, size: 16),
                Text(' ${exam.rooms.join(', ')}'),
              ],
            ),
          ],
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => DetailsScreen(exam: exam)),
          );
        },
      ),
    );
  }
}
