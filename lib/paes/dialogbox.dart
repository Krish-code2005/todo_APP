import 'package:flutter/material.dart';
import 'package:todo_list/paes/my_button.dart';

class Dialogbox extends StatelessWidget {
  final controller;
  final VoidCallback onCancel;
  final VoidCallback onSave;
  const 
   Dialogbox({
    super.key,
  required this.controller,
  required this.onCancel,
  required this.onSave
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.blue,
      content: Container(
        height: 200,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                controller: controller ,
                style: TextStyle(
                  color: const Color.fromARGB(255, 255, 255, 255)
                ),
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                hintText: 'New Task',
                hintStyle: TextStyle(
                  color: Colors.white
                )
                ),
              ),
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  MyButton(onPressed: onSave, text:'Save' ),
                  MyButton(onPressed: onCancel, text: 'Cancel')
                ],
              )
          ],
        ),
        ),
      );
  }
}