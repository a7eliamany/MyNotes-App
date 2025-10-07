import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:mynotes/data/data.dart';
import 'package:mynotes/view/SETTINGS/notes_sittings.dart';
import 'package:mynotes/view/custom%20view/alertdialog.dart';

import 'package:provider/provider.dart';

// ignore: must_be_immutable
class EditNotePage extends StatefulWidget {
  final Map data;
  const EditNotePage({super.key, required this.data});

  @override
  State<EditNotePage> createState() => MyEditNotePage();
}

class MyEditNotePage extends State<EditNotePage> {
  TextEditingController titlecontroller = TextEditingController();
  TextEditingController contentcontroller = TextEditingController();
  GlobalKey<FormState> titlekey = GlobalKey();
  List<MaterialColor> colors = [
    Colors.red,
    Colors.blue,
    Colors.grey,
    Colors.green,
    Colors.pink,
    Colors.yellow,
  ];
  List colorsname = ["red", 'blue', 'grey', 'green', "pink", "yellow"];

  @override
  void initState() {
    titlecontroller.text = widget.data["title"];
    contentcontroller.text = widget.data["content"];
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Note'),
        leading: IconButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          icon: Icon(Icons.close),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Form(
          key: titlekey,
          child: ListView(
            children: [
              SizedBox(height: 10),
              TextFormField(
                validator: (value) {
                  if (value!.isEmpty) {
                    return "Enter title name";
                  }
                  return null;
                },
                controller: titlecontroller,
                decoration: const InputDecoration(
                  labelText: 'Title',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: contentcontroller,
                decoration: const InputDecoration(
                  labelText: 'Content',
                  border: OutlineInputBorder(),
                ),
                maxLines: 12,
              ),
              Row(
                children: [
                  const Text("Choose Note Color:"),
                  const SizedBox(width: 5),
                  IconButton(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) => ChooseColorAlertDialog(),
                      );
                    },
                    icon: const Icon(Icons.color_lens),
                  ),
                  Expanded(
                    child: Consumer<Notesprovider>(
                      builder: (context, controller, i) {
                        return Container(
                          height: 40,
                          decoration: BoxDecoration(
                            color: notecolor(
                              controller.noteColor ?? widget.data['color'],
                            ),
                            borderRadius: BorderRadius.circular(100),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Center(
                child: Consumer<Notesprovider>(
                  builder: (context, controller, index) {
                    return AnimatedButton(
                      pressEvent: () async {
                        if (titlekey.currentState!.validate()) {
                          await mySql.updatedata("""
                         UPDATE notes SET
                         `title` = '${titlecontroller.text}',
                         `color` = '${controller.noteColor}',
                         `content`  =  '${contentcontroller.text}'
                           WHERE id = ${widget.data['id']};
                                              """);

                          await controller.getnotedata(widget.data['id']);
                          await controller.getnotesdata();
                          Navigator.of(context).pop();
                          controller.noteColor = null;
                        }
                      },
                      width: 140,
                      text: "Edit",
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
