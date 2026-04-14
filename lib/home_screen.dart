import 'package:flutter/material.dart';
import 'package:habit_tracker/add_habit_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.username});

  final String username;

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> habits = [
      {
        'icon': Icons.directions_run,
        'name': 'Morning Run',
        'description': 'Go for a 30-minute run in the morning.',
        'completed': false,
        'backgroundColor': Colors.blue[100],
      },
      {
        'icon': Icons.book,
        'name': 'Read a Book',
        'description': 'Read at least 20 pages of a book.',
        'completed': true,
        'backgroundColor': Colors.green[100],
      },
      {
        'icon': Icons.self_improvement,
        'name': 'Meditation',
        'description': 'Meditate for 10 minutes.',
        'completed': false,
        'backgroundColor': Colors.purple[100],
      },
      {
        'icon': Icons.local_drink,
        'name': 'Drink Water',
        'description': 'Drink at least 8 glasses of water.',
        'completed': true,
        'backgroundColor': Colors.cyan[100],
      },
      {
        'icon': Icons.bed,
        'name': 'Sleep Early',
        'description': 'Go to bed before 10 PM.',
        'completed': false,
        'backgroundColor': Colors.orange[100],
      },
      {
        'icon': Icons.work,
        'name': 'Work on Project',
        'description': 'Spend 1 hour working on a personal project.',
        'completed': false,
        'backgroundColor': Colors.red[100],
      },
      {
        'icon': Icons.fitness_center,
        'name': 'Gym Workout',
        'description': 'Complete a 45-minute workout at the gym.',
        'completed': true,
        'backgroundColor': Colors.yellow[100],
      },
      {
        'icon': Icons.brush,
        'name': 'Practice Drawing',
        'description': 'Spend 30 minutes practicing drawing.',
        'completed': false,
        'backgroundColor': Colors.pink[100],
      },
      {
        'icon': Icons.music_note,
        'name': 'Play an Instrument',
        'description': 'Practice playing an instrument for 20 minutes.',
        'completed': true,
        'backgroundColor': Colors.teal[100],
      },
      {
        'icon': Icons.code,
        'name': 'Learn Coding',
        'description': 'Spend 1 hour learning a new programming language.',
        'completed': false,
        'backgroundColor': Colors.lime[100],
      },
    ];
    return Scaffold(
      // Menu bar with menu icon, app name, and profile icon
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () {
            // Handle menu action
          },
        ),
        title: const Text('Habit Tracker'),
        actions: [
          IconButton(
            icon: const Icon(Icons.account_circle),
            onPressed: () {
              // Handle profile action
            },
          ),
        ],
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              // crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Today button
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                    ),
                    onPressed: () {
                      // Handle Today button action
                    },
                    label: const Text('Today', style: TextStyle(fontSize: 12)),
                    icon: Icon(Icons.calendar_today),
                  ),
                ),
                // weekly button
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                    ),
                    onPressed: () {
                      // Handle Weekly button action
                    },
                    label: const Text('Weekly', style: TextStyle(fontSize: 12)),
                    icon: Icon(Icons.calendar_view_week, size: 16),
                  ),
                ),
                // monthly button
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                    ),

                    onPressed: () {
                      // Handle Monthly button action
                    },
                    label: const Text('Monthly'),
                    icon: Icon(Icons.calendar_month, size: 16),
                  ),
                ),
              ],
            ),
          ),

          // All, morning, afternoon, evening buttons
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                // All button
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey[300],
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                    ),
                    onPressed: () {
                      // Handle All button action
                    },
                    child: const Text('All', style: TextStyle(fontSize: 12)),
                  ),
                ),
                // Morning button
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey[300],
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                    ),
                    onPressed: () {
                      // Handle Morning button action
                    },
                    child: const Text(
                      'Morning',
                      style: TextStyle(fontSize: 12),
                    ),
                  ),
                ),
                // Afternoon button
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey[300],
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                    ),
                    onPressed: () {
                      // Handle Afternoon button action
                    },
                    child: const Text(
                      'Afternoon',
                      style: TextStyle(fontSize: 12),
                    ),
                  ),
                ),
                // Evening button
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey[300],
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                    ),
                    onPressed: () {
                      // Handle Evening button action
                    },
                    child: const Text(
                      'Evening',
                      style: TextStyle(fontSize: 12),
                    ),
                  ),
                ),
              ],
            ),
          ),
          // List of habits for the day
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: habits.map((habit) {
                  return Card(
                    color: habit['backgroundColor'],
                    margin: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    child: ListTile(
                      leading: Icon(habit['icon'], size: 30),
                      title: Text(
                        habit['name'],
                        style: TextStyle(fontSize: 18),
                      ),
                      subtitle: Text(
                        habit['description'],
                        style: TextStyle(fontSize: 14),
                      ),
                      trailing: Checkbox(
                        value: habit['completed'],
                        onChanged: (value) {
                          // Handle habit completion toggle
                        },
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        shape: CircleBorder(side: BorderSide(color: Colors.black12, width: 1)),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddHabitScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
