import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:pedometer/pedometer.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StepTrackerProvider with ChangeNotifier {
  // ---------------------- INTERNAL VALUES ----------------------
  StreamSubscription<StepCount>? _stepSub;

  int _todaySteps = 0;
  int _baselineSteps = 0;

  int _utPoints = 0;              // Lifetime UT Points
  int _todayEarnedPoints = 0;     // Points earned today
  int _completedGoals = 0;

  double _stepLengthCm = 78.0;
  double _weightKg = 70.0;

  int _lifetimeCompletedGoals = 0;

  // ✅ ADDED: date-based guard (persists across restarts)
  DateTime? _lastLifetimeGoalDate;

  // ---------------------- GETTERS ----------------------
  int get todaySteps => _todaySteps;
  int get utPoints => _utPoints;
  int get todayEarnedPoints => _todayEarnedPoints;
  int get completedGoals => _completedGoals;
  int get lifetimeCompletedGoals => _lifetimeCompletedGoals;

  double get distanceKm => (_todaySteps * _stepLengthCm / 100) / 1000;
  double get calories => _weightKg * distanceKm * 0.57;

  // ---------------------- INITIALIZATION ----------------------
  Future<void> init() async {
    await _loadSavedData();
    await handleDailyReset();
    await _startPedometer();
  }

  void _saveLifetimeGoals() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setInt("lifetimeGoals", _lifetimeCompletedGoals);
    prefs.setString(
      "lastLifetimeGoalDate",
      _lastLifetimeGoalDate?.toIso8601String() ?? "",
    );
  }

  /// ✅ SAFE: increments ONLY ONCE per day (even after restart)
  void addLifetimeGoalOnce() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    if (_lastLifetimeGoalDate == today) return;

    _lifetimeCompletedGoals++;
    _lastLifetimeGoalDate = today;

    notifyListeners();
    _saveLifetimeGoals();
  }

  // ---------------------- POINT MANAGEMENT ----------------------
  void setPoints(int points) {
    _utPoints = points;
    _savePoints();
    notifyListeners();
  }

  void addPoints(int pts) {
    _utPoints += pts;
    _savePoints();
    notifyListeners();
  }

  void deductPoints(int pts) {
    _utPoints -= pts;
    if (_utPoints < 0) _utPoints = 0;
    _savePoints();
    notifyListeners();
  }

  bool redeemProduct(int cost) {
    if (_utPoints >= cost) {
      deductPoints(cost);
      return true;
    }
    return false;
  }

  /// Add newly earned points for today + lifetime
  void updateDailyPoints(int newEarnedToday) {
    int additional = newEarnedToday - _todayEarnedPoints;

    if (additional > 0) {
      addPoints(additional);
      _todayEarnedPoints += additional;
      _saveTodayEarnedPoints();
      notifyListeners();
    }
  }

  void updateCompletedGoals(int value) {
    _completedGoals = value;
    notifyListeners();
  }

  // ---------------------- DAILY RESET ----------------------
  Future<void> handleDailyReset() async {
    final prefs = await SharedPreferences.getInstance();

    final String today = DateTime.now().toString().substring(0, 10);
    final String lastDay = prefs.getString("last_active_day") ?? "";

    if (today != lastDay) {
      _todaySteps = 0;
      _baselineSteps = 0;
      _todayEarnedPoints = 0;
      _completedGoals = 0;

      prefs.setInt("todaySteps", 0);
      prefs.setInt("todayEarnedPoints", 0);
      prefs.setString("last_active_day", today);

      notifyListeners();
    }
  }

  // ---------------------- DATA LOADING & SAVING ----------------------
  Future<void> _loadSavedData() async {
    final prefs = await SharedPreferences.getInstance();

    _utPoints = prefs.getInt("utPoints") ?? 0;
    _todayEarnedPoints = prefs.getInt("todayEarnedPoints") ?? 0;
    _lifetimeCompletedGoals = prefs.getInt("lifetimeGoals") ?? 0;

    final dateStr = prefs.getString("lastLifetimeGoalDate");
    if (dateStr != null && dateStr.isNotEmpty) {
      _lastLifetimeGoalDate = DateTime.parse(dateStr);
    }

    final savedSteps = prefs.getInt("todaySteps") ?? 0;
    final savedDate = prefs.getString("last_active_day");

    if (savedDate == null) {
      prefs.setString(
        "last_active_day",
        DateTime.now().toString().substring(0, 10),
      );
      _todaySteps = 0;
    } else {
      if (savedDate == DateTime.now().toString().substring(0, 10)) {
        _todaySteps = savedSteps;
      } else {
        _todaySteps = 0;
        prefs.setInt("todaySteps", 0);
      }
    }

    notifyListeners();
  }

  void _savePoints() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setInt("utPoints", _utPoints);
  }

  void _saveTodayEarnedPoints() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setInt("todayEarnedPoints", _todayEarnedPoints);
  }

  // ---------------------- PEDOMETER SETUP ----------------------
  Future<void> _startPedometer() async {
    var status = await Permission.activityRecognition.request();
    if (!status.isGranted) return;

    _stepSub = Pedometer.stepCountStream.listen((event) async {
      final totalDeviceSteps = event.steps;

      if (_baselineSteps == 0) {
        _baselineSteps = totalDeviceSteps - _todaySteps;
      }

      final todaySteps = totalDeviceSteps - _baselineSteps;

      if (todaySteps >= 0) {
        _todaySteps = todaySteps;

        final prefs = await SharedPreferences.getInstance();
        prefs.setInt("todaySteps", _todaySteps);

        notifyListeners();
      }
    }, onError: (err) {
      if (kDebugMode) print("Pedometer error: $err");
    });
  }

  @override
  void dispose() {
    _stepSub?.cancel();
    super.dispose();
  }
}