import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:mynotes/data/data.dart';

import 'package:provider/provider.dart';

onlongpress(BuildContext context, folderdata) {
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
      var controller = context.read<Folderprovider>();

      await mySql.deletedata(
        "DELETE FROM Folders WHERE id = ${folderdata['id']}",
      );
      controller.getfolderdata();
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
                  var controller = context.read<Folderprovider>();
                  try {
                    await mySql.updatedata(
                      "UPDATE Folders SET name = '${editcontroller.text}' WHERE id = ${folderdata['id']};",
                    );
                  } catch (e) {
                    validate = false;
                  }
                  if (editkey.currentState!.validate()) {
                    await controller.getfolderdata();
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
      await context.read<Folderprovider>().getfolderdata();
    },
  ).show();
}
