import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:mynotes/data/data.dart';
import 'package:mynotes/view/SETTINGS/notes_sittings.dart';
import 'package:mynotes/view/custom%20view/alertdialog.dart';
import 'package:provider/provider.dart';

class AddNotePage extends StatefulWidget {
  const AddNotePage({super.key});

  @override
  State<AddNotePage> createState() => _AddNotePageState();
}

class _AddNotePageState extends State<AddNotePage> {
  TextEditingController titlecontroller = TextEditingController();
  TextEditingController contentcontroller = TextEditingController();
  GlobalKey<FormState> titlekey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Note')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: titlekey,
          child: Column(
            children: [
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
                maxLines: 7,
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
                            color: notecolor(controller.noteColor),
                            borderRadius: BorderRadius.circular(100),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Center(
                child: Consumer<Notesprovider>(
                  builder: (context, controller, index) {
                    return AnimatedButton(
                      pressEvent: () async {
                        if (titlekey.currentState!.validate()) {
                          controller.addnotes(
                            contentcontroller,
                            titlecontroller,
                            controller.noteColor,
                          );
                          context.read<Folderprovider>().getfolderdata();
                          Navigator.of(context).pop();
                        }
                      },
                      width: 140,
                      text: "Add",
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
