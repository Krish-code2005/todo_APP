import 'package:flutter/material.dart';
import 'package:todo_list/paes/dialogbox.dart';
import 'package:todo_list/paes/todo_tile.dart';

class HomePage extends StatefulWidget {
   const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

final _controller = TextEditingController();

  List toDoList = [
  ];

void checkBoxChanged(bool? value, index){
  setState(() {
    toDoList[index][1]= ! toDoList[index][1];
  });
}

void addNewTask(){
  setState(() {
    toDoList.add([_controller.text, false]);
    _controller.clear();
  }
  );
  Navigator.of(context).pop();
}

void createNewtask(){
  showDialog(context: context, builder: (context){
    return Dialogbox(
      controller: _controller,
      onSave: () => addNewTask(),
      onCancel: (){
         Navigator.of(context).pop();
          _controller.clear();},
    );
  });
}

void deletetask (int index){
  setState(() {
    toDoList.removeAt(index);
  });
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('TO DO'),
        foregroundColor: const Color.fromARGB(255, 254, 254, 254),
        backgroundColor: Colors.blue,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: createNewtask,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        splashColor: const Color.fromARGB(255, 255, 255, 255),
        elevation: 0,
         child: Icon(Icons.add),
      ),
       body: ListView.builder(
        itemCount: toDoList.length,
       itemBuilder: (context, index) => 
         TodoTile(
          taskName: toDoList[index][0],
          taskStatus: toDoList[index][1],
           onChanged: (value)=>
           checkBoxChanged(value, index),
           deleteFunction: (context)=> deletetask(index),
    ),
    ),
    );
  }
}