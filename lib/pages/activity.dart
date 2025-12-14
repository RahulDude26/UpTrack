import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:UpTrack/providers/data_provider.dart';

/// ------------------------------------------------------
/// MODEL: DAILY GOAL
/// ------------------------------------------------------
class DailyGoal {
  final String title;
  final double progress;
  final double goal;
  final int points;
  bool completed;
  bool counted; // prevents multiple lifetime increments

  DailyGoal({
    required this.title,
    required this.progress,
    required this.goal,
    required this.points,
    this.completed = false,
    this.counted = false,
  });
}

/// ------------------------------------------------------
/// MAIN PAGE
/// ------------------------------------------------------
class StepCounterPage extends StatefulWidget {
  const StepCounterPage({Key? key}) : super(key: key);

  @override
  State<StepCounterPage> createState() => _StepCounterPageState();
}

class _StepCounterPageState extends State<StepCounterPage> {
  /// ------------------------------------------------------
  /// SMOOTH COLOR FUNCTION  (Yellow → Green → Blue)
  /// ------------------------------------------------------
  Color _lerp(Color a, Color b, double t) => Color.lerp(a, b, t)!;

  Color _colorAlongYellowGreenBlue(double t) {
    t = t.clamp(0.0, 1.0);

    const yellow = Color(0xFFFFEB3B);
    const green = Color(0xFF4CAF50);
    const blue = Color(0xFF2196F3);

    if (t <= 0.5) {
      return _lerp(yellow, green, t * 2.0);
    } else {
      return _lerp(green, blue, (t - 0.5) * 2.0);
    }
  }

  /// ------------------------------------------------------
  /// DAILY GOAL LIST BASED ON LEVEL
  /// ------------------------------------------------------
  List<DailyGoal> getDailyGoals(
      String level, int steps, double calories, double distance) {
    if (level == "Moderate") {
      return [
        DailyGoal(
          title: "Complete 12,000 steps",
          progress: steps.toDouble(),
          goal: 12000,
          points: 125,
          completed: steps >= 12000,
        ),
        DailyGoal(
          title: "Burn 600 calories",
          progress: calories,
          goal: 600,
          points: 100,
          completed: calories >= 600,
        ),
        DailyGoal(
          title: "Travel 7 km distance",
          progress: distance,
          goal: 7,
          points: 75,
          completed: distance >= 7,
        ),
      ];
    }

    if (level == "Peak") {
      return [
        DailyGoal(
          title: "Complete 15,000 steps",
          progress: steps.toDouble(),
          goal: 15000,
          points: 150,
          completed: steps >= 15000,
        ),
        DailyGoal(
          title: "Burn 700 calories",
          progress: calories,
          goal: 700,
          points: 120,
          completed: calories >= 700,
        ),
        DailyGoal(
          title: "Travel 10 km distance",
          progress: distance,
          goal: 10,
          points: 100,
          completed: distance >= 10,
        ),
      ];
    }

    // BASIC LEVEL
    return [
      DailyGoal(
        title: "Complete 10,000 steps",
        progress: steps.toDouble(),
        goal: 10000,
        points: 100,
        completed: steps >= 10000,
      ),
      DailyGoal(
        title: "Burn 500 calories",
        progress: calories,
        goal: 500,
        points: 75,
        completed: calories >= 500,
      ),
      DailyGoal(
        title: "Travel 5 km distance",
        progress: distance,
        goal: 5,
        points: 50,
        completed: distance >= 5,
      ),
    ];
  }

  /// Calculate earned UT points
  int calculateEarnedPoints(List<DailyGoal> goals) {
    int totalPoints = 0;

    for (var g in goals) {
      double percent = (g.progress / g.goal).clamp(0.0, 1.0);
      totalPoints += (percent * g.points).toInt();
    }

    return totalPoints;
  }

