import 'package:flutter/material.dart';
import 'package:mynotes/data/folderCubit/folders_cubit.dart';
import 'package:mynotes/global.dart';
import 'package:mynotes/view/addnotepage.dart';
import 'package:provider/provider.dart';

class HomeFloat extends StatelessWidget {
  final GlobalKey<FormState> foldernamekey = GlobalKey();
  final TextEditingController folderNameController = TextEditingController();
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
                          controller: folderNameController,

                          validator: (value) {
                            final nameRegex = RegExp(r'^\S.*\S$|^\S$');
                            if (value!.isEmpty) {
                              return "Folder Name Can`t be Empty";
                            } else if (!nameRegex.hasMatch(value)) {
                              return "enter valid name !";
                            } else if (folderIsExisit) {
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
                      
                      if (foldernamekey.currentState!.validate()) {
                        await context.read<FoldersCubit>().addfolder(
                          folderNameController.text.trim(),
                        );
                        if (foldernamekey.currentState!.validate()) {
                          Navigator.of(context).pop();
                        }
                        
                      }
                      folderIsExisit=false;
                    },
                    child: Text(
                      "Add",
                      style: TextStyle(
                        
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
                        // color: !sharedPreferences!.getBool("darkmode")!
                        //     ? null
                        //     : Colors.white,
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
