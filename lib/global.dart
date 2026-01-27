import 'package:flutter/material.dart';
import 'package:mynotes/data/sqldb.dart';


Sqldb mySql = Sqldb();

int currentFolderId = 0;

List<MaterialColor> colors = [
    Colors.red,
    Colors.blue,
    Colors.grey,
    Colors.green,
    Colors.pink,
    Colors.orange,
  ];
  List colorsname = ["red", 'blue', 'grey', 'green', "pink", "orange"];
  String? currentColor;
  bool folderIsExisit = true;
  String folderSql= """
            SELECT Folders.id, Folders.name,
            COUNT(notes.id) AS notesCount
            FROM Folders
            LEFT JOIN notes ON Folders.id = notes.Folder_id
            GROUP BY Folders.id
           """;