  /// ------------------------------------------------------
  /// BUILD UI
  /// ------------------------------------------------------
  @override
  Widget build(BuildContext context) {
    return Consumer<StepTrackerProvider>(
      builder: (context, provider, _) {
        final steps = provider.todaySteps;
        final calories = provider.calories;
        final distance = provider.distanceKm;

        const levels = ["Basic", "Moderate", "Peak"];
        const goalsPerLevel = 20;

        // Final level
        int levelIndex =
        (provider.lifetimeCompletedGoals ~/ goalsPerLevel).clamp(0, 2);
        String currentLevel = levels[levelIndex];

        final goals = getDailyGoals(
          currentLevel,
          steps,
          calories,
          distance,
        );

        // Earn points
        final todayEarned = calculateEarnedPoints(goals);
        provider.updateDailyPoints(todayEarned);

        // Count lifetime goals safely
        for (var g in goals) {
          if (g.completed && !g.counted) {
            provider.addLifetimeGoalOnce();
            g.counted = true;
          }
        }

        return Scaffold(
          backgroundColor: const Color(0xff0D0D0D),
          body: SafeArea(
            child: Column(
              children: [
                _buildHeader(provider.utPoints),
                const SizedBox(height: 10),

                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      children: [
                        _buildDailyGoalsCard(goals),
                        const SizedBox(height: 16),

                        _buildTodayActivityCard(
                            steps, calories, distance),
                        const SizedBox(height: 16),

                        _buildDailyGoalsBigProgressCard(goals),
                        const SizedBox(height: 16),

                        _buildUtPointsCard(todayEarned),
                        const SizedBox(height: 16),

                        _buildLevelCard(
                          provider.lifetimeCompletedGoals,
                          levels,
                          currentLevel,
                          goalsPerLevel,
                        ),

                        const SizedBox(height: 16),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  /// ------------------------------------------------------
  /// HEADER
  /// ------------------------------------------------------
  Widget _buildHeader(int utPoints) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                "Activity",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 4),
              Text(
                "Live Tracking",
                style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14),
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(
                horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: Color(0xFFFF8A00),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              "$utPoints UTP",
              style: const TextStyle(
                  color: Color(0xff0D0D0D),
                  fontWeight: FontWeight.bold,
                  fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }

  /// ------------------------------------------------------
  /// DAILY GOALS LIST
  /// ------------------------------------------------------
  Widget _buildDailyGoalsCard(List<DailyGoal> goals) {
    return Container(
      decoration: BoxDecoration(
        color: Color(0xff1A1A1A),
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Daily Goals",
            style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          ...goals.map((g) => _buildCircularGoalItem(g)).toList(),
        ],
      ),
    );
  }

  Widget _buildCircularGoalItem(DailyGoal g) {
    double percent = (g.progress / g.goal).clamp(0.0, 1.0);

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          SizedBox(
            width: 71,
            height: 71,
            child: Stack(
              fit: StackFit.expand,
              children: [
                CircularProgressIndicator(
                  value: percent,
                  strokeWidth: 6,
                  backgroundColor: Colors.grey.shade900,
                  valueColor:
                  const AlwaysStoppedAnimation(Color(0xFFFF8A00)),
                ),
                Center(
                  child: Text(
                    "${(percent * 100).toInt()}%",
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  g.title,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w600),
                ),
                if (g.completed) ...[
                  const SizedBox(height: 4),
                  const Text(
                    "Completed",
                    style: TextStyle(
                        color: Colors.green,
                        fontSize: 12,
                        fontWeight: FontWeight.w600),
                  )
                ]
              ],
            ),
          ),

          Row(
            children: [
              Text(
                "${g.points} pts",
                style: const TextStyle(
                    color: Color(0xFFFF8A00),
                    fontWeight: FontWeight.w600),
              ),
              const SizedBox(width: 6),
              Icon(
                g.completed ? Icons.check_circle : Icons.radio_button_unchecked,
                color: g.completed ? Colors.green : Colors.grey,
                size: 20,
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// ------------------------------------------------------
  /// OVERALL GOALS PROGRESS
  /// ------------------------------------------------------
  Widget _buildDailyGoalsBigProgressCard(List<DailyGoal> goals) {
    double total = goals.fold(
      0,
          (sum, g) =>
      sum + (g.progress / g.goal).clamp(0.0, 1.0),
    );

    double avg = (total / goals.length).clamp(0.0, 1.0);
    int percent = (avg * 100).toInt();
    bool allCompleted = goals.every((g) => g.completed);

    String message(int p) {
      if (p >= 100) return "Goals Achieved!";
      if (p >= 90) return "Final Push!";
      if (p >= 80) return "Almost There!";
      if (p >= 70) return "Impressive Effort!";
      if (p >= 60) return "Strong Momentum!";
      if (p >= 50) return "Halfway Done!";
      return "Keep Going!";
    }

    return Container(
      decoration: BoxDecoration(
          color: Color(0xff1A1A1A),
          borderRadius: BorderRadius.circular(16)),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                allCompleted
                    ? Icons.check_circle
                    : Icons.radio_button_unchecked,
                color:
                allCompleted ? Colors.green : Colors.grey,
              ),
              const SizedBox(width: 8),
              const Text(
                "Daily Progress Overview",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 20),

          SizedBox(
            width: 300,
            height: 300,
            child: Stack(
              fit: StackFit.expand,
              children: [
                CircularProgressIndicator(
                  value: avg,
                  strokeWidth: 12,
                  backgroundColor: Colors.grey.shade900,
                  valueColor:
                  const AlwaysStoppedAnimation(
                      Color(0xFFFF8A00)),
                ),
                Center(
                  child: Column(
                    mainAxisAlignment:
                    MainAxisAlignment.center,
                    children: [
                      Text(
                        "$percent%",
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 45,
                            fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        message(percent),
                        style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 18,
                            fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// ------------------------------------------------------
  /// TODAY ACTIVITY CARD
  /// ------------------------------------------------------
  Widget _buildTodayActivityCard(
      int steps, double calories, double distance) {
    return Container(
      decoration: BoxDecoration(
          color: Color(0xff1A1A1A),
          borderRadius: BorderRadius.circular(16)),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          const Text(
            "Today's Activity",
            style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),

          Row(
            children: [
              Expanded(
                child: _buildStat(
                    steps.toString(),
                    "Steps",
                    Icons.directions_walk,
                    Colors.blue),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildStat(
                    calories.toStringAsFixed(0),
                    "Calories",
                    Icons.local_fire_department,
                    Colors.orange),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildStat(
                    distance.toStringAsFixed(2),
                    "km",
                    Icons.trending_up,
                    Colors.green),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildStat(
      String value, String label, IconData icon, Color color) {
    return Container(
      decoration: BoxDecoration(
        color: Color(0xff2A2A2A),
        borderRadius: BorderRadius.circular(12),
      ),
      padding:
      const EdgeInsets.symmetric(vertical: 14),
      child: Column(
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
                color: Colors.grey, fontSize: 12),
          )
        ],
      ),
    );
  }

  // ---------------- UT POINTS CARD ----------------
  Widget _buildUtPointsCard(int utPoints) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xff1A1A1A),
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "UT Points Earned Today",
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(Icons.monetization_on, size: 28, color: Color(0xFFFF8A00)),
              const SizedBox(width: 12),
              Text(
                "$utPoints UT Points",
                style: const TextStyle(
                  color: Color(0xFFFF8A00),
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// ------------------------------------------------------
  /// LEVEL PROGRESS CARD
  /// ------------------------------------------------------
  Widget _buildLevelCard(
      int completedGoals,
      List<String> levels,
      String currentLevel,
      int goalsPerLevel,
      ) {
    double levelProgress =
    ((completedGoals % goalsPerLevel) / goalsPerLevel)
        .clamp(0.0, 1.0);

    double segments = (levels.length - 1).toDouble();
    double fullRange = goalsPerLevel * segments;
    double t = (completedGoals / fullRange).clamp(0.0, 1.0);
    Color color = _colorAlongYellowGreenBlue(t);

    return Container(
      decoration: BoxDecoration(
          color: Color(0xff1A1A1A),
          borderRadius: BorderRadius.circular(16)),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          const Text(
            "Level Progress",
            style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),

          Row(
            mainAxisAlignment:
            MainAxisAlignment.spaceBetween,
            children: [
              Text(
                currentLevel,
                style: TextStyle(
                    color: color,
                    fontSize: 16,
                    fontWeight: FontWeight.bold),
              ),
              Text(
                "${completedGoals % goalsPerLevel}/$goalsPerLevel goals",
                style: const TextStyle(
                    color: Colors.white70, fontSize: 14),
              ),
            ],
          ),

          const SizedBox(height: 8),

          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: levelProgress,
              minHeight: 12,
              backgroundColor: Colors.grey.shade900,
              valueColor:
              AlwaysStoppedAnimation(color),
            ),
          ),

          const SizedBox(height: 8),

          Row(
            mainAxisAlignment:
            MainAxisAlignment.spaceBetween,
            children: levels.map((lvl) {
              return Text(
                lvl,
                style: TextStyle(
                  color: lvl == currentLevel
                      ? Colors.white
                      : Colors.white38,
                  fontWeight: lvl == currentLevel
                      ? FontWeight.bold
                      : FontWeight.normal,
                  fontSize: 12,
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}