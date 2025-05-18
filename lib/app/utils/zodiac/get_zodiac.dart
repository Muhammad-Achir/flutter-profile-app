import 'package:flutter_chat_app/app/utils/zodiac/zodiac_data.dart';

String getZodiac(DateTime birthday) {
  for (final entry in zodiacData) {
    final start = DateTime.parse(entry['start']);
    final end = DateTime.parse(entry['end']);

    if (birthday.isAfter(start.subtract(const Duration(days: 1))) &&
        birthday.isBefore(end.add(const Duration(days: 1)))) {
      return entry['zodiac'];
    }
  }
  return 'Zodiac not found';
}
