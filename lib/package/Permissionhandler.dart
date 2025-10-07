import 'dart:io';

import 'package:permission_handler/permission_handler.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

Future<void> exportDB() async {
  final dbDir = await getDatabasesPath();
  final dbPath = join(dbDir, 'Mydb.db');

  // اختار مسار خارجي ظاهر
  final extDir = Directory('/storage/emulated/0/Download/MyNotes');
  if (!await extDir.exists()) {
    await extDir.create(recursive: true); // ← مهم
  }
  final newPath = join(extDir.path, 'Mydb_backup.db');

  await Permission.storage.request();
  await Permission.manageExternalStorage.request();
  await File(dbPath).copy(newPath);
}

Future<void> importDB() async {
  final dbDir = await getDatabasesPath();
  final dbPath = join(dbDir, 'Mydb.db');

  // اختار مسار خارجي ظاهر
  final extDir = Directory('/storage/emulated/0/Download/MyNotes');
  if (!await extDir.exists()) {
    return;
  }
  final newPath = join(extDir.path, 'Mydb_backup.db');

  await Permission.storage.request();
  await Permission.manageExternalStorage.request();
  await File(newPath).copy(dbPath);
}
