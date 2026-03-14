import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class HomeController extends GetxController {
  DateTime fromDate = DateTime.now();
  DateTime toDate = DateTime.now();
  String age = '';

  void calculateAgeExact(DateTime birthDate, DateTime currentDate) {
    int years = currentDate.year - birthDate.year;
    int months = currentDate.month - birthDate.month;
    int days = currentDate.day - birthDate.day;

    if (days < 0) {
      months--;
      // Calculate the number of days in the previous month
      DateTime previousMonth = DateTime(currentDate.year, currentDate.month, 0);
      days += previousMonth.day;
    }

    if (months < 0) {
      years--;
      months += 12;
    }

    age = '$years years, $months months, $days days';
    update();
  }
}
