import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:mynotes/data/notesCubit/notes_state.dart';
import 'package:mynotes/global.dart';

class NotesCubit extends Cubit<NotesState> {
  NotesCubit() : super(NotesLoading());

  getnotesdata() async {
    emit(NotesLoading());
    List notesData = await mySql.readdata(
      "SELECT * FROM notes where `Folder_id` = '$currentFolderId'",
    );

    emit(NotesLoaded(notesData: notesData));
  }

  addnotes(contentcontroller, titlecontroller, String? color) async {
    final now = DateTime.now();
    final formatted = DateFormat('yyyy-MM-dd hh:mm a').format(now);
    await mySql.insertdata(
      "INSERT INTO notes (content , title , Folder_id , time , color ) VALUES ( '${contentcontroller.text}' , '${titlecontroller.text}' , '$currentFolderId' , '$formatted' , '$color' )",
    );
    await getnotesdata();
  }

  editnote({required String title, required String content, required int id , required String color}) async {
    await mySql.updatedata("""
                         UPDATE notes SET
                         `title` = '$title',
                         `color` = '$color',
                         `content`  ='$content'
                           WHERE id =$id;
                                              """);

    await getnotesdata();
  }
}
