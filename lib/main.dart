
// // // import 'package:flutter/material.dart';
// // // import 'database_helper.dart';

// // // void main() async {
// // //   WidgetsFlutterBinding.ensureInitialized();

// // //   // LOGIC: Initialise the database before starting the application.
// // //   await DatabaseHelper.instance.initDatabase();

// // //   runApp(const MyStudyPlanner());
// // // }

// // // // STATIC: Main application widget
// // // class MyStudyPlanner extends StatelessWidget {
// // //   const MyStudyPlanner({super.key});

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return MaterialApp(
// // //       title: 'My Study Planner',
// // //       debugShowCheckedModeBanner: false,
// // //       theme: ThemeData(
// // //         colorScheme: ColorScheme.fromSeed(
// // //           seedColor: Colors.indigo,
// // //         ),
// // //         useMaterial3: true,
// // //       ),
// // //       home: const StudyPlannerScreen(),
// // //     );
// // //   }
// // // }

// // // // LOGIC + STATIC: Main study planner screen
// // // class StudyPlannerScreen extends StatefulWidget {
// // //   const StudyPlannerScreen({super.key});

// // //   @override
// // //   State<StudyPlannerScreen> createState() =>
// // //       _StudyPlannerScreenState();
// // // }

// // // class _StudyPlannerScreenState extends State<StudyPlannerScreen> {
// // //   // LOGIC: Store all study goals.
// // //   // Each goal contains subject, hours, done and database id.
// // //   List<Map<String, dynamic>> goals = [];

// // //   // LOGIC: Load saved goals when the screen starts.
// // //   @override
// // //   void initState() {
// // //     super.initState();
// // //     loadGoals();
// // //   }

// // //   Future<void> loadGoals() async {
// // //     final savedGoals = await DatabaseHelper.instance.getGoals();

// // //     if (!mounted) return;

// // //     setState(() {
// // //       goals = savedGoals;
// // //     });
// // //   }

// // //   // LOGIC: Calculate total study hours using fold().
// // //   int get totalHours {
// // //     return goals.fold(
// // //       0,
// // //       (sum, goal) => sum + (goal['hours'] as int),
// // //     );
// // //   }

// // //   // LOGIC: Count completed goals using where().
// // //   int get completedGoals {
// // //     return goals.where((goal) => goal['done'] == true).length;
// // //   }

// // //   // LOGIC: Calculate remaining goals.
// // //   int get remainingGoals {
// // //     return goals.length - completedGoals;
// // //   }

// // //   // LOGIC: Add a goal received from the second screen.
// // //   Future<void> addGoal() async {
// // //     final result = await Navigator.push<Map<String, dynamic>>(
// // //       context,
// // //       MaterialPageRoute(
// // //         builder: (context) => const AddGoalScreen(),
// // //       ),
// // //     );

// // //     // CONNECTION: Receive the result from AddGoalScreen.
// // //     // Ignore it if the user pressed the back button.
// // //     if (result == null) return;

// // //     // LOGIC: Save the new goal in SQLite.
// // //     final id = await DatabaseHelper.instance.insertGoal(result);

// // //     if (!mounted) return;

// // //     setState(() {
// // //       goals.add({
// // //         ...result,
// // //         'id': id,
// // //       });
// // //     });
// // //   }

// // //   // LOGIC: Mark a goal as completed or incomplete.
// // //   Future<void> toggleGoal(int index) async {
// // //     final goal = goals[index];
// // //     final newStatus = !(goal['done'] as bool);
// // //     final id = goal['id'] as int;

// // //     await DatabaseHelper.instance.updateGoal(id, newStatus);

// // //     if (!mounted) return;

// // //     setState(() {
// // //       goals[index]['done'] = newStatus;
// // //     });
// // //   }

// // //   // LOGIC: Delete a goal.
// // //   Future<void> deleteGoal(int index) async {
// // //     final id = goals[index]['id'] as int;

// // //     await DatabaseHelper.instance.deleteGoal(id);

// // //     if (!mounted) return;

// // //     setState(() {
// // //       goals.removeAt(index);
// // //     });
// // //   }

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Scaffold(
// // //       // STATIC: Application AppBar
// // //       appBar: AppBar(
// // //         title: const Text('My Study Planner'),
// // //         centerTitle: true,
// // //         backgroundColor: Colors.indigo,
// // //         foregroundColor: Colors.white,
// // //       ),

// // //       body: Padding(
// // //         padding: const EdgeInsets.all(16.0),
// // //         child: Column(
// // //           crossAxisAlignment: CrossAxisAlignment.start,
// // //           children: [

// // //             // STATIC: Screen heading
// // //             const Text(
// // //               'My Study Goals',
// // //               style: TextStyle(
// // //                 fontSize: 24,
// // //                 fontWeight: FontWeight.bold,
// // //               ),
// // //             ),

// // //             const SizedBox(height: 15),

// // //             // STATIC: Reusable statistics cards.
// // //             Row(
// // //               children: [
// // //                 Expanded(
// // //                   child: SummaryCard(
// // //                     title: 'Total Hours',
// // //                     value: '$totalHours',
// // //                     icon: Icons.access_time,
// // //                   ),
// // //                 ),
// // //                 Expanded(
// // //                   child: SummaryCard(
// // //                     title: 'Completed',
// // //                     value: '$completedGoals',
// // //                     icon: Icons.check_circle,
// // //                   ),
// // //                 ),
// // //                 Expanded(
// // //                   child: SummaryCard(
// // //                     title: 'Remaining',
// // //                     value: '$remainingGoals',
// // //                     icon: Icons.pending_actions,
// // //                   ),
// // //                 ),
// // //               ],
// // //             ),

// // //             const SizedBox(height: 20),

// // //             const Text(
// // //               'Your Goals',
// // //               style: TextStyle(
// // //                 fontSize: 20,
// // //                 fontWeight: FontWeight.bold,
// // //               ),
// // //             ),

// // //             const SizedBox(height: 10),

// // //             // CONNECTION: Display goals from the LOGIC list.
// // //             Expanded(
// // //               child: goals.isEmpty
// // //                   ? const Center(
// // //                       child: Text(
// // //                         'No study goals yet. Tap + to add your first goal!',
// // //                         textAlign: TextAlign.center,
// // //                         style: TextStyle(
// // //                           fontSize: 16,
// // //                           color: Colors.grey,
// // //                         ),
// // //                       ),
// // //                     )
// // //                   : ListView.builder(
// // //                       itemCount: goals.length,
// // //                       itemBuilder: (context, index) {
// // //                         final goal = goals[index];
// // //                         final isDone = goal['done'] as bool;

// // //                         return Card(
// // //                           child: ListTile(
// // //                             onTap: () => toggleGoal(index),

// // //                             leading: Checkbox(
// // //                               value: isDone,
// // //                               onChanged: (value) {
// // //                                 toggleGoal(index);
// // //                               },
// // //                             ),

// // //                             title: Text(
// // //                               goal['subject'] as String,
// // //                               style: TextStyle(
// // //                                 decoration: isDone
// // //                                     ? TextDecoration.lineThrough
// // //                                     : TextDecoration.none,
// // //                                 color: isDone
// // //                                     ? Colors.grey
// // //                                     : Colors.black,
// // //                                 fontWeight: FontWeight.bold,
// // //                               ),
// // //                             ),

// // //                             subtitle: Text(
// // //                               'Study time: ${goal['hours']} hours',
// // //                             ),

// // //                             trailing: IconButton(
// // //                               icon: const Icon(
// // //                                 Icons.delete,
// // //                                 color: Colors.red,
// // //                               ),
// // //                               onPressed: () => deleteGoal(index),
// // //                             ),
// // //                           ),
// // //                         );
// // //                       },
// // //                     ),
// // //             ),
// // //           ],
// // //         ),
// // //       ),

// // //       // STATIC: Button to open the Add Goal screen.
// // //       floatingActionButton: FloatingActionButton(
// // //         onPressed: addGoal,
// // //         tooltip: 'Add study goal',
// // //         child: const Icon(Icons.add),
// // //       ),
// // //     );
// // //   }
// // // }

// // // // STATIC: Reusable statistics card widget.
// // // class SummaryCard extends StatelessWidget {
// // //   final String title;
// // //   final String value;
// // //   final IconData icon;

// // //   const SummaryCard({
// // //     super.key,
// // //     required this.title,
// // //     required this.value,
// // //     required this.icon,
// // //   });

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Card(
// // //       child: Padding(
// // //         padding: const EdgeInsets.symmetric(
// // //           vertical: 12,
// // //           horizontal: 4,
// // //         ),
// // //         child: Column(
// // //           children: [
// // //             Icon(icon, color: Colors.indigo),
// // //             const SizedBox(height: 6),
// // //             Text(
// // //               value,
// // //               style: const TextStyle(
// // //                 fontSize: 22,
// // //                 fontWeight: FontWeight.bold,
// // //               ),
// // //             ),
// // //             Text(
// // //               title,
// // //               textAlign: TextAlign.center,
// // //               style: const TextStyle(fontSize: 11),
// // //             ),
// // //           ],
// // //         ),
// // //       ),
// // //     );
// // //   }
// // // }

// // // // STATIC + LOGIC: Second screen for adding study goals.
// // // class AddGoalScreen extends StatefulWidget {
// // //   const AddGoalScreen({super.key});

// // //   @override
// // //   State<AddGoalScreen> createState() => _AddGoalScreenState();
// // // }

// // // class _AddGoalScreenState extends State<AddGoalScreen> {
// // //   // LOGIC: Controllers for the two input fields.
// // //   final TextEditingController subjectController =
// // //       TextEditingController();

// // //   final TextEditingController hoursController =
// // //       TextEditingController();

// // //   String? errorMessage;

// // //   // LOGIC: Validate input and return the new goal.
// // //   void saveGoal() {
// // //     final subject = subjectController.text.trim();
// // //     final hours = int.tryParse(hoursController.text.trim());

// // //     if (subject.isEmpty) {
// // //       setState(() {
// // //         errorMessage = 'Please enter a subject name.';
// // //       });
// // //       return;
// // //     }

// // //     if (hours == null || hours <= 0) {
// // //       setState(() {
// // //         errorMessage = 'Enter a whole number of hours greater than 0.';
// // //       });
// // //       return;
// // //     }

// // //     // CONNECTION: Return the new goal to the first screen.
// // //     Navigator.pop(context, {
// // //       'subject': subject,
// // //       'hours': hours,
// // //       'done': false,
// // //     });
// // //   }

// // //   // LOGIC: Dispose controllers when the screen closes.
// // //   @override
// // //   void dispose() {
// // //     subjectController.dispose();
// // //     hoursController.dispose();
// // //     super.dispose();
// // //   }

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Scaffold(
// // //       // STATIC: Add goal AppBar
// // //       appBar: AppBar(
// // //         title: const Text('Add Study Goal'),
// // //         backgroundColor: Colors.indigo,
// // //         foregroundColor: Colors.white,
// // //       ),

// // //       // STATIC: Goal input form
// // //       body: Padding(
// // //         padding: const EdgeInsets.all(20.0),
// // //         child: Column(
// // //           crossAxisAlignment: CrossAxisAlignment.stretch,
// // //           children: [

// // //             const Text(
// // //               'Create a new study goal',
// // //               style: TextStyle(
// // //                 fontSize: 22,
// // //                 fontWeight: FontWeight.bold,
// // //               ),
// // //             ),

// // //             const SizedBox(height: 20),

// // //             TextField(
// // //               controller: subjectController,
// // //               decoration: const InputDecoration(
// // //                 labelText: 'Subject name',
// // //                 hintText: 'e.g. Mathematics',
// // //                 border: OutlineInputBorder(),
// // //                 prefixIcon: Icon(Icons.book),
// // //               ),
// // //             ),

// // //             const SizedBox(height: 20),

// // //             TextField(
// // //               controller: hoursController,
// // //               keyboardType: TextInputType.number,
// // //               decoration: const InputDecoration(
// // //                 labelText: 'Study hours',
// // //                 hintText: 'e.g. 3',
// // //                 border: OutlineInputBorder(),
// // //                 prefixIcon: Icon(Icons.access_time),
// // //               ),
// // //             ),

// // //             const SizedBox(height: 15),

// // //             if (errorMessage != null)
// // //               Text(
// // //                 errorMessage!,
// // //                 style: const TextStyle(
// // //                   color: Colors.red,
// // //                   fontSize: 14,
// // //                 ),
// // //               ),

// // //             const SizedBox(height: 20),

// // //             ElevatedButton.icon(
// // //               onPressed: saveGoal,
// // //               icon: const Icon(Icons.save),
// // //               label: const Text('Save Goal'),
// // //               style: ElevatedButton.styleFrom(
// // //                 backgroundColor: Colors.indigo,
// // //                 foregroundColor: Colors.white,
// // //                 padding: const EdgeInsets.all(15),
// // //               ),
// // //             ),
// // //           ],
// // //         ),
// // //       ),
// // //     );
// // //   }
// // // }


// // import 'package:flutter/material.dart';

// // void main() {
// //   runApp(const MyStudyPlannerApp());
// // }

// // // STATIC: Main application widget
// // class MyStudyPlannerApp extends StatelessWidget {
// //   const MyStudyPlannerApp({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return MaterialApp(
// //       debugShowCheckedModeBanner: false,
// //       title: 'My Study Planner',
// //       theme: ThemeData(
// //         colorScheme: ColorScheme.fromSeed(
// //           seedColor: Colors.indigo,
// //         ),
// //         useMaterial3: true,
// //       ),
// //       home: const StudyPlannerScreen(),
// //     );
// //   }
// // }

// // // STATIC: Home screen
// // class StudyPlannerScreen extends StatelessWidget {
// //   const StudyPlannerScreen({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: const Text('My Study Planner'),
// //         backgroundColor: Colors.indigo,
// //         foregroundColor: Colors.white,
// //       ),
// //       body: Padding(
// //         padding: const EdgeInsets.all(16.0),
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             const Text(
// //               'My Study Goals',
// //               style: TextStyle(
// //                 fontSize: 24,
// //                 fontWeight: FontWeight.bold,
// //               ),
// //             ),
// //             const SizedBox(height: 16),

// //             // STATIC: Study goal cards
// //             Card(
// //               child: ListTile(
// //                 leading: const Icon(Icons.calculate),
// //                 title: const Text('Mathematics'),
// //                 subtitle: const Text('3 hours'),
// //               ),
// //             ),
// //             Card(
// //               child: ListTile(
// //                 leading: const Icon(Icons.science),
// //                 title: const Text('Physics'),
// //                 subtitle: const Text('2 hours'),
// //               ),
// //             ),
// //             Card(
// //               child: ListTile(
// //                 leading: const Icon(Icons.code),
// //                 title: const Text('Programming'),
// //                 subtitle: const Text('4 hours'),
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //       floatingActionButton: FloatingActionButton(
// //         onPressed: () {},
// //         child: const Icon(Icons.add),
// //       ),
// //     );
// //   }
// // }



// import 'package:flutter/material.dart';

// void main() {
//   runApp(const MyStudyPlannerApp());
// }

// // STATIC: Main application widget
// class MyStudyPlannerApp extends StatelessWidget {
//   const MyStudyPlannerApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'My Study Planner',
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(
//           seedColor: Colors.indigo,
//         ),
//         useMaterial3: true,
//       ),
//       home: const StudyPlannerScreen(),
//     );
//   }
// }

// // LOGIC: Home screen now manages changing study goals
// class StudyPlannerScreen extends StatefulWidget {
//   const StudyPlannerScreen({super.key});

//   @override
//   State<StudyPlannerScreen> createState() =>
//       _StudyPlannerScreenState();
// }

// class _StudyPlannerScreenState extends State<StudyPlannerScreen> {

//   // LOGIC: Store study goals as a list of maps
//   List<Map<String, dynamic>> goals = [
//     {
//       'subject': 'Mathematics',
//       'hours': 3,
//       'done': false,
//     },
//     {
//       'subject': 'Physics',
//       'hours': 2,
//       'done': false,
//     },
//     {
//       'subject': 'Programming',
//       'hours': 4,
//       'done': false,
//     },
//   ];

//   // LOGIC: Add a sample study goal
//   void addGoal() {
//     setState(() {
//       goals.add({
//         'subject': 'Database Systems',
//         'hours': 2,
//         'done': false,
//       });
//     });
//   }

//   // LOGIC: Change the completion status of a goal
//   void toggleGoal(int index, bool value) {
//     setState(() {
//       goals[index]['done'] = value;
//     });
//   }

//   // LOGIC: Delete a goal from the list
//   void deleteGoal(int index) {
//     setState(() {
//       goals.removeAt(index);
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       // STATIC: Application bar
//       appBar: AppBar(
//         title: const Text('My Study Planner'),
//         backgroundColor: Colors.indigo,
//         foregroundColor: Colors.white,
//       ),

//       // STATIC: Main screen layout
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const Text(
//               'My Study Goals',
//               style: TextStyle(
//                 fontSize: 24,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),

//             const SizedBox(height: 16),

//             // CONNECTION: Display goals from the goals list
//             Expanded(
//               child: ListView.builder(
//                 itemCount: goals.length,
//                 itemBuilder: (context, index) {
//                   final goal = goals[index];

//                   return Card(
//                     child: ListTile(
//                       leading: Checkbox(
//                         value: goal['done'] as bool,

//                         // CONNECTION: Checkbox updates the goal
//                         onChanged: (value) {
//                           toggleGoal(index, value ?? false);
//                         },
//                       ),

//                       title: Text(
//                         goal['subject'] as String,
//                         style: TextStyle(
//                           decoration: goal['done']
//                               ? TextDecoration.lineThrough
//                               : TextDecoration.none,
//                           color: goal['done']
//                               ? Colors.grey
//                               : Colors.black,
//                         ),
//                       ),

//                       subtitle: Text(
//                         '${goal['hours']} hours',
//                       ),

//                       trailing: IconButton(
//                         icon: const Icon(
//                           Icons.delete,
//                           color: Colors.red,
//                         ),
//                         onPressed: () {
//                           deleteGoal(index);
//                         },
//                       ),
//                     ),
//                   );
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),

//       // LOGIC: Add a sample goal when the button is pressed
//       floatingActionButton: FloatingActionButton(
//         onPressed: addGoal,
//         child: const Icon(Icons.add),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';

import 'database_helper.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (kIsWeb) {
    databaseFactory = databaseFactoryFfiWeb;
  }

 
  await DatabaseHelper.instance.initDatabase();

  runApp(const MyStudyPlannerApp());
}


class MyStudyPlannerApp extends StatelessWidget {
  const MyStudyPlannerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My Study Planner',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
        ),
        useMaterial3: true,
      ),
      home: const StudyPlannerScreen(),
    );
  }
}

