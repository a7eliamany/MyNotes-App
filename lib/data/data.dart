import 'package:flutter/material.dart';
import 'package:mynotes/themes/darktheme.dart';
import 'package:mynotes/data/sqldb.dart';
import 'package:mynotes/main.dart';
import 'package:mynotes/themes/lighttheme.dart';
import 'package:intl/intl.dart';

Sqldb mySql = Sqldb();

class Darkmode extends ChangeNotifier {
  ThemeMode mode = ThemeMode.dark;
  bool moode = true;

  initstate() async {
    moode = await sharedPreferences!.getBool("darkmode") ?? false;
    darkthemevalue = await sharedPreferences!.getInt("darkthemevalue") ?? 1;
    lightthemevalue = await sharedPreferences!.getInt("lightthemevalue") ?? 1;
    changedarkmode();
    getthemedata();
  }

  changedarkmode() async {
    if (moode) {
      mode = ThemeMode.dark;
      moode = !moode;
      await sharedPreferences!.setBool("darkmode", !moode);
    } else {
      mode = ThemeMode.light;
      moode = !moode;
      await sharedPreferences!.setBool("darkmode", !moode);
    }
    notifyListeners();
  }

  int darkthemevalue = 1;
  int lightthemevalue = 1;
  ThemeData current_darkthemedata = darkPeanutTheme;
  ThemeData current_lighthemedata = detailedLightTheme;

  getthemedata() {
    //  Dark
    if (darkthemevalue == 1) {
      current_darkthemedata = detailedDarkTheme;
    } else if (darkthemevalue == 2) {
      current_darkthemedata = burgundyDarkTheme;
    } else {
      current_darkthemedata = darkPeanutTheme;
    }
    //  light
    if (lightthemevalue == 1) {
      current_lighthemedata = detailedLightTheme;
    } else if (lightthemevalue == 2) {
      current_lighthemedata = lightPeanutTheme;
    }
    notifyListeners();
  }

  mynotify() {
    notifyListeners();
  }
}

//////////////////////////////////////////////////////////////////////////////////
bool isloading = false;

class Folderprovider extends ChangeNotifier {
  int validate = 1;
  String folderName = "";
  List foldersdata = [];

  getfolderdata() async {
    isloading = true;
    foldersdata = await mySql.readdata("""
            SELECT Folders.id, Folders.name,
            COUNT(notes.id) AS notesCount
            FROM Folders
            LEFT JOIN notes ON Folders.id = notes.Folder_id
            GROUP BY Folders.id
           """);

    isloading = false;
    notifyListeners();
  }

  addfolder() async {
    try {
      validate = 1;
      await mySql.insertdata(
        "INSERT INTO Folders (name) VALUES ('$folderName')",
      );
    } catch (e) {
      validate = 0;
    }

    await getfolderdata();
  }

  mynotivy() {
    notifyListeners();
  }
}

class Notesprovider extends ChangeNotifier {
  List notesdata = [];
  List notedetail = [];
  int folderid = 0;
  List<MaterialColor> myColors = [
    Colors.red,
    Colors.blue,
    Colors.grey,
    Colors.green,
    Colors.pink,
    Colors.orange,
  ];
  List myColorsName = ["red", 'blue', 'grey', 'green', "pink", "orange"];
  String? noteColor;

  getnotesdata() async {
    notesdata = await mySql.readdata(
      "SELECT * FROM notes where `Folder_id` = '$folderid'",
    );
    notifyListeners();
  }

  getnotedata(noteId) async {
    notedetail = await mySql.readdata(
      "SELECT* FROM notes WHERE `id` = '$noteId'",
    );

    notifyListeners();
  }

  addnotes(contentcontroller, titlecontroller, String? color) async {
    final now = DateTime.now();
    final formatted = DateFormat('yyyy-MM-dd hh:mm a').format(now);
    await mySql.insertdata(
      "INSERT INTO notes (content , title , Folder_id , time , color ) VALUES ( '${contentcontroller.text}' , '${titlecontroller.text}' , '$folderid' , '$formatted' , '$color' )",
    );
    noteColor = null;

    getnotesdata();
  }

  mynotivy() {
    notifyListeners();
  }
}
