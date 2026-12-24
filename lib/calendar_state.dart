import 'event.dart';

class CalendarState {
  final List<Event> events = [];

  DateTime selectedDate = DateTime.now();

  DateTime get shownMonth => DateTime(selectedDate.year, selectedDate.month);

  List<Event> get selectedEvents =>
      eventsOn(selectedDate).toList()
        ..sort((a, b) => a.startMinutes.compareTo(b.startMinutes));

  Iterable<Event> eventsOn(DateTime date) =>
      events.where((event) => isSameDay(event.date, date));

  void selectDate(DateTime date) {
    selectedDate = date;
  }

  void selectMonth(int year, int month) {
    selectDate(DateTime(year, month));
  }

  void changeMonth(int step) {
    final month = DateTime(selectedDate.year, selectedDate.month + step);
    final today = DateTime.now();
    if (month.year == today.year && month.month == today.month) {
      selectDate(DateTime(today.year, today.month, today.day));
    } else {
      selectDate(month);
    }
  }

  void addEvent(Event event) {
    events.add(event);
    selectDate(event.date);
  }

  void updateEvent(Event event) {
    final index = events.indexWhere((item) => item.id == event.id);
    if (index >= 0) events[index] = event;
    selectDate(event.date);
  }

  void deleteEvent(int id) {
    events.removeWhere((event) => event.id == id);
  }
}
