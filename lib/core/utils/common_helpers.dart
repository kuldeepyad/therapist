import 'dart:math';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

int calculateAge(String birthDateString) {
  DateTime birthDate = DateTime.parse(birthDateString);
  DateTime today = DateTime.now();

  int age = today.year - birthDate.year;

  if (today.month < birthDate.month ||
      (today.month == birthDate.month && today.day < birthDate.day)) {
    age--;
  }

  return age;
}

double calculateDistance(
    String lat1Str, String lon1Str, String lat2Str, String lon2Str) {
  const double radiusOfEarthKm = 6371;

  // Parse string inputs to double
  double lat1 = double.parse(lat1Str);
  double lon1 = double.parse(lon1Str);
  double lat2 = double.parse(lat2Str);
  double lon2 = double.parse(lon2Str);

  // Convert latitude and longitude from degrees to radians
  double lat1Rad = lat1 * pi / 180;
  double lon1Rad = lon1 * pi / 180;
  double lat2Rad = lat2 * pi / 180;
  double lon2Rad = lon2 * pi / 180;

  // Calculate differences
  double latDiff = lat2Rad - lat1Rad;
  double lonDiff = lon2Rad - lon1Rad;

  // Apply the Haversine formula
  double a = sin(latDiff / 2) * sin(latDiff / 2) +
      cos(lat1Rad) * cos(lat2Rad) * sin(lonDiff / 2) * sin(lonDiff / 2);

  double c = 2 * atan2(sqrt(a), sqrt(1 - a));

  // Calculate the distance
  double distance = radiusOfEarthKm * c;

  // Correctly round off to 2 decimal places
  return (distance * 100).roundToDouble() / 100;
}

String calculateWeeklyAmount(String amount, String duration) {
  // Parse the amount to double
  double parsedAmount = double.parse(amount);
  int days;

  debugPrint("amount: $amount, duration: $duration");

  // Normalize the duration to handle case-insensitive matching
  String normalizedDuration = duration.toLowerCase();

  // Determine the number of days based on the given duration
  if (normalizedDuration.contains("weekly")) {
    days = 7;
  } else if (normalizedDuration.contains("monthly")) {
    days = 30;
  } else if (normalizedDuration.contains("quarterly")) {
    days = 90;
  } else if (normalizedDuration.contains("half-yearly")) {
    days = 180;
  } else if (normalizedDuration.contains("annually")) {
    days = 365;
  } else {
    throw ArgumentError("Unsupported duration format: $duration");
  }

  // Calculate the per-week amount (assume 7 days per week)
  double perWeekAmount = (parsedAmount / days) * 7;

  // Return the per-week amount formatted to two decimal places
  return perWeekAmount.toStringAsFixed(2);
}

String calculateSavings(String pricePerPc, String priceForNPcs, String n) {
  // Extract the numeric part from `n` using RegExp
  final RegExp regex = RegExp(r'\d+');
  final match = regex.firstMatch(n);
  if (match == null) {
    return "";
  }

  // Convert extracted values to numeric types
  int quantity = int.parse(match.group(0)!);
  double pricePerPcDouble = double.parse(pricePerPc);
  double priceForNPcsDouble = double.parse(priceForNPcs);

  // Calculate total price if purchased individually
  double totalIndividualPrice = pricePerPcDouble * quantity;

  // Calculate savings
  double savings = totalIndividualPrice - priceForNPcsDouble;

  // Calculate percentage savings
  double percentageSaved = (savings / totalIndividualPrice) * 100;

  // Format the result
  return savings > 0
      ? "save ${percentageSaved.toStringAsFixed(0)}%"
      : "save 0%";
}

String timeAgo(DateTime dateTime) {
  final now = DateTime.now();
  final difference = now.difference(dateTime);
  if (difference.inMinutes < 1) {
    return 'Just now'; // Special case for less than a minute ago
  } else if (difference.inMinutes < 60) {
    return '${difference.inMinutes} min ago';
  } else if (difference.inHours < 24) {
    return '${difference.inHours} hour${difference.inHours > 1 ? 's' : ''} ago';
  } else if (difference.inDays < 7) {
    return '${difference.inDays} day${difference.inDays > 1 ? 's' : ''} ago';
  } else {
    return '${dateTime.day.toString().padLeft(2, '0')}-${dateTime.month.toString().padLeft(2, '0')}-${dateTime.year}';
  }
}

