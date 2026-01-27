import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:mynotes/Custom/custom_widgets.dart';
import 'package:mynotes/data/notesCubit/notes_cubit.dart';
import 'package:mynotes/global.dart';
import 'package:mynotes/view/SETTINGS/notes_sittings.dart';
import 'package:mynotes/view/custom%20view/alertdialog.dart';
import 'package:provider/provider.dart';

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

              CustomTextFormField(
                controller: titlecontroller,
                labelText: 'Title',
                validator: (value) {
                  return (value!.isEmpty) ? "Enter title name" : null;
                },
              ),
              const SizedBox(height: 16),
              CustomTextFormField(
                controller: contentcontroller,
                labelText: 'Content',
                maxLines: 12,
              ),

              Row(
                children: [
                  const Text("Choose Note Color:"),
                  const SizedBox(width: 5),
                  IconButton(
                    onPressed: () async{
                    await  showDialog(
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
                        color:(currentColor==null) ? notecolor( widget.data['color'] ) : notecolor(currentColor),
                        borderRadius: BorderRadius.circular(100),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Center(
                child: AnimatedButton(
                  pressEvent: () async {
                    if (titlekey.currentState!.validate()) {
                     await context.read<NotesCubit>().editnote(
                        title: titlecontroller.text,
                        content: contentcontroller.text,
                        id: widget.data['id'],
                        color: currentColor ?? widget.data['color']
                      );
                      Navigator.of(context).pop();
                    }
                  },
                  width: 140,
                  text: "Edit",
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
