import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:mynotes/data/folderCubit/folders_cubit.dart';
import 'package:mynotes/global.dart';

import 'package:provider/provider.dart';

onlongpress(BuildContext context, Map<String , dynamic> folderdata) {
  GlobalKey<FormState> editkey = GlobalKey();
  bool validate = true;
  TextEditingController editcontroller = TextEditingController(
    text: "${folderdata["name"]}",
  );
  AwesomeDialog(
    title: "${folderdata["name"]}",
    context: context,
    animType: AnimType.rightSlide,
    dialogType: DialogType.question,
    //Delete button
    btnCancelOnPress: () async {
      await context.read<FoldersCubit>().deleteFolder(folderId: folderdata['id']);
    },
    //edit button
    btnOkOnPress: () {
      showDialog(
        context: context,
        builder: (context) => Form(
          key: editkey,
          child: AlertDialog(
            title: Text("Edit the name"),
            content: TextFormField(
              controller: editcontroller,
              validator: (value) {
                final nameRegex = RegExp(r'^\S.*\S$|^\S$');

                if (value!.isEmpty) {
                  return "Folder Name Can`t be Empty";
                } else if (!nameRegex.hasMatch(value)) {
                  return "Enter Valid Name!";
                } else if (!validate) {
                  return "Folder is Already Exist";
                } else {
                  return null;
                }
              },
            ),
            actions: [
              TextButton(
                onPressed: () async {
                  
                  context.read<FoldersCubit>().editFoldername(folderId: folderdata['id'] , folderName: editcontroller.text);
                  if (editkey.currentState!.validate()) {
                    Navigator.of(context).pop();
                  }

                  validate = true;
                },
                child: Text("Edit"),
              ),
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Text("Cancel"),
              ),
            ],
          ),
        ),
      );
    },
    btnCancelText: "Delete",
    btnOkText: "Edit",
    btnOkColor: Colors.amber,
  ).show();
}






deleteall(BuildContext context) {
  return AwesomeDialog(
    context: context,
    body: Text("Are you sure?!!"),
    dialogType: DialogType.warning,
    btnCancelOnPress: () {},
    btnOkOnPress: () async {
      mySql.deletedata("DELETE FROM Folders");
      mySql.deletedata("DELETE FROM notes");
      await context.read<FoldersCubit>().getfolderdata();
    },
  ).show();
}
