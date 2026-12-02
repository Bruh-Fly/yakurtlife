abstract final class ActivityConstants {
  static const Map<String, double> activityMet = <String, double>{
    'Aerobics': 6.5,
    'Badminton': 5.5,
    'Basketball': 6.5,
    'Bicycling': 7.5,
    'Boxing': 7.8,
    'Calisthenics': 5.0,
    'Canoeing': 3.5,
    'Cleaning': 3.3,
    'Climbing stairs': 8.0,
    'Cooking': 2.0,
    'Cricket': 4.8,
    'Cycling': 7.5,
    'Dancing': 5.5,
    'Elliptical trainer': 5.0,
    'Fishing': 3.5,
    'Football / Soccer': 7.0,
    'Gardening': 3.8,
    'Golf': 4.8,
    'Gym workout': 5.0,
    'Hiking': 6.0,
    'Horse riding': 4.0,
    'Ice skating': 7.0,
    'Jump rope': 10.0,
    'Kayaking': 5.0,
    'Martial arts': 10.0,
    'Pilates': 3.0,
    'Rowing': 7.0,
    'Running': 9.8,
    'Skiing': 7.0,
    'Skating': 7.0,
    'Sleeping': 0.95,
    'Snowboarding': 5.3,
    'Stair machine': 8.0,
    'Swimming': 6.0,
    'Table tennis': 4.0,
    'Tai chi': 3.0,
    'Tennis': 7.3,
    'Volleyball': 4.0,
    'Walking': 3.5,
    'Water aerobics': 5.5,
    'Weight training': 5.0,
    'Work in yard': 4.0,
    'Yoga': 2.5,
  };

  static const List<String> distanceKeywords = <String>[
    'walking',
    'running',
    'jogging',
    'cycling',
    'bicycling',
    'swimming',
  ];

  static const List<String> moodEmojis = <String>[
    '',
    '😞',
    '😐',
    '🙂',
    '😊',
    '🤩',
  ];

  static String activityCharacter(String name) {
    final value = name.toLowerCase();
    if (value.contains('walk')) return '🚶';
    if (value.contains('run') || value.contains('jog')) return '🏃';
    if (value.contains('cycl') || value.contains('bike')) return '🚴';
    if (value.contains('swim')) return '🏊';
    if (value.contains('yoga')) return '🧘';
    if (value.contains('garden')) return '🧑‍🌾';
    if (value.contains('weight') || value.contains('strength')) return '🏋️';
    if (value.contains('dance')) return '💃';
    return '🤸';
  }
}