String timeAgoFromString(String dateString) {
  // Parse the input date string into a DateTime object
  final dateTime = DateTime.parse(dateString);
  final now = DateTime.now();
  final difference = now.difference(dateTime);

  if (difference.inMinutes < 60) {
    return '${difference.inMinutes} min ago';
  } else if (difference.inHours < 24) {
    return '${difference.inHours} hour${difference.inHours > 1 ? 's' : ''} ago';
  } else if (difference.inDays < 7) {
    return '${difference.inDays} day${difference.inDays > 1 ? 's' : ''} ago';
  } else {
    return '${dateTime.day.toString().padLeft(2, '0')}-${dateTime.month.toString().padLeft(2, '0')}-${dateTime.year}';
  }
}

String formatTime(DateTime dateTime) {
  final DateFormat formatter = DateFormat('hh:mm a');
  return formatter.format(dateTime);
}

String formatDate(DateTime dateTime) {
  final DateFormat formatter = DateFormat('dd-MMM-yyyy');
  return formatter.format(dateTime);
}

String formatDateStr(String dateString) {
  final dateTime = DateTime.parse(dateString);
  final DateFormat formatter = DateFormat('dd-MMM-yyyy');
  return formatter.format(dateTime);
}

String formatSecondsToMinutes(int seconds) {
  int minutes = seconds ~/ 60; // Integer division
  int remainingSeconds = seconds % 60; // Remainder

  if (minutes > 0) {
    return remainingSeconds > 0 ? "$minutes min $remainingSeconds sec" : "$minutes min";
  } else {
    return "$remainingSeconds sec";
  }
}

String calculateDuration(DateTime start, DateTime end) {
  Duration diff = end.difference(start);

  if (diff.inSeconds < 60) {
    return "${diff.inSeconds} sec${diff.inSeconds == 1 ? '' : 's'}";
  } else if (diff.inMinutes < 60) {
    return "${diff.inMinutes} min${diff.inMinutes == 1 ? '' : 's'}";
  } else if (diff.inHours < 24) {
    return "${diff.inHours} hr${diff.inHours == 1 ? '' : 's'}";
  } else if (diff.inDays < 7) {
    return "${diff.inDays} day${diff.inDays == 1 ? '' : 's'}";
  } else {
    int weeks = diff.inDays ~/ 7;
    return "$weeks week${weeks == 1 ? '' : 's'}";
  }
}

String calculateTimeLeft(String endDateTime) {
  final dateTimeFormat = DateFormat('yyyy-MM-dd HH:mm:ss');
  DateTime end = dateTimeFormat.parse(endDateTime);
  DateTime now = DateTime.now();
  Duration difference = end.difference(now);

  if (difference.isNegative || difference.inSeconds == 0) {
    return "See Plans";
  }

  int days = difference.inDays;
  int hours = difference.inHours % 24;
  int minutes = difference.inMinutes % 60;

  if (days >= 1) {
    // Format as "1d16h" if 1 or more days are left
    return '${days}d${hours}h';
  } else {
    // Format as "16h36m" if less than one day is left
    return '${hours}h${minutes}m';
  }
}


bool isValidFutureDateTime(String dateTime) {
  // Check for the invalid date-time format "0000-00-00 00:00:00"
  if (dateTime == "0000-00-00 00:00:00") {
    return false;
  }
  try {
    final dateTimeFormat = DateFormat('yyyy-MM-dd HH:mm:ss');
    DateTime parsedDateTime = dateTimeFormat.parse(dateTime);
    DateTime now = DateTime.now();
    return parsedDateTime.isAfter(now);
  } catch (e) {
    return false;
  }
}

String formatChatDate(DateTime dateTime) {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final dateToFormat = DateTime(dateTime.year, dateTime.month, dateTime.day);
  final difference = today.difference(dateToFormat).inDays;

  if (difference == 0) {
    return 'Today';
  } else if (difference == 1) {
    return 'Yesterday';
  } else if (difference < 7) {
    return '$difference days ago';
  } else {
    final DateFormat formatter = DateFormat('dd MMM yy');
    return formatter.format(dateTime);
  }
}

String formatNotificationDate(String dateString) {
  // Parse the input date string into a DateTime object
  final dateTime = DateTime.parse(dateString);

  // Use DateFormat for the desired uppercase format
  final DateFormat formatter = DateFormat('MMM dd, EEEE yyyy');
  final formattedDate = formatter.format(dateTime).toUpperCase();
  return formattedDate;
}

