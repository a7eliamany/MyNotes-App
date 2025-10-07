import 'package:flutter/material.dart';
import 'package:mynotes/data/data.dart';
import 'package:mynotes/view/SETTINGS/notes_sittings.dart';
import 'package:mynotes/view/editnotepage.dart';
import 'package:provider/provider.dart';

class Noteview extends StatefulWidget {
  final int noteId;

  const Noteview({super.key, required this.noteId});
  @override
  State<Noteview> createState() => MyNoteview();
}

class MyNoteview extends State<Noteview> {
  @override
  void initState() {
    context.read<Notesprovider>().getnotedata(widget.noteId);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<Notesprovider>(
      builder: (context, controller, i) {
        return Scaffold(
          body: (controller.notedetail.isEmpty)
              ? Center(child: CircularProgressIndicator())
              : ListView(
                  children: [
                    Row(
                      children: [
                        SizedBox(width: 10),
                        IconButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                          icon: Icon(Icons.arrow_back, size: 30),
                        ),
                      ],
                    ),

                    SizedBox(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Card(
                          color: notecolor(controller.notedetail[0]['color']),
                          child: Container(
                            margin: EdgeInsets.all(30),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: SelectableText(
                                        controller.notedetail[0]['title'],
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 20,
                                          decoration: TextDecoration.underline,
                                          decorationColor: Colors.white,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),

                                    Column(
                                      children: [
                                        Row(
                                          children: [
                                            IconButton(
                                              onPressed: () async {
                                                await Navigator.of(
                                                  context,
                                                ).push(
                                                  MaterialPageRoute(
                                                    builder: (context) =>
                                                        EditNotePage(
                                                          data: controller
                                                              .notedetail[0],
                                                        ),
                                                  ),
                                                );
                                              },
                                              icon: Icon(
                                                Icons.edit,
                                                size: 20,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                // SizedBox(height: 30),
                                Divider(thickness: 1, color: Colors.white),

                                SizedBox(height: 20),

                                SelectableText(
                                  "- ${controller.notedetail[0]['content']}",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                  ),
                                ),
                                SizedBox(height: 20),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    SelectableText(
                                      controller.notedetail[0]['time'],
                                      style: TextStyle(
                                        fontSize: 11,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
        );
      },
    );
  }
}
