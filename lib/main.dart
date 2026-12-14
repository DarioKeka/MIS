import 'package:flutter/material.dart';
import 'models/exam.dart';
import 'screens/exam_list_screen.dart';

void main() {
  runApp(const ExamScheduleApp());
}

class ExamScheduleApp extends StatelessWidget {
  const ExamScheduleApp({super.key});

  static final List<Exam> _sampleExams = [
    Exam(
      subjectName: 'Мобилни информациски системи',
      dateTime: DateTime(2026, 12, 18, 9, 0),
      classrooms: ['Лаб 138'],
    ),
    Exam(
      subjectName: 'Бази на податоци',
      dateTime: DateTime(2026, 11, 18, 10, 30),
      classrooms: ['Лаб 2', 'Лаб 3', 'Лаб 13', 'Лаб 117'],
    ),
    Exam(
      subjectName: 'Алгоритми и податочни структури',
      dateTime: DateTime(2026, 12, 10, 12, 0),
      classrooms: ['Лаб 2', 'Лаб 3', 'Лаб 13', 'Лаб 138'],
    ),
    Exam(
      subjectName: 'Оперативни системи',
      dateTime: DateTime(2026, 11, 28, 8, 30),
      classrooms: ['Лаб 117', 'Лаб 13', 'Лаб 138'],
    ),
    Exam(
      subjectName: 'Компјутерски мрежи и безбедност',
      dateTime: DateTime(2026, 12, 22, 11, 0),
      classrooms: ['Лаб 215', 'Лаб 2', 'Лаб 3'],
    ),
    Exam(
      subjectName: 'Веб програмирање',
      dateTime: DateTime(2026, 11, 15, 13, 0),
      classrooms: ['Лаб 117', 'Лаб 138'],
    ),
    Exam(
      subjectName: 'Програмирање на видео игри',
      dateTime: DateTime(2026, 12, 28, 9, 30),
      classrooms: ['Лаб 200АБ', 'Лаб 200В'],
    ),
    Exam(
      subjectName: 'Софтверско инженерство',
      dateTime: DateTime(2026, 12, 14, 14, 0),
      classrooms: ['Лаб 117', 'Лаб 138'],
    ),
    Exam(
      subjectName: 'Дискретна математика',
      dateTime: DateTime(2026, 11, 10, 9, 0),
      classrooms: ['Амфитеатар МФ'],
    ),
    Exam(
      subjectName: 'Објектно-ориентирано програмирање',
      dateTime: DateTime(2027, 1, 9, 10, 0),
      classrooms: ['Лаб 138', 'Лаб 13', 'Лаб 315', 'Лаб 117'],
    ),
    Exam(
      subjectName: 'Веројатност и статистика',
      dateTime: DateTime(2027, 1, 15, 12, 30),
      classrooms: ['Лаб 215'],
    ),
    Exam(
      subjectName: 'Вовед во науката за податоци',
      dateTime: DateTime(2027, 2, 04, 09, 00),
      classrooms: ['Лаб 13', 'Лаб 2', 'Лаб 3', 'Лаб 138', 'Лаб 215'],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Распоред за испити',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: ExamListScreen(
        indexNumber: '211249', 
        exams: _sampleExams,
      ),
    );
  }
}