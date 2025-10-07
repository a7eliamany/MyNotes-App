import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';

myAlertdialog(BuildContext context, String content) {
  return AwesomeDialog(context: context, body: Text(content)).show();
}