class StudyPlannerScreen extends StatefulWidget {
  const StudyPlannerScreen({super.key});

  @override
  State<StudyPlannerScreen> createState() =>
      _StudyPlannerScreenState();
}

class _StudyPlannerScreenState extends State<StudyPlannerScreen> {


  List<Map<String, dynamic>> goals = [
    {'subject': 'Mathematics', 'hours': 3, 'done': false},
    {'subject': 'Physics', 'hours': 2, 'done': false},
    {'subject': 'Programming', 'hours': 4, 'done': false},
  ];

  int get totalHours {
    return goals.fold(
      0,
      (sum, goal) => sum + (goal['hours'] as int),
    );
  }

  int get completedGoals {
    return goals.where((goal) => goal['done'] == true).length;
  }


  int get remainingGoals {
    return goals.where((goal) => goal['done'] == false).length;
  }

  // LOGIC: Add a sample goal
  // void addGoal() {
  //   setState(() {
  //     goals.add({
  //       'subject': 'Database Systems',
  //       'hours': 2,
  //       'done': false,
  //     });
  //   });
  // }

  Future<void> addGoal() async {
    final newGoal = await Navigator.push<Map<String, dynamic>>(
      context,
      MaterialPageRoute(
        builder: (context) => const AddGoalScreen(),
      ),
    );

    if (newGoal == null) {
      return;
    }
    setState(() {
      goals.add(newGoal);
    });
  }


