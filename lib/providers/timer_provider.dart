import 'dart:async' as async;
import 'package:flutter/foundation.dart';
import '../models/timer.dart';

class TimerProvider with ChangeNotifier {
  final List<Timer> _timers = [];
  async.Timer? _ticker;
  final Map<String, Timer> _runningTimers = {};

  List<Timer> get timers => List.unmodifiable(_timers);
  List<Timer> get runningTimers => _timers.where((timer) => timer.status == TimerStatus.running).toList();
  List<Timer> get completedTimers => _timers.where((timer) => timer.status == TimerStatus.completed).toList();
  List<Timer> get favoriteTimers => _timers.where((timer) => timer.isFavorite).toList();

  Timer? getTimerById(String id) {
    try {
      return _timers.firstWhere((timer) => timer.id == id);
    } catch (e) {
      return null;
    }
  }

  void addTimer(Timer timer) {
    _timers.add(timer);
    notifyListeners();
  }

  void updateTimer(Timer updatedTimer) {
    final index = _timers.indexWhere((timer) => timer.id == updatedTimer.id);
    if (index != -1) {
      _timers[index] = updatedTimer;
      notifyListeners();
    }
  }

  void deleteTimer(String timerId) {
    _timers.removeWhere((timer) => timer.id == timerId);
    _runningTimers.remove(timerId);
    notifyListeners();
  }

  void toggleFavorite(String timerId) {
    final index = _timers.indexWhere((timer) => timer.id == timerId);
    if (index != -1) {
      final timer = _timers[index];
      _timers[index] = timer.copyWith(isFavorite: !timer.isFavorite);
      notifyListeners();
    }
  }

  void startTimer(String timerId) {
    final index = _timers.indexWhere((timer) => timer.id == timerId);
    if (index != -1) {
      final timer = _timers[index];
      final now = DateTime.now();
      
      _timers[index] = timer.copyWith(
        status: TimerStatus.running,
        startedAt: now, // Always use current time when starting/resuming
      );
      
      _runningTimers[timerId] = _timers[index];
      
      if (_ticker == null) {
        _startTicker();
      }
      
      notifyListeners();
    }
  }

  void pauseTimer(String timerId) {
    final index = _timers.indexWhere((timer) => timer.id == timerId);
    if (index != -1) {
      final timer = _timers[index];
      final now = DateTime.now();
      final sessionTime = now.difference(timer.startedAt!);
      
      _timers[index] = timer.copyWith(
        status: TimerStatus.paused,
        totalTime: timer.totalTime + sessionTime,
        currentSessionTime: Duration.zero,
      );
      
      _runningTimers.remove(timerId);
      
      if (_runningTimers.isEmpty) {
        _stopTicker();
      }
      
      notifyListeners();
    }
  }

  void stopTimer(String timerId) {
    final index = _timers.indexWhere((timer) => timer.id == timerId);
    if (index != -1) {
      final timer = _timers[index];
      final now = DateTime.now();
      Duration totalTime = timer.totalTime;
      
      if (timer.status == TimerStatus.running) {
        final sessionTime = now.difference(timer.startedAt!);
        totalTime = timer.totalTime + sessionTime;
      }
      
      _timers[index] = timer.copyWith(
        status: TimerStatus.completed,
        completedAt: now,
        totalTime: totalTime,
        currentSessionTime: Duration.zero,
      );
      
      _runningTimers.remove(timerId);
      
      if (_runningTimers.isEmpty) {
        _stopTicker();
      }
      
      notifyListeners();
    }
  }

  void _startTicker() {
    _ticker = async.Timer.periodic(const Duration(seconds: 1), (timer) {
      final now = DateTime.now();
      bool hasChanges = false;
      
      for (final entry in _runningTimers.entries) {
        final timerId = entry.key;
        final timer = entry.value;
        
        if (timer.startedAt != null) {
          final sessionTime = now.difference(timer.startedAt!);
          final updatedTimer = timer.copyWith(currentSessionTime: sessionTime);
          
          final index = _timers.indexWhere((t) => t.id == timerId);
          if (index != -1) {
            _timers[index] = updatedTimer;
            _runningTimers[timerId] = updatedTimer;
            hasChanges = true;
          }
        }
      }
      
      if (hasChanges) {
        notifyListeners();
      }
    });
  }

  void _stopTicker() {
    _ticker?.cancel();
    _ticker = null;
  }

  @override
  void dispose() {
    _stopTicker();
    super.dispose();
  }
} 