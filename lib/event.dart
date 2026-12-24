import 'package:flutter/material.dart';

enum EventCategory {
  work('Работа', Colors.blue),
  study('Учёба', Colors.green),
  personal('Личное', Colors.orange),
  other('Другое', Colors.purple);

  const EventCategory(this.label, this.color);

  final String label;
  final MaterialColor color;
}

class Event {
  final int id;
  String title;
  DateTime date;
  TimeOfDay startTime;
  TimeOfDay endTime;
  EventCategory category;

  Event({
    required this.id,
    required this.title,
    required this.date,
    required this.startTime,
    required this.endTime,
    this.category = EventCategory.work,
  });

  int get startMinutes => startTime.hour * 60 + startTime.minute;
  int get endMinutes => endTime.hour * 60 + endTime.minute;
}


bool isSameDay(DateTime a, DateTime b) {
  return a.year == b.year && a.month == b.month && a.day == b.day;
}

String formatDate(DateTime date) {
  final day = date.day.toString().padLeft(2, '0');
  final month = date.month.toString().padLeft(2, '0');
  return '$day.$month.${date.year}';
}

String formatTime(TimeOfDay time) {
  final hour = time.hour.toString().padLeft(2, '0');
  final minute = time.minute.toString().padLeft(2, '0');
  return '$hour:$minute';
}