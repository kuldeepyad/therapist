import 'package:intl/intl.dart';

import '../error/app_failures.dart';

String mapFailureToMessage(Failure failure) {
  switch (failure) {
    case ServerFailure():
      return 'Server Error: ${failure.message}';
    case NetworkFailure():
      return 'Network Error: ${failure.message}';
    default:
      return 'Unexpected Error';
  }
}

DateTime parseTime(String timeString, DateTime date) {
  final parts = timeString.split(':');
  return DateTime(
    date.year,
    date.month,
    date.day,
    int.parse(parts[0]),
    int.parse(parts[1]),
    int.parse(parts[2]),
  );
}


String convert12Hour(String time24) {
  // Split the time string into hours, minutes, and seconds
  final parts = time24.split(":");
  int hour = int.parse(parts[0]);
  String minutes = parts[1];

  // Determine AM or PM
  String period = hour >= 12 ? "PM" : "AM";

  // Convert hour to 12-hour format
  hour = hour % 12 == 0 ? 12 : hour % 12;

  // Return formatted string
  return "$hour:$minutes $period";
}

String convert12Hour2(String time24) {
  // Split the time string into hours, minutes, and seconds
  final parts = time24.split(":");
  int hour = int.parse(parts[0]);
  String minutes = parts[1];

  // Determine AM or PM
  String period = hour >= 12 ? "PM" : "AM";

  // Convert hour to 12-hour format
  hour = hour % 12 == 0 ? 12 : hour % 12;

  // Return formatted string
  return "$hour:$minutes";
}

String calculateExperience(DateTime startDate) {
  DateTime now = DateTime.now();
  int totalMonths = (now.year - startDate.year) * 12 + (now.month - startDate.month);
  double experienceInYears = totalMonths / 12;

  return experienceInYears % 1 == 0
      ? experienceInYears.toInt().toString() // Return integer if .0
      : experienceInYears.toStringAsFixed(1); // Return decimal otherwise
}


String getTime(String rawTime) {
  DateTime dateTime = DateTime.parse(rawTime).toLocal();

  int hour = dateTime.hour > 12 ? dateTime.hour - 12 : dateTime.hour == 0 ? 12 : dateTime.hour;
  String period = dateTime.hour >= 12 ? "PM" : "AM";
  String minute = dateTime.minute.toString().padLeft(2, '0');

  return "$hour:$minute $period";
}

String formatDateTimeToUTC(DateTime dateTime) {
  return DateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'").format(dateTime.toUtc());
}

bool isSameDate(DateTime date1, DateTime date2) {
  return date1.year == date2.year &&
      date1.month == date2.month &&
      date1.day == date2.day;
}

bool isSameTime(DateTime date1, DateTime date2) {
  return date1.year == date2.year &&
      date1.month == date2.month &&
      date1.day == date2.day &&
      date1.hour == date2.hour &&
      date1.minute == date2.minute;
}