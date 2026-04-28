import 'package:flutter/material.dart';

import '../models/task.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  @override
  final List<Task> tasks = [];
  int? editingIndex;
  bool Dark = false;
  final TextEditingController controller = TextEditingController();
  final TextEditingController desController = TextEditingController();

  // ---------------------------------------- //
  // ADD TASKS //
  void addOrUpdateTask() {
    String title = controller.text.trim();
    String desc = desController.text.trim();

    if (title.isEmpty || desc.isEmpty) {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text('Notice'),
            content: Text('Note title or description is empty!!'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text('Ok'),
              ),
            ],
          );
        },
      );
      return;
    }

    setState(() {
      if ((editingIndex == null)) {
        tasks.add(Task(title, desc));
      } else {
        tasks[editingIndex!].title = title;
        tasks[editingIndex!].description = desc;
        editingIndex = null;
      }
    });
    controller.clear();
    desController.clear();
  }
  // ---------------------------------------- //

  // ---------------------------------------- //
  void startEditing(int index) {
    controller.text = tasks[index].title;
    desController.text = tasks[index].description;
    setState(() {
      editingIndex = index;
    });
  }
  // ---------------------------------------- //

  // ---------------------------------------- //
  // TOGGLE TASKS //
  void toggleTask(int index) {
    setState(() {
      tasks[index].isDone = !tasks[index].isDone;
    });
  }
  // ---------------------------------------- //

  // ---------------------------------------- //
  // DELETE TASK //
  void deleteTask(int index) {
    setState(() {
      tasks.removeAt(index);
    });

    if (editingIndex == index) {
      editingIndex = null;
      controller.clear();
    }
  }
  // ---------------------------------------- //

  @override
  Widget build(BuildContext context) {
    final bgColor = Dark ? const Color(0xFF121212) : const Color(0xFFF8F9FB);
    final cardColor = Dark ? const Color(0xFF1E1E1E) : Colors.white;
    final inputColor = Dark ? const Color(0xFF2A2A2A) : const Color(0xFFF1F3F6);
    final textColor = Dark ? Colors.white : Colors.black;
    final subTextColor = Dark ? Colors.white70 : Colors.black54;
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                Dark = !Dark;
              });
            },
            icon: Dark
                ? Icon(Icons.dark_mode, color: textColor)
                : Icon(Icons.light_mode, color: textColor),
          ),
        ],
        elevation: 0,
        backgroundColor: Colors.transparent,
        iconTheme: IconThemeData(color: textColor),
        title: Text(
          "My Tasks",
          style: TextStyle(color: textColor, fontWeight: FontWeight.w600),
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 10),

          // HEADER
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Plan your day",
                  style: TextStyle(fontSize: 18, color: subTextColor),
                ),
                const SizedBox(height: 5),
                Text(
                  "Stay productive 🚀",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // INPUT CARD
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(20),
                boxShadow: Dark
                    ? []
                    : [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
              ),
              child: Column(
                children: [
                  TextField(
                    controller: controller,
                    decoration: InputDecoration(
                      hintStyle: TextStyle(color: textColor),
                      hintText: "Task title",
                      prefixIcon: const Icon(Icons.task_alt),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: inputColor,
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: desController,
                    decoration: InputDecoration(
                      hintStyle: TextStyle(color: textColor),
                      hintText: "Description",
                      prefixIcon: const Icon(Icons.notes),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: inputColor,
                    ),
                  ),
                  const SizedBox(height: 15),

                  // BUTTON
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: addOrUpdateTask,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Dark ? Colors.white : Colors.black,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      child: Text(
                        editingIndex == null ? "Add Task" : "Update Task",
                        style: TextStyle(
                          fontSize: 16,
                          color: Dark ? Colors.black : Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),

          // LIST
          Expanded(
            child: tasks.isEmpty
                ? Center(
                    child: Text(
                      "No tasks yet 💤",
                      style: TextStyle(color: subTextColor),
                    ),
                  )
                : ListView.builder(
                    itemCount: tasks.length,
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    itemBuilder: (context, index) {
                      final task = tasks[index];

                      return Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: cardColor,
                          borderRadius: BorderRadius.circular(18),
                          boxShadow: Dark
                              ? []
                              : [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.04),
                                    blurRadius: 8,
                                    offset: const Offset(0, 3),
                                  ),
                                ],
                        ),
                        child: ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: Checkbox(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5),
                            ),
                            value: task.isDone,
                            onChanged: (_) => toggleTask(index),
                          ),
                          title: Text(
                            task.title,
                            style: TextStyle(
                              color: textColor,
                              fontWeight: FontWeight.w600,
                              decoration: task.isDone
                                  ? TextDecoration.lineThrough
                                  : null,
                            ),
                          ),
                          subtitle: Text(
                            task.description,
                            style: TextStyle(color: subTextColor),
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(
                                  Icons.edit,
                                  color: Colors.blue,
                                ),
                                onPressed: () => startEditing(index),
                              ),
                              IconButton(
                                icon: const Icon(
                                  Icons.delete,
                                  color: Colors.red,
                                ),
                                onPressed: () => deleteTask(index),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
