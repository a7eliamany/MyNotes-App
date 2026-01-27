import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:mynotes/data/folderCubit/folders_cubit.dart';
import 'package:mynotes/data/notesCubit/notes_cubit.dart';
import 'package:mynotes/global.dart';
import 'package:mynotes/view/editnotepage.dart';
import 'package:provider/provider.dart';

onlongpressN(BuildContext context, Map notesdata) {

  var notescontroller = context.read<NotesCubit>();
  var foldercontroller = context.read<FoldersCubit>();
  
  AwesomeDialog(
    title: "${notesdata["title"]}",
    context: context,
    animType: AnimType.rightSlide,
    dialogType: DialogType.question,
    //Delete button
    btnCancelOnPress: () async {
      await mySql.deletedata("DELETE FROM notes WHERE id = ${notesdata['id']}");
      notescontroller.getnotesdata();
      foldercontroller.getfolderdata();
    },
    //edit button
    btnOkOnPress: () {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (context) => EditNotePage(data: notesdata)),
      );
    },
    btnCancelText: "Delete",
    btnOkText: "Edit",
    btnOkColor: Colors.amber,
  ).show();
}

Color notecolor(String? note) {
  if (note == "red") {
    return Colors.red;
  } else if (note == "green") {
    return Colors.green;
  } else if (note == "orange") {
    return Colors.orange;
  } else if (note == "pink") {
    return Colors.pink;
  } else if (note == "grey") {
    return Colors.grey;
  } else {
    return Colors.blue;
  }
}
