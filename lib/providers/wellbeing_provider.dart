import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';

final wellbeingProvider = StateNotifierProvider<WellbeingNotifier, WellbeingData>((ref) {
  return WellbeingNotifier();
});

class WellbeingData {
  final double dailyScreenTime; // in hours
  final double lifeExpectancy; // in years
  final List<double> screenTimeHistory; // last 7 days

  WellbeingData({
    required this.dailyScreenTime,
    this.lifeExpectancy = 75,
    required this.screenTimeHistory,
  });

  WellbeingData copyWith({
    double? dailyScreenTime,
    double? lifeExpectancy,
    List<double>? screenTimeHistory,
  }) {
    return WellbeingData(
      dailyScreenTime: dailyScreenTime ?? this.dailyScreenTime,
      lifeExpectancy: lifeExpectancy ?? this.lifeExpectancy,
      screenTimeHistory: screenTimeHistory ?? this.screenTimeHistory,
    );
  }

  double getYearsLostToday() {
    return (dailyScreenTime * lifeExpectancy) / 24;
  }

  double getYearsLostThisWeek() {
    double totalHours = screenTimeHistory.fold(0, (sum, hours) => sum + hours);
    return (totalHours * lifeExpectancy) / (24 * 7);
  }

  String getWarningMessage() {
    final yearsLost = getYearsLostToday();
    if (yearsLost > 1.0) {
      return '⚠️ Wow! ${yearsLost.toStringAsFixed(3)} years lost today to screen time!';
    } else if (yearsLost > 0.5) {
      return '⚠️ ${(yearsLost * 365).toStringAsFixed(0)} days lost annually at this rate';
    } else if (yearsLost > 0.1) {
      return '✓ Average screen time usage';
    } else {
      return '✓ Great job controlling screen time!';
    }
  }
}

class WellbeingNotifier extends StateNotifier<WellbeingData> {
  late Box<dynamic> _wellbeingBox;

  WellbeingNotifier() : super(
    WellbeingData(
      dailyScreenTime: 0,
      screenTimeHistory: [],
    ),
  ) {
    _initBox();
  }

  Future<void> _initBox() async {
    try {
      _wellbeingBox = Hive.box('wellbeing');
      _loadData();
    } catch (_) {
      // Box might not exist yet
    }
  }

  void _loadData() {
    try {
      final screenTime = _wellbeingBox.get('daily_screen_time', defaultValue: 0.0) as double;
      final lifeExpectancy = _wellbeingBox.get('life_expectancy', defaultValue: 75.0) as double;
      final history = List<double>.from(
        _wellbeingBox.get('screen_time_history', defaultValue: []) ?? [],
      );

      state = WellbeingData(
        dailyScreenTime: screenTime,
        lifeExpectancy: lifeExpectancy,
        screenTimeHistory: history,
      );
    } catch (_) {
      // Use default values
    }
  }

  Future<void> updateDailyScreenTime(double hours) async {
    await _wellbeingBox.put('daily_screen_time', hours);
    _loadData();
  }

  Future<void> recordScreenTime(double hours) async {
    final history = [...state.screenTimeHistory, hours];
    // Keep only last 7 days
    if (history.length > 7) {
      history.removeAt(0);
    }
    await _wellbeingBox.put('screen_time_history', history);
    _loadData();
  }

  Future<void> setLifeExpectancy(double years) async {
    await _wellbeingBox.put('life_expectancy', years);
    _loadData();
  }
}
