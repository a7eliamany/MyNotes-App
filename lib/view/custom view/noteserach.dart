import 'package:flutter/material.dart';
import 'package:mynotes/data/data.dart';
import 'package:mynotes/view/SETTINGS/notes_sittings.dart';
import 'package:mynotes/view/editnotepage.dart';
import 'package:mynotes/view/noteview.dart';
import 'package:provider/provider.dart';

class NoteSearch extends StatelessWidget {
  final data;

  const NoteSearch({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Consumer<Notesprovider>(
      builder: (context, controller, index) {
        return ListView(
          children: [
            ...List.generate(
              data.length,
              (i) => InkWell(
                borderRadius: BorderRadius.circular(200),
                radius: 20,

                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => Noteview(noteId: data[i]['id']),
                    ),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 0,
                    horizontal: 10,
                  ),
                  child: Card(
                    color: notecolor(data[i]["color"]),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Expanded(
                                child: Text(
                                  "${data[i]['title']}",
                                  overflow: TextOverflow.ellipsis,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 30,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                              IconButton(
                                onPressed: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          EditNotePage(data: data[i]),
                                    ),
                                  );
                                },
                                icon: Icon(
                                  Icons.edit,
                                  size: 30,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                          Divider(thickness: 2, color: Colors.white),

                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  data[i]['content'],
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 2,
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Text(
                                "${data[i]['time']}",
                                style: TextStyle(color: Colors.white),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                onLongPress: () {
                  onlongpressN(context, data[i]);
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
