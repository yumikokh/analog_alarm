import 'dart:math' as math;

class TimeUtils {
  static double degreesToRadians(double degrees) {
    return degrees * (math.pi / 180);
  }

  static double hoursToRadians(int hours, int minutes) {
    final totalMinutes = (hours % 12) * 60 + minutes;
    final degrees = (totalMinutes / 720) * 360 - 90;
    return degreesToRadians(degrees);
  }

  static double minutesToRadians(int minutes, int seconds) {
    final totalSeconds = minutes * 60 + seconds;
    final degrees = (totalSeconds / 3600) * 360 - 90;
    return degreesToRadians(degrees);
  }

  static double secondsToRadians(int seconds) {
    final degrees = (seconds / 60) * 360 - 90;
    return degreesToRadians(degrees);
  }

  static int radiansToHours(double radians) {
    double degrees = (radians * 180 / math.pi + 90) % 360;
    if (degrees < 0) degrees += 360;
    return ((degrees / 360) * 12).round() % 12;
  }

  static int radiansToMinutes(double radians) {
    double degrees = (radians * 180 / math.pi + 90) % 360;
    if (degrees < 0) degrees += 360;
    return ((degrees / 360) * 60).round() % 60;
  }
}