Color hexStringToColor(String hex) {
  if (hex.isEmpty) {
    return Color(int.parse("0xFFF82E4B")); // Default color (F82E4B)
  }

  hex = hex.replaceAll("#", "");
  return Color(int.parse("0xFF$hex"));
}

int createUniqueId() {
  return DateTime.now().millisecondsSinceEpoch.remainder(100000);
}

int calculateDaysFromNow(String endDate) {
  final dateFormat = DateFormat('yyyy-MM-dd');

  DateTime end = dateFormat.parse(endDate);

  DateTime currentDate = DateTime.now();
  DateTime today =
      DateTime(currentDate.year, currentDate.month, currentDate.day);

  int daysLeft = end.difference(today).inDays;

  return daysLeft;
}

///Message Formatters
/*/// Processes the message by normalizing and redacting mobile numbers.
String processMessage(String message) {
  // Normalize word-based numbers to digits
  String normalizedMessage = normalizeMessage(message);

  // Redact detected mobile numbers
  return redactMobileNumbers(normalizedMessage);
}

/// Checks if the message contains a mobile number.
bool containsMobileNumber(String message) {
  String normalizedMessage = normalizeMessage(message);

  final mobileNumberRegex = RegExp(
    r'\b((\+?\d{1,3}[-.\s]?)?(\(?\d{3}\)?[-.\s]?)\d{3}[-.\s]?\d{4})\b',
  );

  return mobileNumberRegex.hasMatch(normalizeMessage(normalizedMessage));
}

/// Normalizes a message by converting word-based numbers to digits.
String normalizeMessage(String message) {
  final wordToDigit = {
    "zero": "0",
    "one": "1",
    "two": "2",
    "three": "3",
    "four": "4",
    "five": "5",
    "six": "6",
    "seven": "7",
    "eight": "8",
    "nine": "9",
  };

  // Replace words with digits
  wordToDigit.forEach((word, digit) {
    message =
        message.replaceAll(RegExp('\\b$word\\b', caseSensitive: false), digit);
  });

  return message;
}

/// Redacts mobile numbers from a message.
String redactMobileNumbers(String message) {
  final mobileNumberRegex = RegExp(
    r'\b((\+?\d{1,3}[-.\s]?)?(\(?\d{3}\)?[-.\s]?)\d{3}[-.\s]?\d{4})\b',
  );

  return message.replaceAll(mobileNumberRegex, '**********');
}*/


/// Processes the message by normalizing and redacting any numeric content.
String processMessage(String message) {
  // Normalize word-based numbers to digits
  String normalizedMessage = normalizeMessage(message);

  // Redact all numeric content
  return redactAllNumbers(normalizedMessage);
}

/// Normalizes a message by converting word-based numbers to digits.
String normalizeMessage(String message) {
  final wordToDigit = {
    "zero": "0",
    "one": "1",
    "two": "2",
    "three": "3",
    "four": "4",
    "five": "5",
    "six": "6",
    "seven": "7",
    "eight": "8",
    "nine": "9",
  };

  // Replace words with digits
  wordToDigit.forEach((word, digit) {
    message =
        message.replaceAll(RegExp('\\b$word\\b', caseSensitive: false), digit);
  });

  return message;
}

/// Redacts all numbers (numeric or word-based) from a message.
String redactAllNumbers(String message) {
  // Regex to match numbers (digits, word-based, or mixed with text)
  final numberRegex = RegExp(
    r'(?<!\w)(\d+|zero|one|two|three|four|five|six|seven|eight|nine|[-.\s\d]+)(?!\w)',
    caseSensitive: false,
  );

  // Replace matches with a corresponding number of stars
  return message.replaceAllMapped(numberRegex, (match) {
    // Count the number of characters in the match
    return '*' * match.group(0)!.length;
  });
}

/// Checks if the message contains any numeric content.
bool containsMobileNumber(String message) {
  String normalizedMessage = normalizeMessage(message);

  final numberRegex = RegExp(
    r'(?<!\w)(\d+|zero|one|two|three|four|five|six|seven|eight|nine|[-.\s\d]+)(?!\w)',
    caseSensitive: false,
  );

  return numberRegex.hasMatch(normalizedMessage);
}
