import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:audioplayers/audioplayers.dart';

class HomeWorkoutPage extends StatefulWidget {
  final String title;

  const HomeWorkoutPage({
    super.key,
    required this.title,
  });

  @override
  State<HomeWorkoutPage> createState() => _HomeWorkoutPageState();
}

class _HomeWorkoutPageState extends State<HomeWorkoutPage>
    with TickerProviderStateMixin {

  Color? _levelColor(String level) {
    switch (level) {
      case "Beginner":
        return Colors.green;
      case "Intermediate":
        return Color(0xFFFF8A00);
      case "Advanced":
        return Colors.red;
    }
    return null; // No dot for unrecognized level
  }

  // ------------------------------------------------------------
  // WORKOUT DATA
  // ------------------------------------------------------------
  final Map<String, Map<String, String>> exerciseMap = {
    "Chest": {
      "Incline Pushups": "assets/gifs/InclinePushups.gif",
      "Normal Pushups": "assets/gifs/NormalPushups.gif",
      "Wide Pushups": "assets/gifs/WidePushups.gif",
    },
    "Back": {
      "Pullups": "assets/gifs/Pullups.gif",
      "Superman": "assets/gifs/Superman.gif",
    },
    "Shoulder": {
      "Pike Pushups": "assets/gifs/PikePushups.gif",
      "Arm Circles": "assets/gifs/ArmCircles.gif",
    },
    "Bicep": {
      "Chinups": "assets/gifs/Chinups.gif",
      "Bicep Curl with Bands": "assets/gifs/BicepCurlBands.gif",
    },
    "Tricep": {
      "Diamond Pushups": "assets/gifs/DiamondPushups.gif",
      "Tricep Dips": "assets/gifs/TricepDips.gif",
    },
    "Quads": {
      "Normal Squats": "assets/gifs/NormalSquats.gif",
      "Jump Squats": "assets/gifs/JumpSquats.gif",
    },
    "Hamstring": {
      "Sumo Squats": "assets/gifs/SumoSquats.gif",
      "Glute Bridges": "assets/gifs/GluteBridges.gif",
    },
    "Calves": {
      "Calf Raises": "assets/gifs/CalfRaise.gif",
      "Jumping Jacks": "assets/gifs/JumpingJacks.gif",
    },
  };

  final Map<String, Map<String, Map<String, List<String>>>> muscleMap = {
    "Chest": {
      "Incline Pushups": {
        "primary": ["Upper Chest"],
        "secondary": ["Triceps", "Shoulders"]
      },
      "Normal Pushups": {
        "primary": ["Chest"],
        "secondary": ["Triceps", "Shoulders", "Core"]
      },
      "Wide Pushups": {
        "primary": ["Outer Chest"],
        "secondary": ["Triceps", "Shoulders"]
      },
    },
    "Back": {
      "Pullups": {
        "primary": ["Lats"],
        "secondary": ["Biceps", "Rear Delts"]
      },
      "Superman": {
        "primary": ["Lower Back"],
        "secondary": ["Glutes", "Hamstrings"]
      },
    },
    "Shoulder": {
      "Pike Pushups": {
        "primary": ["Shoulders"],
        "secondary": ["Triceps"]
      },
      "Arm Circles": {
        "primary": ["Deltoids"],
        "secondary": []
      },
    },
    "Bicep": {
      "Chinups": {
        "primary": ["Biceps"],
        "secondary": ["Forearms"]
      },
      "Bicep Curl with Bands": {
        "primary": ["Biceps"],
        "secondary": ["Forearms"]
      },
    },
    "Tricep": {
      "Diamond Pushups": {
        "primary": ["Triceps"],
        "secondary": ["Chest", "Shoulders"]
      },
      "Tricep Dips": {
        "primary": ["Triceps"],
        "secondary": ["Chest", "Shoulders"]
      },
    },
    "Quads": {
      "Normal Squats": {
        "primary": ["Quadriceps"],
        "secondary": ["Glutes"]
      },
      "Jump Squats": {
        "primary": ["Quadriceps"],
        "secondary": ["Glutes", "Calves"]
      },
    },
    "Hamstring": {
      "Sumo Squats": {
        "primary": ["Hamstrings"],
        "secondary": ["Glutes"]
      },
      "Glute Bridges": {
        "primary": ["Hamstrings"],
        "secondary": ["Glutes", "Core"]
      },
    },
    "Calves": {
      "Calf Raises": {
        "primary": ["Calves"],
        "secondary": ["Hamstrings"]
      },
      "Jumping Jacks": {
        "primary": ["Calves"],
        "secondary": ["Quads", "Core"]
      },
    },
  };

  // ------------------------------------------------------------
  // EXERCISE LEVELS (NEW)
  // ------------------------------------------------------------
  final Map<String, String> levelMap = {
    // Chest
    "Incline Pushups": "Beginner",
    "Normal Pushups": "Intermediate",
    "Wide Pushups": "Advanced",

    // Back
    "Pullups": "Advanced",
    "Superman": "Beginner",

    // Shoulder
    "Pike Pushups": "Intermediate",
    "Arm Circles": "Beginner",

    // Bicep
    "Chinups": "Advanced",
    "Bicep Curl with Bands": "Beginner",

    // Tricep
    "Diamond Pushups": "Advanced",
    "Tricep Dips": "Intermediate",

    // Quads
    "Normal Squats": "Beginner",
    "Jump Squats": "Intermediate",

    // Hamstring
    "Sumo Squats": "Intermediate",
    "Glute Bridges": "Beginner",

    // Calves
    "Calf Raises": "Beginner",
    "Jumping Jacks": "Intermediate",
  };

  final Map<String, String> exerciseImages = {
    // Chest
    "Incline Pushups": "assets/workout/InclinePushups.jpg",
    "Normal Pushups": "assets/workout/NormalPushup.jpg",
    "Wide Pushups": "assets/workout/WidePushups.jpg",

    // Quads
    "Normal Squats": "assets/workout/NormalSquats.jpg",
    "Jump Squats": "assets/workout/JumpSquats.jpg",

    // Back
    "Pullups": "assets/workout/Pullups.jpg",
    "Superman": "assets/workout/Superman.jpg",

    // Shoulder
    "Pike Pushups": "assets/workout/PikePushups.jpg",
    "Arm Circles": "assets/workout/ArmCircles.jpg",

    // Bicep
    "Chinups": "assets/workout/Chinups.jpg",
    "Bicep Curl with Bands": "assets/workout/BicepCurlBands.jpg",

    // Tricep
    "Diamond Pushups": "assets/workout/DiamondPushups.jpg",
    "Tricep Dips": "assets/workout/TricepDips.jpg",

    // Hamstring
    "Sumo Squats": "assets/workout/SumoSquats.jpg",
    "Glute Bridges": "assets/workout/GluteBridges.jpg",

    // Calves
    "Calf Raises": "assets/workout/CalfRaises.jpg",
    "Jumping Jacks": "assets/workout/JumpingJacks.jpg",
  };

  final Map<String, Map<String, String>> exerciseStats = {
    // Chest
    "Incline Pushups": {"duration": "1m", "sets": "3", "reps": "12-15"},
    "Normal Pushups": {"duration": "2m", "sets": "4", "reps": "15-20"},
    "Wide Pushups": {"duration": "1m 30s", "sets": "3", "reps": "10-12"},

    // Back
    "Pullups": {"duration": "45s", "sets": "4", "reps": "8-10"},
    "Superman": {"duration": "1m", "sets": "3", "reps": "15"},

    // Shoulder
    "Pike Pushups": {"duration": "1m", "sets": "3", "reps": "12-15"},
    "Arm Circles": {"duration": "30s", "sets": "2", "reps": "20-25"},

    // Bicep
    "Chinups": {"duration": "45s", "sets": "3", "reps": "6-8"},
    "Bicep Curl with Bands": {"duration": "1m", "sets": "3", "reps": "12-15"},

    // Tricep
    "Diamond Pushups": {"duration": "1m", "sets": "3", "reps": "10-12"},
    "Tricep Dips": {"duration": "1m", "sets": "3", "reps": "12-15"},

    // Quads
    "Normal Squats": {"duration": "1m", "sets": "3", "reps": "15-20"},
    "Jump Squats": {"duration": "45s", "sets": "3", "reps": "12-15"},

    // Hamstring
    "Sumo Squats": {"duration": "1m", "sets": "3", "reps": "12-15"},
    "Glute Bridges": {"duration": "1m", "sets": "3", "reps": "15"},

    // Calves
    "Calf Raises": {"duration": "45s", "sets": "3", "reps": "20"},
    "Jumping Jacks": {"duration": "1m", "sets": "3", "reps": "25-30"},
  };

  final Map<String, int> exerciseDuration = {
    // Chest
    "Incline Pushups": 60,
    "Normal Pushups": 120,
    "Wide Pushups": 90,

    // Back
    "Pullups": 45,
    "Superman": 60,

    // Shoulder
    "Pike Pushups": 60,
    "Arm Circles": 30,

    // Bicep
    "Chinups": 45,
    "Bicep Curl with Bands": 60,

    // Tricep
    "Diamond Pushups": 60,
    "Tricep Dips": 60,

    // Quads
    "Normal Squats": 60,
    "Jump Squats": 45,

    // Hamstring
    "Sumo Squats": 60,
    "Glute Bridges": 60,

    // Calves
    "Calf Raises": 45,
    "Jumping Jacks": 60,
  };

  // ------------------------------------------------------------
  // TIMER SETTINGS
  // ------------------------------------------------------------
  static const int minTime = 30;
  int defaultTime(String exerciseName) {
    return exerciseDuration[exerciseName] ?? 60;
  }
  static const int maxTime = 900;

  late List<String> exercises;
  late List<bool> isOpen;

  final List<Timer?> timers = [];
  final List<int> remainingSeconds = [];
  final List<int> durationSet = [];
  final List<bool> isRunning = [];
  final List<bool> isPaused = [];
  final List<bool> hasStarted = [];
  bool isResuming = false;

  final List<AnimationController> controllers = [];

  int? activeTimerIndex;

  final AudioPlayer alertPlayer = AudioPlayer();
  final AudioPlayer beepPlayer = AudioPlayer();

  @override
  void initState() {
    super.initState();
    exercises = exerciseMap[widget.title]?.keys.toList() ?? [];
    final count = exercises.length;
    isOpen = List.filled(count, false);

    for (int i = 0; i < count; i++) {
      final int dt = defaultTime(exercises[i]);
      timers.add(null);
      remainingSeconds.add(dt);
      durationSet.add(dt);
      isRunning.add(false);
      isPaused.add(false);
      hasStarted.add(false);

      controllers.add(AnimationController(
        vsync: this,
        duration: Duration(seconds: dt),
      ));
    }
  }

  @override
  void dispose() {
    for (var t in timers) t?.cancel();
    for (var c in controllers) c.dispose();
    alertPlayer.dispose();
    beepPlayer.dispose();
    super.dispose();
  }

  String _formatTime(int sec) {
    final m = (sec ~/ 60).toString().padLeft(2, '0');
    final s = (sec % 60).toString().padLeft(2, '0');
    return "$m:$s";
  }

  // ------------------------------------------------------------
  // TIMER LOGIC
  // ------------------------------------------------------------
  Future<void> startTimer(int index) async {
    alertPlayer.stop();
    if (!isResuming) beepPlayer.stop();

    if (activeTimerIndex != null && activeTimerIndex != index) {
      int old = activeTimerIndex!;
      timers[old]?.cancel();
      controllers[old].stop();
      controllers[old].reset();
      alertPlayer.stop();
      beepPlayer.stop();
      remainingSeconds[old] = defaultTime(exercises[old]);
      durationSet[old] = defaultTime(exercises[old]);
      isRunning[old] = false;
      isPaused[old] = false;
      hasStarted[old] = false;
    }

    timers[index]?.cancel();
    controllers[index].stop();

    if (!hasStarted[index]) {
      controllers[index].duration = Duration(seconds: remainingSeconds[index]);
    }

    controllers[index].forward();

    setState(() {
      activeTimerIndex = index;
      isRunning[index] = true;
      isPaused[index] = false;
      if (!hasStarted[index]) {
        hasStarted[index] = true;
        durationSet[index] = remainingSeconds[index];
      }
    });

    timers[index] = Timer.periodic(const Duration(seconds: 1), (timer) async {
      if (remainingSeconds[index] <= 0) {
        timer.cancel();
        controllers[index].stop();
        setState(() {
          isRunning[index] = false;
          activeTimerIndex = null;
        });
        HapticFeedback.vibrate();
        await alertPlayer.play(AssetSource('sounds/alert.mp3'));
        return;
      }

      if (remainingSeconds[index] == 11) {
        beepPlayer.stop();
        beepPlayer.play(AssetSource('sounds/countdown.mp3'));
      }

      setState(() => remainingSeconds[index]--);
    });
  }

  void resumeTimer(int index) {
    isResuming = true;
    controllers[index].forward();
    startTimer(index);
    isResuming = false;
    try {
      beepPlayer.resume();
    } catch (_) {}
  }

  void pauseTimer(int index) {
    timers[index]?.cancel();
    controllers[index].stop();
    beepPlayer.pause();
    setState(() {
      isRunning[index] = false;
      isPaused[index] = true;
    });
  }

  // ------------------------------------------------------------
  // RESET WITH REVERSE EFFECT
  // ------------------------------------------------------------
  void restartTimer(int index) {
    timers[index]?.cancel();
    beepPlayer.stop();
    alertPlayer.stop();

    // Temporarily speed up the reverse animation
    final originalDuration = controllers[index].duration;
    controllers[index].duration = const Duration(milliseconds: 1000); // faster reverse

    controllers[index].reverse(from: controllers[index].value).then((_) {
      controllers[index].reset();
      controllers[index].duration = originalDuration; // restore original duration
      setState(() {
        remainingSeconds[index] = defaultTime(exercises[index]);
        durationSet[index] = defaultTime(exercises[index]);
        isRunning[index] = false;
        isPaused[index] = false;
        hasStarted[index] = false;
        if (activeTimerIndex == index) activeTimerIndex = null;
      });
    });
  }

  void addTime(int index) {
    if (!hasStarted[index]) {
      setState(() {
        remainingSeconds[index] =
            (remainingSeconds[index] + 15).clamp(minTime, maxTime);
        durationSet[index] = remainingSeconds[index];
      });
    }
  }

  void subtractTime(int index) {
    if (!hasStarted[index]) {
      setState(() {
        remainingSeconds[index] =
            (remainingSeconds[index] - 15).clamp(minTime, maxTime);
        durationSet[index] = remainingSeconds[index];
      });
    }
  }

  // ------------------------------------------------------------
  // UI
  // ------------------------------------------------------------
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Color(0xff0F0F0F),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
            child: Column(
              children: [
                Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Icon(Icons.arrow_back, color: Colors.white, size: 28),
                    ),
                    const SizedBox(width: 12),

                    Expanded(
                      child: Text(
                        "${widget.title} Workout",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          fontFamily: "Orbitron",
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: exercises
                          .asMap()
                          .entries
                          .map((entry) {
                        final index = entry.key;
                        final name = entry.value;
                        final gif = exerciseMap[widget.title]![name]!;
                        final primary =
                            muscleMap[widget.title]?[name]?["primary"] ?? [];
                        final secondary =
                            muscleMap[widget.title]?[name]?["secondary"] ?? [];

                        return _exerciseCard(index, name, gif, primary, secondary);
                      }).toList(),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ------------------------------------------------------------
  // EXERCISE CARD
  // ------------------------------------------------------------
  Widget _exerciseCard(int index, String name, String gif,
      List<String> primary, List<String> secondary) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF000000),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade900.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Column(
          children: [
            GestureDetector(
              onTap: () => setState(() => isOpen[index] = !isOpen[index]),
              child: Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                decoration: BoxDecoration(
                  color: Colors.grey.shade900
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(name,
                            style: const TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w700)),

                        const SizedBox(height: 4),

                        Row(
                          children: [
                            // Colored dot
                            Container(
                              width: 10,
                              height: 10,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: _levelColor(levelMap[name] ?? "Beginner"),
                              ),
                            ),
                            const SizedBox(width: 6),
                            // Level text
                            Text(
                              levelMap[name] ?? "",
                              style: TextStyle(
                                color: Colors.grey.shade500,
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    AnimatedRotation(
                      turns: isOpen[index] ? 0.5 : 0,
                      duration: const Duration(milliseconds: 200),
                      child: const Icon(Icons.keyboard_arrow_down,
                          color: Colors.white, size: 26),
                    ),
                  ],
                ),
              ),
            ),
            AnimatedCrossFade(
              firstChild: const SizedBox.shrink(),
              secondChild: Container(
                padding: const EdgeInsets.all(16),
                decoration:
                BoxDecoration(color: Colors.black.withOpacity(0.3)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(18),
                      child: Image.asset(gif,
                          height: 220,
                          width: double.infinity,
                          fit: BoxFit.cover),
                    ),
                    const SizedBox(height: 20),
                    _exerciseStats(
                      duration: exerciseStats[name]?["duration"] ?? "1 min",
                      sets: exerciseStats[name]?["sets"] ?? "3",
                      reps: exerciseStats[name]?["reps"] ?? "12-15",
                    ),
                    const SizedBox(height: 20),
                    _timerRow(index),
                    const SizedBox(height: 16),
                    // Title
                    Padding(
                      padding: const EdgeInsets.only(bottom: 9.0),
                      child: Text(
                        "Targated Muscles",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    // Exercise-specific image
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        exerciseImages[name]!,
                        height: 290,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(height: 16),


                    _label("Primary Muscles", dotColor: Colors.red),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: primary
                          .map((m) => _muscleTag(m))
                          .toList(),
                    ),
                    const SizedBox(height: 18),
                    _label("Secondary Muscles", dotColor: Colors.blue),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: secondary
                          .map((m) => _muscleTag(m))
                          .toList(),
                    ),
                  ],
                ),
              ),
              crossFadeState: isOpen[index]
                  ? CrossFadeState.showSecond
                  : CrossFadeState.showFirst,
              duration: const Duration(milliseconds: 300),
            ),
          ],
        ),
      ),
    );
  }

  Widget _exerciseStats({required String duration, required String sets, required String reps}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center, // center row
      children: [
        _statCard(icon: Icons.access_time, value: duration, label: "Duration"),
        const SizedBox(width: 50), // space between Duration and Sets
        _statCard(icon: Icons.electric_bolt_rounded, value: sets, label: "Sets"),
        const SizedBox(width: 50), // space between Sets and Reps
        _statCard(icon: Icons.repeat_rounded, value: reps, label: "Reps"),
      ],
    );
  }

  Widget _statCard({
    required IconData icon,
    required String value,
    required String label,
  }) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.orange.withOpacity(0.4),
                blurRadius: 50,
                spreadRadius: 1,
              ),
            ],
          ),
          child: ShaderMask(
            shaderCallback: (Rect bounds) {
              return const LinearGradient(
                colors: [
                  Color(0xFFFF6D00),
                  Color(0xFFFFAB40),
                  Color(0xFFFF8A00),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ).createShader(bounds);
            },
            child: Icon(
              icon,
              size: 28,
              color: Colors.white,
            ),
          ),
        ),

        const SizedBox(height: 6),

        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            color: Colors.white.withOpacity(0.7),
          ),
        ),
      ],
    );
  }

  // ------------------------------------------------------------
  // TIMER WIDGET
  // ------------------------------------------------------------
  Widget _timerRow(int index) {
    final editable = !hasStarted[index];
    final minusEnabled = editable && remainingSeconds[index] > minTime;
    final plusEnabled = editable && remainingSeconds[index] < maxTime;

    return Column(
      children: [
      SizedBox(
      width: 220,
      height: 220,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // ---------------- BACKGROUND RING ----------------
          CircularProgressIndicator(
            value: 1.0,
            strokeWidth: 9,
            valueColor: AlwaysStoppedAnimation<Color>(Colors.white24),
          ),

          // ---------------- GRADIENT PROGRESS RING ----------------
          AnimatedBuilder(
            animation: controllers[index],
            builder: (context, child) {
              return ShaderMask(
                shaderCallback: (rect) {
                  return const SweepGradient(
                    colors: [
                      Color(0xFFFF8A00),
                      Color(0xFFFF6D00),
                      Color(0xFFFFAB40),
                      Color(0xFFFF8A00),
                    ],
                    stops: [0.0, 0.45, 0.75, 1.0],
                    startAngle: -3.14 / 2,
                    endAngle: 3.14 * 1.5,
                  ).createShader(rect);
                },
                blendMode: BlendMode.srcATop,
                child: CircularProgressIndicator(
                  value: 1 - controllers[index].value,
                  strokeWidth: 7,
                  backgroundColor: Colors.transparent,
                  valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFFF9040)
                  ),
                ),
              );
            },
          ),

          // ---------------- CENTER TEXT ----------------
          AnimatedBuilder(
            animation: controllers[index],
            builder: (context, child) {
              final remaining =
              ((1 - controllers[index].value) * durationSet[index]).ceil();

              final minutes = (remaining ~/ 60).toString().padLeft(2, '0');
              final seconds = (remaining % 60).toString().padLeft(2, '0');

              return Center(
                child: Text(
                  "$minutes:$seconds",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    ),

    const SizedBox(height: 20),

        // Timer controls
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // MINUS
            IconButton(
              onPressed: minusEnabled ? () => subtractTime(index) : null,
              icon: const Icon(Icons.remove_circle_outline),
              iconSize: 40,
              color: minusEnabled ? Colors.white : Colors.white24,
            ),

            const SizedBox(width: 24),

            // PLAY / PAUSE
            InkWell(
              borderRadius: BorderRadius.circular(50),
              onTap: () {
                if (!hasStarted[index]) {
                  startTimer(index);
                } else if (isRunning[index]) {
                  pauseTimer(index);
                } else if (isPaused[index]) {
                  resumeTimer(index);
                }
              },
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFF8A00), Color(0xFFFF6D00)],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Color(0xFFFF8A00).withOpacity(0.4),
                      blurRadius: 15,
                      spreadRadius: 1,
                    ),
                  ],
                ),
                child: Icon(
                  !hasStarted[index]
                      ? Icons.play_arrow
                      : isRunning[index]
                      ? Icons.pause
                      : Icons.play_arrow,
                  size: 32,
                  color: Colors.white,
                ),
              ),
            ),

            const SizedBox(width: 24),

            // PLUS
            IconButton(
              onPressed: plusEnabled ? () => addTime(index) : null,
              icon: const Icon(Icons.add_circle_outline),
              iconSize: 40,
              color: plusEnabled ? Colors.white : Colors.white24,
            ),
          ],
        ),

        const SizedBox(height: 12),

        // RESET
        if (hasStarted[index])
          GestureDetector(
            onTap: () => restartTimer(index),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Colors.white.withOpacity(0.12),
                border: Border.all(color: Colors.white.withOpacity(0.18)),
              ),
              child: const Text(
                "Reset",
                style: TextStyle(color: Colors.white70, fontSize: 14),
              ),
            ),
          ),
      ],
    );
  }

  // ------------------------------------------------------------
  // UI HELPERS
  // ------------------------------------------------------------
  Widget _label(String text, {required Color dotColor}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          // Colored dot
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(
              color: dotColor,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 8),

          // Label text
          Text(
            text,
            style: const TextStyle(
              color: Colors.white70,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  Widget _muscleTag(String text) {
    const tagColor = Color(0xff2A2A2A); // single color for all tags

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: tagColor.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: tagColor.withOpacity(0.7)),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white70,
          fontWeight: FontWeight.w600,
          fontSize: 13,
        ),
      ),
    );
  }
}
