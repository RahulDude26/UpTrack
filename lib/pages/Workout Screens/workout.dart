import 'package:flutter/material.dart';
import 'package:UpTrack/pages/Workout%20Screens/homeworkout.dart';
import 'package:UpTrack/pages/Workout%20Screens/gymworkout.dart';

typedef MuscleGroup = String;
typedef WorkoutType = String;

class WorkoutHub extends StatefulWidget {
  const WorkoutHub({super.key});

  @override
  State<WorkoutHub> createState() => _WorkoutHubState();
}

class _WorkoutHubState extends State<WorkoutHub> {
  WorkoutType workoutType = "home";

  final List<Map<String, dynamic>> muscleGroups = [
    {'id': 'Chest', 'name': 'Chest'},
    {'id': 'Back', 'name': 'Back'},
    {'id': 'Shoulder', 'name': 'Shoulder'},
    {'id': 'Bicep', 'name': 'Bicep'},
    {'id': 'Tricep', 'name': 'Tricep'},
    {'id': 'Hamstring', 'name': 'Hamstring'},
    {'id': 'Quads', 'name': 'Quads'},
    {'id': 'Calves', 'name': 'Calves'},
  ];

  void openWorkout(String muscle) {
    if (workoutType == "home") {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => HomeWorkoutPage(title: muscle),
        ),
      );
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => GymWorkoutPage(title: muscle),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0F0F0F),
      body: Container(
        color: const Color(0xff0F0F0F),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // STICKY HEADER SECTION
            Container(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 16),
              color: const Color(0xff0F0F0F),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 22),
                  const Text(
                    "Workout Hub",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontFamily: "Orbitron",
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 4),

                  const Text(
                    "Choose your training style",
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  const SizedBox(height: 20),

                  Row(
                    children: [
                      Expanded(
                        child: _buildWorkoutSelector(
                          label: "Home",
                          icon: Icons.home,
                          selected: workoutType == "home",
                          onTap: () => setState(() => workoutType = "home"),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildWorkoutSelector(
                          label: "Gym",
                          icon: Icons.fitness_center,
                          selected: workoutType == "gym",
                          onTap: () => setState(() => workoutType = "gym"),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: ListView(
                  key: ValueKey(workoutType),
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
                  children: [
                    const SizedBox(height: 3),
                    const Text(
                      "Select Muscle Group",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),

                    ...List.generate(muscleGroups.length, (index) {
                      final m = muscleGroups[index];

                      return TweenAnimationBuilder(
                        tween: Tween<double>(begin: 0, end: 1),
                        duration: Duration(milliseconds: 300 + index * 100),
                        builder: (context, value, child) {
                          return Opacity(
                            opacity: value,
                            child: Transform.translate(
                              offset: Offset(-20 * (1 - value), 0),
                              child: child,
                            ),
                          );
                        },
                        child: GestureDetector(
                          onTap: () => openWorkout(m['name']),
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 14),
                            padding: const EdgeInsets.symmetric(
                                vertical: 22, horizontal: 18),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade900,
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: const [
                                BoxShadow(
                                  color: Colors.black54,
                                  blurRadius: 8,
                                )
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  m['name'],
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white70,
                                  ),
                                ),
                                const Icon(Icons.chevron_right,
                                    color: Colors.white70, size: 28),
                              ],
                            ),
                          ),
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // WORKOUT TYPE BUTTON
  Widget _buildWorkoutSelector({
    required String label,
    required IconData icon,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          gradient: selected
              ? const LinearGradient(
            colors: [
              Color(0xFFFF8A00),
              Color(0xFFFF8A00),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          )
              : null,
          color: selected ? null : Colors.grey.shade900,
          borderRadius: BorderRadius.circular(14),
          boxShadow: selected
              ? [
            BoxShadow(
              color: const Color(0xFFFF8A00).withOpacity(0.5),
              blurRadius: 12,
            )
          ]
              : [],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: selected ? Colors.black : Colors.white),
            const SizedBox(width: 8),
            Text(
              "$label Workout",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: selected ? Colors.black : Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
