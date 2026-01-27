import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:mynotes/data/folderCubit/folders_state.dart';
import 'package:mynotes/global.dart';

class FoldersCubit extends Cubit<FoldersState> {
  FoldersCubit() : super(FoldersLoading());

  getfolderdata() async {
    emit(FoldersLoading());
    List foldersdata = await mySql.readdata(folderSql);

    emit(FoldersLoaded(folderData: foldersdata));
  }

  addfolder(String folderName) async {
   
    try {
      await mySql.insertdata(
        "INSERT INTO Folders (name) VALUES ('$folderName')",
      );
      folderIsExisit = false;
      await getfolderdata();
    } catch (e) {
      folderIsExisit = true;
      List folderData = await mySql.readdata(folderSql);
      emit(FoldersLoaded(folderData: folderData));
    }
  }

  deleteFolder({int? folderId}) async {
    await mySql.deletedata("DELETE FROM Folders WHERE id =$folderId");
    getfolderdata();
  }

  editFoldername({required String folderName, required int folderId}) async {
    try {
      await mySql.updatedata(
        "UPDATE Folders SET name ='$folderName' WHERE id =$folderId;",
      );
      await getfolderdata();
    } catch (e) {
      null;
    }
  }
}
