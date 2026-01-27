import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mynotes/Custom/custom_widgets.dart';
import 'package:mynotes/data/notesCubit/notes_cubit.dart';
import 'package:mynotes/data/notesCubit/notes_state.dart';
import 'package:mynotes/view/SETTINGS/notes_sittings.dart';

class Noteview extends StatelessWidget {
  final int index;
  const Noteview({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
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
              child: BlocBuilder<NotesCubit, NotesState>(
                builder: (context, state) {
                  if (state is NotesLoading) {
                    return Center(child: CircularProgressIndicator());
                  } else if (state is NotesLoaded) {
                    var controller = state.notesData[index];
                    return Card(
                      color: notecolor(controller['color']),
                      child: Container(
                        margin: EdgeInsets.all(30),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            //title
                            TitleRow(data: controller),
                            Divider(thickness: 1, color: Colors.white),
                            SizedBox(height: 20),
                            // content
                            SelectableText(
                              controller['content'],
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                              ),
                            ),
                            SizedBox(height: 20),
                            //time
                            Align(
                              alignment: Alignment.bottomRight,
                              child: SelectableText(
                                controller['time'],
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  } else {
                    return Text("Error");
                  }
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
