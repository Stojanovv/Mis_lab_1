import 'package:flutter/material.dart';
import '../models/exam.dart';

class DetailsScreen extends StatelessWidget {
  final Exam exam;

  const DetailsScreen({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    String date = '${exam.dateTime.day}.${exam.dateTime.month}.${exam.dateTime.year}';
    String time = '${exam.dateTime.hour}:${exam.dateTime.minute.toString().padLeft(2, '0')}';

    Duration difference = exam.dateTime.difference(DateTime.now());
    String remaining;
    if (difference.isNegative) {
      remaining = 'Испитот е поминат';
    } else {
      int days = difference.inDays;
      int hours = difference.inHours % 24;
      remaining = '$days дена, $hours часа';
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(exam.subject),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              exam.subject,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                const Icon(Icons.calendar_today),
                Text('  Датум: $date', style: const TextStyle(fontSize: 18)),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                const Icon(Icons.access_time),
                Text('  Време: $time', style: const TextStyle(fontSize: 18)),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                const Icon(Icons.room),
                Expanded(child: Text('  Простории: ${exam.rooms.join(', ')}', style: const TextStyle(fontSize: 18))),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                const Icon(Icons.timer),
                Expanded(child: Text('  Преостанува: $remaining', style: const TextStyle(fontSize: 18))),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
