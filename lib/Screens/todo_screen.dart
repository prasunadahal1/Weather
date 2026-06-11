import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:next_todo/providers/task_provider.dart';
import 'package:provider/provider.dart';

class TodoScreen extends StatelessWidget {
  const TodoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor:Color(0xFF7E57C2),
        centerTitle: true,
        title: Column(
          children: [
            Text('Todo List',style: TextStyle(color:
            Colors.white,fontWeight: FontWeight.bold,fontSize: 24)),

          ],
        ),
      ),

      body: Container(
        padding: EdgeInsets.only(left: 10, top: 40, right: 30),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
      ),

        child: Consumer<TaskProvider>(
          builder: (context, provider, child) {
            return Column(
              crossAxisAlignment: .start,
              children: [
                Text(
                    ' ${provider.tasks.length} Lists',style: TextStyle(color:
                Colors.black,fontWeight: FontWeight.w400,fontSize: 15)),
                Container(
                  height: MediaQuery.of(context).size.height*0.4,
                  child: ListView.builder(
                    itemCount: provider.tasks.length,
                    itemBuilder: (context, index) {
                      return Slidable(
                        endActionPane: ActionPane(
                          motion: const StretchMotion(),
                          children: [
                            SlidableAction(
                              onPressed: (_) {
                                showDialog(
                                   context: context,
                                   builder:(context){
                                     return AlertDialog(
                                       title: const Text('Edit Task'),
                                       content: Column(
                                         children: [
                                           TextField(controller: provider.controller),
                                           TextField(controller: provider.descriptioncontroller,
                                           ),
                                         ],
                                       ),
                                       actions: [
                                         TextButton(
                                           onPressed: () {
                                             provider.updateTask(index);
                                             Navigator.pop(context);
                                           },
                                           child: const Text('Save'),
                                         ),
                                       ],
                                     );
                                   },
                                );
                              },
                              backgroundColor:Color(0xFF7E57C2),
                              icon: Icons.edit,
                              label: 'Edit',
                            ),

                            SlidableAction(
                              onPressed: (_) {
                                provider.deleteTask(index);
                              },
                              backgroundColor: Colors.red,
                              icon: Icons.delete,
                              label: 'Delete',
                            ),
                          ],
                        ),

                        child: ListTile(
                          // leading: Checkbox(
                          //   value: provider.tasks[index]['isDone'],
                          //   onChanged: (value) {
                          //     provider.toggleTask(index);
                          //   },
                          // ),
                          title: Column(
                            crossAxisAlignment: .start,
                            children: [
                              Text(provider.tasks[index]['title'],style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500)),
                              Text(provider.tasks[index]['description'],style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500)),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor:Color(0xFF7E57C2),
        child: const Icon(Icons.add,color: Colors.white,),
        onPressed: () {
          // controller.clear();
          showDialog(context: context, builder: (context) {
              return Consumer<TaskProvider>(
                builder: (context, provider, _) {
                  return AlertDialog(
                    title: const Text('Add Task'),
                    content: Column(
                      children: [
                        TextField(controller: provider.controller),
                        TextField(controller: provider.descriptioncontroller),
                      ],
                    ),
                    actions: [
                      TextButton(
                        onPressed: () {
                          if (provider.controller.text.trim().isNotEmpty) {
                            context.read<TaskProvider>().addTask(
                              provider.controller.text.trim(),
                              provider.descriptioncontroller.text.trim(),
                            );
                          }
                          Navigator.pop(context);
                        },
                        child: const Text('Add'),
                      ),
                    ],
                  );
                },
              );
            },
          );
        },
      ),
    );
  }


  // Future<dynamic> _EditTask(context){
  //   return  showDialog(
  //     context: context,
  //     builder: (context) {
  //       return Consumer<TaskProvider>(
  //         builder: (context,provider,_){
  //           return AlertDialog(
  //             title: const Text('Edit Task'),
  //             content: Column(
  //               children: [
  //                 TextField(controller: provider.controller),
  //                 TextField(
  //                   controller: provider.descriptioncontroller,
  //                 ),
  //               ],
  //             ),
  //             actions: [
  //               TextButton(
  //                 onPressed: () {
  //                   provider.editTask(index);
  //                   Navigator.pop(context);
  //                 },
  //                 child: const Text('Save'),
  //               ),
  //             ],
  //           );
  //         }
  //       );
  //     },
  //   );
  // }


}
