import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';


class TodoTile extends StatelessWidget {

  final String taskName;
  final bool taskStatus;
  final Function(bool?)? onChanged;
  final Function(BuildContext)? deleteFunction;
  
   const TodoTile({
    super.key,
    required this.taskName,
    required this.taskStatus,
    required this.onChanged,
    required this.deleteFunction});

  @override
  Widget build(BuildContext context) {
    return Padding(padding: EdgeInsets.only(top: 25, right: 20, left: 20),
    child: Slidable(
      key: ValueKey(taskName),
      endActionPane: ActionPane(
        motion: StretchMotion(), 
        children: [SlidableAction(
        onPressed: deleteFunction,
        icon: Icons.delete,
        backgroundColor: Colors.red,
        borderRadius: BorderRadius.circular(20)
      )]),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.blue,
          borderRadius: BorderRadius.circular(20)
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Checkbox(
              value: taskStatus,
               onChanged: onChanged),
               Text(taskName,
               style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                decoration: taskStatus? TextDecoration.lineThrough : TextDecoration.none
               ),
               ),
            ],
          ),
        )
      ),
    ),);
  }
}