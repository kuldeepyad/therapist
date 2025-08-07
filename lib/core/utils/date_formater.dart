
class DateFormater{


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

}