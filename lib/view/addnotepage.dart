import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:mynotes/Custom/custom_widgets.dart';
import 'package:mynotes/data/folderCubit/folders_cubit.dart';
import 'package:mynotes/data/notesCubit/notes_cubit.dart';
import 'package:mynotes/global.dart';
import 'package:mynotes/view/SETTINGS/notes_sittings.dart';
import 'package:mynotes/view/custom%20view/alertdialog.dart';
import 'package:provider/provider.dart';

class AddNotePage extends StatefulWidget {
  const AddNotePage({super.key});

  @override
  State<AddNotePage> createState() => _AddNotePageState();
}

class _AddNotePageState extends State<AddNotePage> {
  final TextEditingController titlecontroller = TextEditingController();

  final TextEditingController contentcontroller = TextEditingController();

  final GlobalKey<FormState> titlekey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Note')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: titlekey,
          child: ListView(
            children: [
              CustomTextFormField(
                validator: (value) {
                  return (value!.isEmpty) ? "Enter title name" : null;
                },
                controller: titlecontroller,
                labelText: 'title',
              ),
              const SizedBox(height: 16),
              CustomTextFormField(
                controller: contentcontroller,
                labelText: 'Content',
                maxLines: 7,
              ),
              Row(
                children: [
                  const Text("Choose Note Color:"),
                  const SizedBox(width: 5),
                  IconButton(
                    onPressed: () async {
                      await showDialog(
                        context: context,
                        builder: (context) => ChooseColorAlertDialog(),
                      );
                      setState(() {});
                    },
                    icon: const Icon(Icons.color_lens),
                  ),
                  Expanded(
                    child: Container(
                      height: 40,
                      decoration: BoxDecoration(
                        color: notecolor(currentColor),
                        borderRadius: BorderRadius.circular(100),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Center(
                child: AnimatedButton(
                  pressEvent: () async {
                    if (titlekey.currentState!.validate()) {
                      context.read<NotesCubit>().addnotes(
                        contentcontroller,
                        titlecontroller,
                        currentColor ?? "blue",
                      );
                      context.read<FoldersCubit>().getfolderdata();
                      Navigator.of(context).pop();
                      currentColor = null;
                    }
                  },
                  width: 140,
                  text: "Add",
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