  void toggleGoal(int index, bool value) {
    setState(() {
      goals[index]['done'] = value;
    });
  }

  void deleteGoal(int index) {
    setState(() {
      goals.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Study Planner'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              'My Study Goals',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: SummaryCard(
                    title: 'Total hours',
                    value: '$totalHours',
                    icon: Icons.access_time,
                    color: Colors.blue,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: SummaryCard(
                    title: 'Completed',
                    value: '$completedGoals',
                    icon: Icons.check_circle,
                    color: Colors.green,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: SummaryCard(
                    title: 'Remaining',
                    value: '$remainingGoals',
                    icon: Icons.flag,
                    color: Colors.orange,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            const Text(
              'Your Goals',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),
            Expanded(
              child: goals.isEmpty
                  ? const Center(
                      child: Text(
                        'No study goals yet. Add your first goal!',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 16),
                      ),
                    )
                  : ListView.builder(
                      itemCount: goals.length,
                      itemBuilder: (context, index) {
                        final goal = goals[index];

                        return Card(
                          child: ListTile(
                            leading: Checkbox(
                              value: goal['done'] as bool,
                              onChanged: (value) {
                                toggleGoal(index, value ?? false);
                              },
                            ),

                            title: Text(
                              goal['subject'] as String,
                              style: TextStyle(
                                decoration: goal['done']
                                    ? TextDecoration.lineThrough
                                    : TextDecoration.none,
                              ),
                            ),

                            subtitle: Text(
                              '${goal['hours']} hours',
                            ),

                            trailing: IconButton(
                              icon: const Icon(
                                Icons.delete,
                                color: Colors.red,
                              ),
                              onPressed: () {
                                deleteGoal(index);
                              },
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: addGoal,
        child: const Icon(Icons.add),
      ),
    );
  }
}

class SummaryCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const SummaryCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            Icon(icon, color: color, size: 25),
            const SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }
}


class AddGoalScreen extends StatefulWidget {
  const AddGoalScreen({super.key});

  @override
  State<AddGoalScreen> createState() => _AddGoalScreenState();
}

class _AddGoalScreenState extends State<AddGoalScreen> {

  final TextEditingController subjectController =
      TextEditingController();

  final TextEditingController hoursController =
      TextEditingController();

  String? errorMessage;

  void saveGoal() {
    final subject = subjectController.text.trim();
    final hours = int.tryParse(hoursController.text.trim());

    if (subject.isEmpty) {
      setState(() {
        errorMessage = 'Please enter a subject.';
      });
      return;
    }

    if (hours == null || hours <= 0) {
      setState(() {
        errorMessage = 'Please enter a valid number of hours greater than 0.';
      });
      return;
    }
    Navigator.pop(context, {
      'subject': subject,
      'hours': hours,
      'done': false,
    });
  }

  @override
  void dispose() {
    subjectController.dispose();
    hoursController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Study Goal'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              'Create a New Goal',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 24),
            TextField(
              controller: subjectController,
              decoration: const InputDecoration(
                labelText: 'Subject',
                hintText: 'e.g. Mathematics',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.book),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: hoursController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Study Hours',
                hintText: 'e.g. 3',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.access_time),
              ),
            ),

            const SizedBox(height: 16),

            if (errorMessage != null)
              Text(
                errorMessage!,
                style: const TextStyle(
                  color: Colors.red,
                  fontSize: 14,
                ),
              ),

            const SizedBox(height: 20),

        
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: saveGoal,
                icon: const Icon(Icons.save),
                label: const Text('Save Goal'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
