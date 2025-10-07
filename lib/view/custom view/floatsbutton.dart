import 'package:flutter/material.dart';
import 'package:mynotes/data/data.dart';
import 'package:mynotes/view/addnotepage.dart';
import 'package:provider/provider.dart';

// ignore: must_be_immutable
class HomeFloat extends StatelessWidget {
  GlobalKey<FormState> foldernamekey = GlobalKey();
  HomeFloat({super.key});
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        SizedBox(height: 30),
        FloatingActionButton(
          onPressed: () {
            showDialog(
              barrierDismissible: false,
              context: context,
              builder: (context) => AlertDialog(
                title: Text(
                  "Add Folder",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                ),

                content: SizedBox(
                  height: 90,
                  child: Form(
                    key: foldernamekey,
                    child: Column(
                      children: [
                        SizedBox(height: 8),
                        TextFormField(
                          validator: (value) {
                            var controller = context.read<Folderprovider>();
                            controller.folderName = value ?? '';
                            final nameRegex = RegExp(r'^\S.*\S$|^\S$');
                            if (controller.folderName.isEmpty) {
                              return "Folder Name Can`t be Empty";
                            } else if (!nameRegex.hasMatch(
                              controller.folderName,
                            )) {
                              return "enter valid name !";
                            } else if (controller.validate < 1) {
                              return "Folder name is already exist";
                            } else {
                              return null;
                            }
                          },

                          decoration: InputDecoration(
                            hint: Text("Name"),
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                actions: [
                  TextButton(
                    onPressed: () async {
                      var folderController = context.read<Folderprovider>();

                      if (!foldernamekey.currentState!.validate()) {
                        return;
                      }

                      await folderController.addfolder();
                      if (foldernamekey.currentState!.validate()) {
                        Navigator.of(context).pop();
                      }

                      folderController.validate = 1;
                    },
                    child: Text(
                      "Add",
                      style: TextStyle(
                        color: context.read<Darkmode>().moode
                            ? null
                            : Colors.white,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: Text(
                      "Cancel",
                      style: TextStyle(
                        color: context.read<Darkmode>().moode
                            ? null
                            : Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
          child: Icon(Icons.add),
        ),
        SizedBox(height: 15),
      ],
    );
  }
}

class AddNoteFloatingActionButton extends StatelessWidget {
  final VoidCallback? onPressed;

  const AddNoteFloatingActionButton({super.key, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        SizedBox(
          height: 70,
          width: 100,
          child: FloatingActionButton(
            onPressed: () async {
              Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (context) => AddNotePage()));
            },
            child: Text("add note"),
          ),
        ),
        SizedBox(height: 30),
      ],
    );
  }
}
