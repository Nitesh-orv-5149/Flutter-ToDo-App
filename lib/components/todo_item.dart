import 'package:flutter/material.dart';

class TodoItem extends StatefulWidget {
  final String task;
  const TodoItem({super.key, required this.task});

  @override
  State<TodoItem> createState() => _TodoItemState();
}

class _TodoItemState extends State<TodoItem> {
  bool _isChecked = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => setState(() => _isChecked = !_isChecked),
      child: Container(
        width: 500,
        height: 50,
        decoration: BoxDecoration(
          color: _isChecked
              ? const Color.fromARGB(255, 44, 63, 91)
              : Color.fromARGB(255, 82, 122, 147),
          borderRadius: BorderRadius.circular(50),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _isChecked
                  ? Icon(
                      Icons.check_circle_outline,
                      color: const Color.fromARGB(255, 89, 127, 184),
                    )
                  : Icon(Icons.circle_outlined, color: Colors.white),
              Text(
                widget.task,
                style: TextStyle(
                  color: _isChecked
                      ? const Color.fromARGB(255, 96, 137, 198)
                      : Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
