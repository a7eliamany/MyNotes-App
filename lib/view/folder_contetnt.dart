import 'package:flutter/material.dart';
import 'package:mynotes/data/data.dart';
import 'package:mynotes/view/custom%20view/noteserach.dart';
import 'package:mynotes/view/custom%20view/floatsbutton.dart';
import 'package:provider/provider.dart';

class FolderContetnt extends StatefulWidget {
  final Map data;
  const FolderContetnt({super.key, required this.data});
  @override
  State<FolderContetnt> createState() => MyFolderContetnt();
}

class MyFolderContetnt extends State<FolderContetnt> {
  @override
  void initState() {
    getCurrentFolderId();
    getnotesdata();
    super.initState();
  }

  getCurrentFolderId() {
    var controller = context.read<Notesprovider>();
    controller.folderid = widget.data["id"];
  }

  getnotesdata() async {
    var controller = context.read<Notesprovider>();
    await controller.getnotesdata();
  }

  @override
  Widget build(BuildContext context) {
    getCurrentFolderId();

    return Scaffold(
      appBar: AppBar(
        title: Text("${widget.data["name"]}", style: TextStyle(fontSize: 30)),
        actions: [
          IconButton(
            onPressed: () {
              showSearch(context: context, delegate: Search());
            },
            icon: Icon(Icons.search_rounded),
          ),
        ],
      ),
      body: Consumer<Notesprovider>(
        builder: (context, controller, wIDG) {
          return NoteSearch(data: controller.notesdata);
        },
      ),

      floatingActionButton: AddNoteFloatingActionButton(),
    );
  }
}

class Search extends SearchDelegate {
  List filternotes = [];
  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        onPressed: () {
          query = "";
        },
        icon: Icon(Icons.close),
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      onPressed: () {
        close(context, null);
      },
      icon: Icon(Icons.arrow_back),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    var controller = context.watch<Notesprovider>();

    filternotes = controller.notesdata
        .where((element) => element["title"].contains(query))
        .toList();

    return query.isEmpty ? Text("") : NoteSearch(data: filternotes);
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    var controller = context.watch<Notesprovider>();

    filternotes = controller.notesdata
        .where((element) => element["title"].contains(query))
        .toList();
    return NoteSearch(data: filternotes);
  }
}
