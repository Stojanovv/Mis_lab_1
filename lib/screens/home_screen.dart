import 'package:flutter/material.dart';
import '../models/exam.dart';
import '../widgets/exam_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<Exam> exams = [
      Exam(subject: 'Мобилни информациски системи', dateTime: DateTime(2026, 12, 18, 9, 0), rooms: ['Лаб 215', 'Лаб 200АБ']),
      Exam(subject: 'Пресметување во облак', dateTime: DateTime(2027, 1, 15, 12, 0), rooms: ['Лаб 138']),
      Exam(subject: 'Вовед во наука на податоци', dateTime: DateTime(2026, 11, 28, 10, 0), rooms: ['Лаб 117','Лаб 138']),
      Exam(subject: 'Математика 1', dateTime: DateTime(2027, 1, 25, 8, 0), rooms: ['Анфитеатар', 'Б2.2']),
      Exam(subject: 'Математика 3', dateTime: DateTime(2026, 12, 5, 14, 0), rooms: ['223','225']),
      Exam(subject: 'Дискретна математика', dateTime: DateTime(2027, 1, 18, 11, 0), rooms: ['223', '225']),
      Exam(subject: 'Алгоритми и податочни структури', dateTime: DateTime(2026, 12, 10, 9, 30), rooms: ['Лаб 215']),
      Exam(subject: 'Објектно-ориентирано програмирање', dateTime: DateTime(2027, 2, 2, 13, 0), rooms: ['Лаб 2', 'Лаб 3']),
      Exam(subject: 'Вештачка интелигенција', dateTime: DateTime(2027, 1, 29, 10, 0), rooms: ['315']),
      Exam(subject: 'Софтверско инженерство', dateTime: DateTime(2026, 12, 18, 15, 0), rooms: ['Б3.2']),
    ];

    exams.sort((a, b) => a.dateTime.compareTo(b.dateTime));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Распоред за испити - 231210'),
        backgroundColor: Colors.blue,
      ),
      body: ListView.builder(
        itemCount: exams.length,
        itemBuilder: (context, index) {
          return ExamCard(exam: exams[index]);
        },
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(15),
        color: Colors.blue,
        child: Text(
          'Вкупно испити: ${exams.length}',
          textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.white, fontSize: 18),
        ),
      ),
    );
  }
}
